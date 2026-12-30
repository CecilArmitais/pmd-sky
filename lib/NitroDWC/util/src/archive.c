/*****************************************************************************/
/*                                                                           */
/*  アーカイブ                                                               */
/*      archive.c                                                            */
/*          ver. 1.0                                                         */
/*                                                                           */
/*****************************************************************************/
/*----------------------------------------------------------------------------/
	[0] 2005.08.12 19:50
	初版
/*---------------------------------------------------------------------------*/

//=============================================================================
// インクルード
//=============================================================================
#include  <nitro.h>
#include  <stdbool.h>
#include  <cstring>
#include  "archive.h"
#include  "deque.h"
#include  "heap.h"

//=============================================================================
// 定数
//=============================================================================
// アーカイブ名
static const char  ARCHIVE_NAME[] = "dwc";
// 同時に使用するファイル数
#define  FILE_NUM    32

//=============================================================================
// 定義
//=============================================================================
// アーカイブファイル名
#define  ARCHIVE_FILE    "rom:/dwc/utility.bin"

//=============================================================================
// 構造体
//=============================================================================
// メモリ
typedef struct  tagMEMARCHIVE {
	void*      table;                  // FNT / FAT を読み込みメモリ
	FLE        file[FILE_NUM];         // ファイル
	QUEUE      unused;                 // 未使用ファイル格納スタック
	FSArchive  archive;                // アーカイブ
	u16        lockId;                 // カードロック用 ID
}  MEMARCHIVE;

//=============================================================================
// 変数
//=============================================================================
static MEMARCHIVE*  MemArchive;        // メモリ

//=============================================================================
// プロトタイプ宣言
//=============================================================================
// ユーザプロシージャ
static FSResult	 userProc(FSFile* file, FSCommandType cmd);
// リードアクセスコールバック
static FSResult  cbRead(FSArchive* arc, void* dst, u32 pos, u32 size);
// CARD_ReadRomAsync 完了コールバック関数
static void  cbReadRom(void *arc);
// ライトアクセスコールバック
static FSResult	 cbWrite(FSArchive* arc, const void* src, u32 pos, u32 size);
// 後からデータを比較
static bool  cmpBack(const char* str0, const char* str1, int n);

//=============================================================================
// 関数
//=============================================================================
//*****************************************************************************
// 機能 : アーカイブ初期化
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_ARClInit()
{
	FSFile         file;
	CARDRomRegion  fnt;
	CARDRomRegion  fat;
	u32            base;
	u32            size;
	BOOL           rs;

	// メモリ確保
	MemArchive = DWCi_HEAPlAllocEx(sizeof(MEMARCHIVE), 4);

	FS_InitFile(&file);
	if (! FS_OpenFile(&file, ARCHIVE_FILE))  OS_Panic("fail : FS_OpenFile\n");

	// ロック用の ID を確保
	MemArchive->lockId = (u16)OS_GetLockID();

	// FNT / FAT オフセット取得
	base = FS_GetFileImageTop(&file);
	FS_ReadFile(&file, &fnt, sizeof(fnt));
	FS_ReadFile(&file, &fat, sizeof(fat));
	FS_CloseFile(&file);

	// アーカイブ初期化
	FS_InitArchive(&MemArchive->archive);
	rs = FS_RegisterArchiveName(&MemArchive->archive, ARCHIVE_NAME
		                      , (sizeof(ARCHIVE_NAME) - 1));
	if (! rs)  OS_Panic("error : FS_RegisterArchiveName\n");

	// ユーザプロシージャ設定
	FS_SetArchiveProc(&MemArchive->archive, userProc
		            , (  FS_ARCHIVE_PROC_WRITEFILE | FS_ARCHIVE_PROC_ACTIVATE
					   | FS_ARCHIVE_PROC_IDLE));

	// アーカイブをロード
	rs = FS_LoadArchive(&MemArchive->archive, base, fat.offset, fat.length
		              , fnt.offset, fnt.length, cbRead, cbWrite);
	if (! rs)  OS_Panic("error : FS_LoadArchive\n");

	// FAT / FNT 情報をプリロード
	size  = FS_LoadArchiveTables(&MemArchive->archive, NULL, 0);
	MemArchive->table= DWCi_HEAPlAllocEx(size, 4);
	FS_LoadArchiveTables(&MemArchive->archive, MemArchive->table, size);

	// 未使用ファイル格納スタック初期化
	MemArchive->unused = DWCi_QUElFormEx(FILE_NUM, MemArchive->file
		                               , sizeof(FLE));

	// カレントディレクトリ設定
	{
		char  pass[128];

		OS_SPrintf(pass, "%s:/", ARCHIVE_NAME);
		FS_ChangeDir(pass);
	}
}

//*****************************************************************************
// 機能 : アーカイブ終了
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_ARClEnd()
{
	FS_ChangeDir("rom:/");
	FS_UnloadArchiveTables(&MemArchive->archive);
	FS_UnloadArchive(&MemArchive->archive);
	FS_ReleaseArchiveName(&MemArchive->archive);
	OS_ReleaseLockID(MemArchive->lockId);
	MemArchive->lockId = 0;
	DWCi_HEAPlFree(MemArchive->table);
	MemArchive->table = NULL;

	DWCi_HEAPlFree(MemArchive);
}

