#ifndef _ATERM_AP_SET_H_
#define _ATERM_AP_SET_H_

#if defined(__cplusplus)
extern "C" {
#endif // __cplusplus

#define ATERM_APSET_TIMEOUT_NEVER		0xffffffff

/* error code */
#define ATERM_APSET_SUCCESS				1		// 成功
#define ATERM_APSET_PROCESSING			0		// 処理中
#define ATERM_APSET_ERROR_MEMORY		-1		// メモリエラー
#define ATERM_APSET_ERROR_NETWORK		-2		// ネットワークエラー
#define ATERM_APSET_ERROR_FINDTIMEOUT	-3		// 親機検索タイムアウト
#define ATERM_APSET_ERROR_TIMEOUT		-4		// タイムアウト
#define ATERM_APSET_ERROR_UNKNOWN		-5		// 不明のエラー
#define ATERM_APSET_ERROR_MAXAP			-6		// 最大アクセスポイント数超過
#define ATERM_APSET_ERROR_UNKNOWNAUTH	-7		// 無効な暗号化方式
#define ATERM_APSET_ERROR_USERABORT		-8		// ユーザによるキャンセル
#define ATERM_APSET_ERROR_OS			-9		// OSエラー
#define ATERM_APSET_ERROR_PHASE			-10		// 内部フェーズエラー

/* state */
#define ATERM_APSET_STATE_IDLE			0		// 未処理状態
#define ATERM_APSET_STATE_PREPARING		1		// 親機検索中状態
#define ATERM_APSET_STATE_SCANNING		2		// 親機検索中
#define ATERM_APSET_STATE_JOINING		3		// 親機接続中
#define ATERM_APSET_STATE_SETTING		4		// 情報取得中
#define ATERM_APSET_STATE_VERIFYING		5		// 情報確認中
#define ATERM_APSET_STATE_FINISHED		6		// 完了状態
#define ATERM_APSET_STATE_ABORTED		7		// 異常終了状態

typedef struct _ATERMApConfigState {
	int		state;							// 現在のステータス
	int		timeout;						// タイムアウトまでの残り時間(msec 単位)
	int		result;							// 処理結果
} ATERMApConfigState;


/* definition */
#define ATERM_SIZE_BSSID			6
#define ATERM_SIZE_SSID				32
#define ATERM_MAX_WEPKEYID			4
#define ATERM_SIZE_WEPKEY			32
#define ATERM_SIZE_WPAKEY			64

/* auth mode */
#define ATERM_AUTH_MODE_NO			0		// 暗号化なし
#define ATERM_AUTH_MODE_WEP_40BIT	1		// 40(64)bit WEP
#define ATERM_AUTH_MODE_WEP_104BIT	2		// 104(128)bit WEP
#define ATERM_AUTH_MODE_WEP_128BIT	3		// 128(152)bit WEP
#define ATERM_AUTH_MODE_WPAPSK_TKIP	4		// WPA-PSK(TKIP)
#define ATERM_AUTH_MODE_WPAPSK_AES	5		// WPA-PSK(AES)

typedef struct _ATERMApConfigParam {
	char	ssid[ATERM_SIZE_SSID];
	int		auth_mode;
	int		wepkeyid;
	char	wepkey[ATERM_MAX_WEPKEYID][ATERM_SIZE_WEPKEY];
	char	wpakey[ATERM_SIZE_WPAKEY];
} ATERMApConfigParam;

typedef void (*ATERMNotify)( ATERMApConfigState* arg );
typedef void *(*ATERMAlloc)( u32 size );
typedef void (*ATERMFree)( void* ptr );

extern	int ATERMi_ApConfigStart(int prio,int maxap,ATERMNotify notify,ATERMAlloc alloc,ATERMFree free,u32 stackSize);
extern	int ATERMi_ApConfigGetState(ATERMApConfigState *pstate);
extern	int ATERMi_ApConfigGetResult(ATERMApConfigParam *pparam);
extern	int ATERMi_ApConfigEnd(void);
extern	unsigned int ATERMi_ApConfigGetVersion(void);

#if defined(__cplusplus)
}
#endif // __cplusplus

#endif /* _NEC_AP_SET_H_ */
