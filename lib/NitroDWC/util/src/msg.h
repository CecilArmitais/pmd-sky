/*---------------------------------------------------------------------------*
	File:    msg.h

	メッセージ定義ファイル
	 by MessageEditor ver.4.8.9.2

 *---------------------------------------------------------------------------*/

#ifndef MSG_H_
#define MSG_H_

/* メッセージID */
#define MSG_SET_032          0x00000022         
#define MSG_SET_033          0x00000023         
#define MSG_SET_034          0x00000024         
#define MSG_SET_035          0x00000025         
#define MSG_SET_036          0x00000026         
#define MSG_SET_037          0x00000027         
#define MSG_SET_039          0x00000028         
#define MSG_SET_041          0x00000029         
#define MSG_SET_047          0x0000002a         
#define MSG_SET_050          0x0000002b         
#define MSG_SET_051          0x0000002c         
#define MSG_SET_052          0x0000002d         
#define MSG_SET_070          0x0000002e         
#define MSG_SET_071          0x0000002f         
#define MSG_SET_072          0x00000030         
#define MSG_SET_073          0x00000031         
#define MSG_SET_074          0x00000032         
#define MSG_SET_075          0x00000033         
#define MSG_SET_076          0x00000034         
#define MSG_SET_077          0x00000035         
#define MSG_SET_078          0x00000036         
#define MSG_SET_079          0x00000037         
#define MSG_SET_080          0x00000038         
#define MSG_SET_083          0x00000039         
#define MSG_SET_085          0x0000003a         
#define MSG_SET_088          0x0000003b         
#define MSG_SET_089          0x0000003c         
#define MSG_SET_090          0x0000003d         
#define MSG_SET_091          0x0000003e         
#define MSG_SET_092          0x0000003f         
#define MSG_SET_093          0x00000040         
#define MSG_SET_094          0x00000041         
#define MSG_SET_095          0x00000042         
#define MSG_SET_096          0x00000043         
#define MSG_SET_097          0x00000044         
#define MSG_SET_098          0x00000045         
#define MSG_SET_099          0x00000046         
#define MSG_SET_101          0x00000047         
#define MSG_SET_102          0x00000048         /* 基本的にSET_101で済ます。 */
#define MSG_SET_103          0x00000049         
#define MSG_OPT_006          0x00000017         
#define MSG_OPT_007          0x00000018         
#define MSG_OPT_008          0x00000019         
#define MSG_OPT_012          0x0000001a         
#define MSG_OPT_013          0x0000001b         
#define MSG_OPT_014          0x0000001c         
#define MSG_OPT_015          0x0000001d         
#define MSG_OPT_016          0x0000001e         /* . */
#define MSG_OPT_017          0x0000001f         
#define MSG_OPT_018          0x00000020         
#define MSG_OPT_019          0x00000021         
#define MSG_EMSG_005         0x00000002         /* (共用) 20102～20107 20109 20111～20999 52000～52098 52104～52198 52204～52298 523xx 530xx 531xx 532xx */
#define MSG_EMSG_008         0x00000003         /* (共用) 20110 */
#define MSG_EMSG_021         0x00000004         /* 51303 */
#define MSG_EMSG_022         0x00000005         /* 50003 50099 51099 51103 (ニンテンドーWi-Fiコネクタ 接続テスト用にエラーメッセージ の変更が可能であれば) */
#define MSG_EMSG_029_01      0x00000006         /* 30000 */
#define MSG_EMSG_035         0x00000007         /* 500xx (50000～50099) (ニンテンドーWi-Fiコネクタ 接続テスト用にエラーメッセージ の変更が可能であれば異なる メッセージを表示する) */
#define MSG_EMSG_036         0x00000008         /* 51099 (ニンテンドーWi-Fiコネクタ 接続テスト用にエラーメッセージ の変更が可能であれば異なる メッセージを表示する) */
#define MSG_EMSG_037         0x00000009         /* 51100～51102 */
#define MSG_EMSG_038         0x0000000a         /* 52000～52002 */
#define MSG_EMSG_041         0x0000000b         /* 52100～52103 52200～52203 */
#define MSG_EMSG_046         0x0000000c         
#define MSG_EMSG_047         0x0000000d         
#define MSG_EMSG_048         0x0000000e         
#define MSG_EMSG_049         0x0000000f         
#define MSG_EMSG_051         0x00000010         
#define MSG_EMSG_053         0x00000011         
#define MSG_EMSG_055         0x00000012         /* (共用) 20108 */
#define MSG_EMSG_056         0x00000013         /* (共用) 20101 23xxx */
#define MSG_EMSG_058         0x00000014         /* (共用) 512xx  */
#define MSG_EMSG_059         0x00000015         /* 51300～51302 */
#define MSG_EMSG_060         0x00000016         /* 52003 */
#define MSG_DLP_001          0x00000000         
#define MSG_DLP_002          0x00000001         

/* クエリID */

/* フローノード */

/* タグ特性情報 */

/* メッセージエントリ構造体 */
typedef struct MSGENTRY MSGENTRY;
struct MSGENTRY
{
    u32    mesgOffset;                          /* 日本語 */
};


#endif /* MSG_H_ */