//-----------------------------------------------------------------------------
// 機能 : ユーザプロシージャ
// 引数 : file  - ファイル
//        cmd   - コマンド ID
// 返値 :
//-----------------------------------------------------------------------------
static FSResult	 userProc(FSFile* file, FSCommandType cmd)
{
	#pragma unused(file)

	switch (cmd) {
		// アクティブ状態に移行
		case  FS_COMMAND_ACTIVATE :
			CARD_LockRom(MemArchive->lockId);
			return	FS_RESULT_SUCCESS;
		// アイドル状態に移行
		case  FS_COMMAND_IDLE :
			CARD_UnlockRom(MemArchive->lockId);
			return	FS_RESULT_SUCCESS;
		// ファイルへライトアクセス
		case  FS_COMMAND_WRITEFILE :
			return	FS_RESULT_UNSUPPORTED;
		default :
			return	FS_RESULT_PROC_UNKNOWN;
	}
}

//-----------------------------------------------------------------------------
// 機能 : リードアクセスコールバック
// 引数 : arc   - アーカイブ
//        dst   - メモリバッファ
//        pos   - アーカイブオフセット
//        size  - 読み込みサイズ
// 返値 :
//-----------------------------------------------------------------------------
static FSResult  cbRead(FSArchive* arc, void* dst, u32 pos, u32 size)
{
	CARD_ReadRomAsync(FS_DMA_NOT_USE, (void*)(FS_GetArchiveBase(arc) + pos)
		            , dst, size, cbReadRom, arc);

	return  FS_RESULT_PROC_ASYNC;
}

//-----------------------------------------------------------------------------
// 機能 : CARD_ReadRomAsync 完了コールバック関数
// 引数 : arc   - アーカイブ
// 返値 :
//-----------------------------------------------------------------------------
static void  cbReadRom(void *arc)
{
	// アーカイブへ完了通知
	FS_NotifyArchiveAsyncEnd(arc, FS_RESULT_SUCCESS);
}

//-----------------------------------------------------------------------------
// 機能 : ライトアクセスコールバック
// 引数 : arc   - アーカイブ
//        src   - メモリバッファ
//        pos   - アーカイブオフセット
//        size  - 書き込みサイズ
// 返値 :
//-----------------------------------------------------------------------------
static FSResult	 cbWrite(FSArchive* arc, const void* src, u32 pos, u32 size)
{
	#pragma unused(arc)
	#pragma unused(src)
	#pragma unused(pos)
	#pragma unused(size)

	return	FS_RESULT_FAILURE;
}

//*****************************************************************************
// 機能 : アーカイブファイル読み込み (アライメント指定)
//        ※ サイズが必要ない場合は NULL を指定
// 引数 : path       - ファイルのパス名
//        size       - サイズ  <<-- 返値
//        alignment  - アライメント (4, 8, 16, 32)
// 返値 : FLE        - ファイルへのハンドラ
//*****************************************************************************
FLE  DWCi_ARClReadEx(const char* path, u32* size, int alignment)
{
	void*   buf;
	FLE     fle = DWCi_QUElPopBack(MemArchive->unused);
	FSFile  file;
	int     align;
	u32     siz;

	FS_InitFile(&file);
	if (! FS_OpenFile(&file, path))  OS_Panic("fail : FS_OpenFile\n");
	siz = FS_GetLength(&file);
	if (size)  *size = siz;
	if (! cmpBack(path, ".l", 2))  align =  alignment;
	else                           align = -4;
	buf = DWCi_HEAPlAllocEx(siz, align);
	FS_ReadFile(&file, buf, (s32)siz);
	FS_CloseFile(&file);
	if (align > 0)  return  (fle = buf);

	// 圧縮データ展開
	siz = MI_GetUncompressedSize(buf);
	if (size)  *size = siz;
	fle = DWCi_HEAPlAllocEx(siz, alignment);
	MI_UncompressLZ8(buf, fle);
	DWCi_HEAPlFree(buf);
	return  fle;
}

//*****************************************************************************
// 機能 : アーカイブファイル解放
// 引数 : file  - ファイルへのハンドラ
// 返値 :
//*****************************************************************************
void  DWCi_ARClRelease(FLE file)
{
	DWCi_HEAPlFree(file);
	DWCi_QUElPushBack(MemArchive->unused, file);
}

//-----------------------------------------------------------------------------
// 機能 : 後からデータを比較
// 引数 : str0  - 対象文字列
//        str1  - 探索する文字列
//        n     - 比較するバイト数
// 返値 : bool  - true : 一致 / false : 不一致
//-----------------------------------------------------------------------------
static bool  cmpBack(const char* str0, const char* str1, int n)
{
	int  len0, len1;
	int  rs;

	len0 = (int)strlen(str0);
	len1 = (int)strlen(str1);
	if ((len0 < n) || (len1 < n))  return  false;
	rs = memcmp(&str0[len0 - n], &str1[len1 - n], (size_t)n);
	return  (bool)(rs ?  false : true);
}
