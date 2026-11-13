/*---------------------------------------------------------------------------*
	File:    msg.h

	メッセージ定義ファイル
	 by MessageEditor ver.4.8.9.2

 *---------------------------------------------------------------------------*/

#ifndef MSG_H_
#define MSG_H_

/* メッセージID */
#define MSG_CMN_000          0x00000000         
#define MSG_CMN_001          0x00000001         
#define MSG_CMN_002          0x00000002         
#define MSG_CMN_005          0x00000003         
#define MSG_CMN_006          0x00000004         
#define MSG_CMN_07           0x00000005         
#define MSG_CMN_08           0x00000006         
#define MSG_CMN_10           0x00000007         
#define MSG_CMN_11           0x00000008         
#define MSG_CMN_CANCEL       0x00000009         
#define MSG_CMN_ENTER        0x0000000a         
#define MSG_CMN_NO           0x0000000c         
#define MSG_CMN_RETURN       0x0000000d         
#define MSG_CMN_YES          0x0000000e         
#define MSG_CMN_NEXT         0x0000000b         
#define MSG_SET_01           0x00000064         
#define MSG_SET_02           0x00000065         
#define MSG_SET_03           0x00000066         
#define MSG_SET_04           0x0000006e         
#define MSG_SET_05           0x00000074         
#define MSG_SET_06           0x00000078         
#define MSG_SET_07           0x00000079         
#define MSG_SET_08           0x00000084         
#define MSG_SET_09           0x0000008e         
#define MSG_SET_10           0x00000099         
#define MSG_SET_11           0x0000009e         
#define MSG_SET_12           0x0000009f         
#define MSG_SET_13           0x000000a0         
#define MSG_SET_14           0x000000a1         
#define MSG_SET_15           0x000000a2         
#define MSG_SET_16           0x000000a3         
#define MSG_SET_17           0x000000a4         
#define MSG_SET_18           0x000000a5         
#define MSG_SET_19           0x000000a6         
#define MSG_SET_20           0x000000a7         
#define MSG_SET_21           0x000000a8         
#define MSG_SET_22           0x000000a9         
#define MSG_SET_23           0x000000aa         
#define MSG_SET_24           0x000000ab         
#define MSG_SET_25           0x000000ac         
#define MSG_SET_26           0x000000ad         
#define MSG_SET_27           0x000000ae         
#define MSG_SET_28           0x000000af         
#define MSG_SET_29           0x000000b0         
#define MSG_SET_30           0x000000b1         
#define MSG_SET_31           0x000000b2         
#define MSG_SET_032          0x00000067         
#define MSG_SET_033          0x00000068         
#define MSG_SET_034          0x00000069         
#define MSG_SET_035          0x0000006a         
#define MSG_SET_036          0x0000006b         
#define MSG_SET_037          0x0000006c         
#define MSG_SET_38           0x000000b3         
#define MSG_SET_039          0x0000006d         
#define MSG_SET_40           0x000000b4         
#define MSG_SET_041          0x0000006f         
#define MSG_SET_40_          0x000000b5         
#define MSG_SET_41_          0x000000b6         
#define MSG_SET_42           0x000000b7         
#define MSG_SET_43           0x000000b8         
#define MSG_SET_44           0x000000b9         
#define MSG_SET_45           0x000000ba         
#define MSG_SET_046          0x00000070         
#define MSG_SET_047          0x00000071         
#define MSG_SET_048          0x00000072         
#define MSG_SET_049          0x00000073         
#define MSG_SET_050          0x00000075         
#define MSG_SET_051          0x00000076         
#define MSG_SET_052          0x00000077         
#define MSG_SET_53           0x000000bb         
#define MSG_SET_54           0x000000bc         
#define MSG_SET_55           0x000000bd         
#define MSG_SET_56           0x000000be         
#define MSG_SET_58           0x000000bf         
#define MSG_SET_59           0x000000c0         
#define MSG_SET_60           0x000000c1         
#define MSG_SET_61           0x000000c2         
#define MSG_SET_62           0x000000c3         
#define MSG_SET_63           0x000000c4         
#define MSG_SET_070          0x0000007a         
#define MSG_SET_071          0x0000007b         
#define MSG_SET_072          0x0000007c         
#define MSG_SET_073          0x0000007d         
#define MSG_SET_074          0x0000007e         
#define MSG_SET_075          0x0000007f         
#define MSG_SET_076          0x00000080         
#define MSG_SET_077          0x00000081         
#define MSG_SET_078          0x00000082         
#define MSG_SET_079          0x00000083         
#define MSG_SET_080          0x00000085         
#define MSG_SET_081          0x00000086         
#define MSG_SET_082          0x00000087         
#define MSG_SET_083          0x00000088         
#define MSG_SET_085          0x00000089         
#define MSG_SET_086          0x0000008a         
#define MSG_SET_087          0x0000008b         
#define MSG_SET_088          0x0000008c         
#define MSG_SET_089          0x0000008d         
#define MSG_SET_090          0x0000008f         
#define MSG_SET_091          0x00000090         
#define MSG_SET_092          0x00000091         
#define MSG_SET_093          0x00000092         
#define MSG_SET_094          0x00000093         
#define MSG_SET_095          0x00000094         
#define MSG_SET_096          0x00000095         
#define MSG_SET_097          0x00000096         
#define MSG_SET_098          0x00000097         
#define MSG_SET_099          0x00000098         
#define MSG_SET_100          0x0000009a         
#define MSG_SET_101          0x0000009b         
#define MSG_SET_102          0x0000009c         /* 基本的にSET_101で済ます。 */
#define MSG_SET_103          0x0000009d         
#define MSG_OPT_001          0x00000050         
#define MSG_OPT_002          0x00000051         
#define MSG_OPT_003          0x00000052         
#define MSG_OPT_004          0x00000053         
#define MSG_OPT_005          0x00000054         
#define MSG_OPT_006          0x00000055         
#define MSG_OPT_007          0x00000056         
#define MSG_OPT_008          0x00000057         
#define MSG_OPT_009          0x00000058         
#define MSG_OPT_010          0x00000059         
#define MSG_OPT_010_01       0x0000005a         
#define MSG_OPT_011          0x0000005b         
#define MSG_OPT_012          0x0000005c         
#define MSG_OPT_013          0x0000005d         
#define MSG_OPT_014          0x0000005e         
#define MSG_OPT_015          0x0000005f         
#define MSG_OPT_016          0x00000060         /* . */
#define MSG_OPT_017          0x00000061         
#define MSG_OPT_018          0x00000062         
#define MSG_OPT_019          0x00000063         
#define MSG_EMSG_001         0x00000011         /* 10000 10001 */
#define MSG_EMSG_002         0x00000012         /* 10002 */
#define MSG_EMSG_003         0x00000013         /* 10003 */
#define MSG_EMSG_004         0x00000014         /*   */
#define MSG_EMSG_005         0x00000015         /* (共用) 20102～20107 20109 20111～20999 52000～52098 52104～52198 52204～52298 523xx 530xx 531xx 532xx */
#define MSG_EMSG_006         0x00000016         
#define MSG_EMSG_007         0x00000017         
#define MSG_EMSG_008         0x00000018         /* (共用) 20110 */
#define MSG_EMSG_009         0x00000019         
#define MSG_EMSG_010         0x0000001a         
#define MSG_EMSG_011         0x0000001b         
#define MSG_EMSG_012         0x0000001c         
#define MSG_EMSG_013         0x0000001d         
#define MSG_EMSG_014         0x0000001e         
#define MSG_EMSG_015         0x0000001f         
#define MSG_EMSG_016         0x00000020         
#define MSG_EMSG_017         0x00000021         
#define MSG_EMSG_018         0x00000022         
#define MSG_EMSG_019         0x00000023         
#define MSG_EMSG_020         0x00000024         
#define MSG_EMSG_021         0x00000025         /* 51303 */
#define MSG_EMSG_022         0x00000026         /* 50003 50099 51099 51103 (ニンテンドーWi-Fiコネクタ 接続テスト用にエラーメッセージ の変更が可能であれば) */
#define MSG_EMSG_023         0x00000027         
#define MSG_EMSG_024         0x00000028         
#define MSG_EMSG_025         0x00000029         
#define MSG_EMSG_026         0x0000002a         
#define MSG_EMSG_027         0x0000002b         
#define MSG_EMSG_027_01      0x0000002c         
#define MSG_EMSG_028         0x0000002d         
#define MSG_EMSG_029         0x0000002e         
#define MSG_EMSG_029_01      0x0000002f         /* 30000 */
#define MSG_EMSG_030         0x00000030         
#define MSG_EMSG_031         0x00000031         /* 51099 51100～51102 51104～51198 51300～51398  */
#define MSG_EMSG_032         0x00000032         /* 52000～52003 52100～52103 52200～52203   */
#define MSG_EMSG_033         0x00000033         /* 40001 */
#define MSG_EMSG_034         0x00000034         /* 40002 */
#define MSG_EMSG_035         0x00000035         /* 500xx (50000～50099) (ニンテンドーWi-Fiコネクタ 接続テスト用にエラーメッセージ の変更が可能であれば異なる メッセージを表示する) */
#define MSG_EMSG_036         0x00000036         /* 51099 (ニンテンドーWi-Fiコネクタ 接続テスト用にエラーメッセージ の変更が可能であれば異なる メッセージを表示する) */
#define MSG_EMSG_037         0x00000037         /* 51100～51102 */
#define MSG_EMSG_038         0x00000038         /* 52000～52002 */
#define MSG_EMSG_039         0x00000039         
#define MSG_EMSG_040         0x0000003a         
#define MSG_EMSG_041         0x0000003b         /* 52100～52103 52200～52203 */
#define MSG_EMSG_042         0x0000003c         
#define MSG_EMSG_043         0x0000003d         /* 530xx 531xx 532xx */
#define MSG_EMSG_044         0x0000003e         
#define MSG_EMSG_045         0x0000003f         
#define MSG_EMSG_046         0x00000040         
#define MSG_EMSG_047         0x00000041         
#define MSG_EMSG_048         0x00000042         
#define MSG_EMSG_049         0x00000043         
#define MSG_EMSG_050         0x00000044         /* （使用するかどうか未定） */
#define MSG_EMSG_051         0x00000045         
#define MSG_EMSG_052         0x00000046         
#define MSG_EMSG_053         0x00000047         
#define MSG_EMSG_054         0x00000048         /* 500xx (50000～50099) */
#define MSG_EMSG_055         0x00000049         /* (共用) 20108 */
#define MSG_EMSG_056         0x0000004a         /* (共用) 20101 23xxx */
#define MSG_EMSG_057         0x0000004b         /* 51103 */
#define MSG_EMSG_058         0x0000004c         /* (共用) 512xx  */
#define MSG_EMSG_059         0x0000004d         /* 51300～51302 */
#define MSG_EMSG_060         0x0000004e         /* 52003 */
#define MSG_MOVE_001         0x00060000         
#define MSG_MOVE_002         0x00060001         
#define MSG_MOVE_003         0x00060002         
#define MSG_MOVE_004         0x00060003         
#define MSG_MOVE_005         0x00060004         
#define MSG_MOVE_006         0x00060005         
#define MSG_DLP_001          0x0000000f         
#define MSG_DLP_002          0x00000010         
#define MSG_FNTR_000         0x0000004f         /* フォント登録用 翻訳不要 */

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
