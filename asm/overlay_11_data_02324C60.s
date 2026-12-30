	.include "asm/macros.inc"
	.include "overlay_11_022EDD14.inc"
	.include "overlay_11.inc"

.public ov11_022F1800
.public GetIdLiveActor
.public GetCollisionBoxLiveActor
.public GetCollisionBoxCenterLiveActor
.public GetHeightLiveActor
.public GetDirectionLiveActor
.public GetAttributeBitfieldLiveActor
.public SetPositionInitialLiveActor
.public SetMovementRangeLiveActor
.public SetPositionLiveActorVeneer
.public SetHeightLiveActor
.public SetDirectionLiveActor
.public SetAnimationLiveActor
.public SetEffectLiveActor
.public SetAttributeBitfieldLiveActorWrapper
.public ResetAttributeBitfieldLiveActorWrapper
.public SetBlinkLiveActor
.public SetPositionOffsetLiveActor
.public GetAnimationStatusLiveActor
.public GetEffectStatusLiveActor
.public GetIdLiveObject
.public GetCollisionBoxLiveObject
.public GetCollisionBoxCenterLiveObject
.public GetHeightLiveObject
.public GetDirectionLiveObject
.public GetAttributeBitfieldLiveObject
.public SetPositionInitialLiveObject
.public SetMovementRangeLiveObject
.public SetPositionLiveObjectVeneer
.public SetHeightLiveObject
.public SetDirectionLiveObject
.public SetAnimationLiveObject
.public SetEffectLiveObject
.public SetAttributeBitfieldLiveObjectWrapper
.public ResetAttributeBitfieldLiveObjectWrapper
.public SetBlinkLiveObject
.public SetPositionOffsetLiveObject
.public GetAnimationStatusLiveObject
.public GetEffectStatusLiveObject
.public GetIdLivePerformer
.public GetCollisionBoxLivePerformer
.public GetCollisionBoxCenterLivePerformer
.public GetHeightLivePerformer
.public GetDirectionLivePerformer
.public GetAttributeBitfieldLivePerformer
.public SetPositionInitialLivePerformer
.public SetMovementRangeLivePerformer
.public SetPositionLivePerformerVeneer
.public SetHeightLivePerformer
.public SetDirectionLivePerformer
.public SetAnimationLivePerformer
.public SetEffectLivePerformer
.public SetAttributeBitfieldLivePerformerWrapper
.public ResetAttributeBitfieldLivePerformerWrapper
.public SetBlinkLivePerformer
.public SetPositionOffsetLivePerformer
.public GetAnimationStatusLivePerformer
.public GetEffectStatusLivePerformer
.public UpdateTeamInfoBox
.public UpdateTeamInfoBox
.public EatOverworldGummiEntryPoint
.public EatOverworldGummiDestructor
.public EatOverworldGummiFrameUpdate
.public ov11_022FF500
.public ov11_022FF588
.public ov11_022FF5D0
.public ov11_022FFAF0
.public ov11_022FFE80
.public ov11_022FFF00
.public ov11_023007AC
.public ov11_023007F0
.public ov11_0230084C
.public ov11_02300B50
.public ov11_02300B9C
.public ov11_02300BF8
.public CreateTopGroundMenu
.public CloseTopGroundMenu
.public UpdateTopGroundMenu
.public GroundBagOthersMenuEntryPoint
.public GroundBagOthersMenuDestructor
.public GroundBagOthersMenuFrameUpdate
.public ov11_02302004
.public ov11_02302030
.public ov11_02302C38
.public ov11_02302C64
.public ov11_02302D8C
.public ov11_02302DB8
.public FreeDiaryAndFaqBoardMenuMenu
.public DiaryAndFaqBoardMenuFrameUpdate
.public ov11_02303B04
.public ov11_02303B50
.public ov11_023043BC
.public ov11_023043E8
.public ov11_02304414
.public ov11_02304528
.public ov11_02304554
.public ov11_02304580
.public ov11_0230468C
.public ov11_023046B8
.public ov11_023046E4
.public ov11_023048D4
.public ov11_02304900
.public ov11_0230492C
.public ov11_02304AF4
.public ov11_02304B20
.public ov11_02304B4C
.public ov11_02304BD8
.public ov11_02304C04
.public ov11_02304C30
.public ov11_0230A0D4
.public ov11_0230A100
.public ov11_0230D744
.public ov11_0230D770
.public ov11_0230D7B8
.public ov11_0230D7DC
.public ov11_0230D8AC
.public ov11_0230D8D0
.public ov11_0230D940
.public ov11_0230D96C
.public ov11_0230D9B4
.public ov11_0230D9D8
.public ov11_0230DAD8
.public ov11_0230DAFC
.public ov11_0230DB98
.public ov11_0230DBE8
.public ov11_0230DCB8
.public ov11_0230DCD8
.public ov11_0230DE84
.public ov11_0230DEF8
.public ov11_0230DF5C
.public ov11_0230E008
.public ov11_0230E060
.public ov11_0230E154
.public ov11_0230E174
.public ov11_0230E178
.public ov11_0230E344
.public ov11_0230E3E4
.public ov11_0230E434
.public ov11_0230E4A0
.public ov11_0230E4FC
.public ov11_0230E5F4
.public ov11_0230E614
.public HandleControlsTopScreenGround
.public ov11_0230E7EC
.public ov11_0230E8D0
.public ov11_0230E920
.public ov11_0230E978
.public ov11_0230EB60
.public ov11_0230F35C
.public ov11_0230F378
.public ov11_0230F37C
.public ov11_02310074
.public ov11_02310344
.public ov11_0231062C
.public ov11_02310694
.public ov11_02310734
.public ov11_02310838
.public ov11_0231084C
.public ov11_02310850
.public ov11_02310A58
.public ov11_02310AD0
.public ov11_02310BA0
.public ov11_02310C54
.public ov11_02310CA4
.public ov11_02310EC8
.public ov11_02310EE8
.public ov11_02310FC0
.public ov11_02311074
.public ov11_02311290
.public ov11_0231132C
.public ov11_02311380
.public ov11_023113B8
.public ov11_0231152C
.public ov11_0231154C
.public ov11_02311590
.public ov11_023115F4
.public ov11_023117C0
.public ov11_0231182C
.public ov11_02311880
.public ov11_023118B8
.public ov11_02311A2C
.public ov11_02311A4C
.public ov11_02311A90
.public ov11_02311AF4
.public ov11_02311CC0
.public ov11_02311D2C
.public ov11_02311D80
.public ov11_02311E2C
.public ov11_02311F20
.public ov11_02311F40
.public ov11_02311F44
.public ov11_02312100
.public ov11_02312170
.public ov11_02312200
.public ov11_02312264
.public ov11_02312348
.public ov11_0231241C
.public ov11_0231243C
.public ov11_0231248C
.public ov11_02312540
.public ov11_02312730
.public ov11_02312804
.public ov11_02313930
.public ov11_023139CC
.public ov11_02313AB8
.public ov11_02313AD8
.public HandleTeamStatsGround
.public ov11_02313CB0
.public ov11_02313D18
.public ov11_02313D90
.public ov11_02316454
.public ov11_023164AC
.public ov11_023165A4
.public ov11_023165C4
.public ov11_023165C8
.public ov11_0231678C
.public ov11_0231684C
.public ov11_0231689C
.public ov11_02314FF8
.public ov11_02315504
.public ov11_023156B8
.public ov11_02315758
.public ov11_02315824
.public ov11_02315140
.public ov11_02315A9C
.public ov11_02315C08
.public ov11_02315E20
.public ov11_02315ED8
.public ov11_02316018
.public ov11_02315278
.public ov11_02315278
.public ov11_02316168
.public ov11_02316168
.public ov11_023163E0
.public ov14_0238B708
.public SentryRunState
.public DuskullBankEntryPoint
.public DuskullBankDestructor
.public DuskullBankFrameUpdate
.public ov16_0238C148
.public ov16_0238C1CC
.public ov16_0238C1F8
.public ov17_0238A140
.public ov17_0238A71C
.public ov17_0238A754
.public LinkShopEntryPoint
.public LinkShopDestructor
.public LinkShopMainManager
.public SpindaBarResume
.public SpindaBarDestruct
.public SpindaBarMenuUpdate
.public SpindaBarEntry
.public SpindaBarDestruct
.public SpindaBarMenuUpdate
.public RecycleShopEntryPointResume
.public RecycleShopDestructor
.public RecycleShopFrameUpdate
.public RecycleShopEntryPointFirst
.public RecycleShopDestructor
.public RecycleShopFrameUpdate
.public SwapShopEntryPoint
.public SwapShopDestructor
.public SwapShopMainManager
.public KecleonShopEntryPoint
.public KecleonShopDestructor
.public KecleonShopFrameUpdate
.public KangaskhanStorageEntryPoint
.public KangaskhanStorageDestructor
.public KangaskhanStorageFrameUpdate
.public ov24_0238C1D4
.public ov24_0238C340
.public ov24_0238C36C
.public ov25_0238B134
.public ov25_0238B1CC
.public ov25_0238B1F8
.public MissionRewardOverlayEntryPoint
.public MissionRewardOverlayDestructor
.public MissionRewardOverlayFrameUpdate
.public ApplyRuleDungeonEffectsEntryPoint
.public ApplyRuleDungeonEffectsDestructor
.public ApplyRuleDungeonEffectsFrameUpdate
.public ExitDungeon1EntryPoint
.public ExitDungeon1Destructor
.public ExitDungeon1FrameUpdate
.public UnkOv26EntryPointEu0238b754
.public UnkOv26DestructorEu0238b780
.public UnkOv26FrameUpdateEu0238b7ac
.public DungeonExitEntryPoint2
.public DungeonExitDestructor2
.public DungeonExitFrameUpdate2
.public ov27_0238A140
.public ov27_0238A388
.public ov27_0238A3A4
.public ov27_0238BA7C
.public ov27_0238BB54
.public ov27_0238BB80
.public ov11_0232295C
.public ov11_02322964
.public ov11_0232296C

	.data
	.global ov11_02324C60
ov11_02324C60:
	.byte 0x00, 0x00, 0x00, 0x00
	.global ov11_02324C64
ov11_02324C64:
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
	.global ov11_02324C6C
ov11_02324C6C:
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
	.global ov11_02324C74
ov11_02324C74:
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
	.global ov11_02324C7C
ov11_02324C7C:
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
	.global ov11_02324C84
ov11_02324C84:
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
	.global ov11_02324C8C
ov11_02324C8C:
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
	.global ov11_02324C94
ov11_02324C94:
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
	.global ov11_02324C9C
ov11_02324C9C:
	.byte 0x00, 0x00, 0x00, 0x00
	.global ov11_02324CA0
ov11_02324CA0:
	.byte 0x00, 0x00, 0x00, 0x00
	.global UNIONALL_RAM_ADDRESS
UNIONALL_RAM_ADDRESS:
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
	.global ov11_02324CAC
ov11_02324CAC:
	.byte 0x00, 0x00, 0x00, 0x00
	.global ov11_02324CB0
ov11_02324CB0:
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
	.global ov11_02324CBC
ov11_02324CBC:
	.byte 0x00, 0x00, 0x00, 0x00
	.global GROUND_STATE_MAP
GROUND_STATE_MAP:
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
	.global ov11_02324CC8
ov11_02324CC8:
	.byte 0x00, 0x00, 0x00, 0x00
	.byte 0x00, 0x00, 0x00, 0x00
	.global ov11_02324CD0
ov11_02324CD0:
	.byte 0x00, 0x00, 0xFF, 0xFF, 0xFF, 0xFF, 0x00, 0x00
	.global ov11_02324CD8
ov11_02324CD8:
	.byte 0x00, 0x00, 0x00, 0x00
	.byte 0x00, 0x00, 0x00, 0x00
	.global ov11_02324CE0
ov11_02324CE0:
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
	.global ov11_02324CE8
ov11_02324CE8:
	.byte 0x00, 0x20, 0x00, 0x00
	.byte 0x00, 0x40, 0x01, 0x00
	.global ov11_02324CF0
ov11_02324CF0:
	.byte 0x00, 0x00, 0x00, 0x00
	.global GROUND_STATE_PTRS
GROUND_STATE_PTRS:
	.byte 0x00, 0x00, 0x00, 0x00
	.global ov11_02324CF8
ov11_02324CF8:
	.byte 0x00, 0x00, 0x00, 0x00
	.byte 0x00, 0x00, 0x00, 0x00
	.global ov11_02324D00
ov11_02324D00:
	.byte 0x00, 0x00, 0x00, 0x00
	.global ov11_02324D04
ov11_02324D04:
	.byte 0x00, 0x00, 0x00, 0x00
	.global ov11_02324D08
ov11_02324D08:
	.byte 0x00, 0x00, 0x00, 0x00
	.global ov11_02324D0C
ov11_02324D0C:
	.byte 0xBD, 0x02, 0xBD, 0x02, 0x00, 0x00, 0x00, 0x00
	.global ov11_02324D14
ov11_02324D14:
#if defined(EUROPE)
	.byte 0xFF, 0xFF, 0xCB, 0x01
#elif defined(JAPAN)
	.byte 0xFF, 0xFF, 0xB4, 0x01
#else
	.byte 0xFF, 0xFF, 0xAF, 0x01
#endif
	.byte 0x00, 0x00, 0x00, 0x00
	.global ov11_02324D1C
ov11_02324D1C:
	.byte 0xD5, 0x00, 0xD5, 0x00, 0x00, 0x00, 0x00, 0x00
	.global ov11_02324D24
ov11_02324D24:
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
	.global ov11_02324D2C
ov11_02324D2C:
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
	.global ov11_02324D34
ov11_02324D34:
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
	.byte 0x00, 0x00, 0x00, 0x00
	.global ov11_02324D40
ov11_02324D40:
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
	.global ov11_02324D48
ov11_02324D48:
	.byte 0x00, 0x00, 0x00, 0x00
	.global ov11_02324D4C
ov11_02324D4C:
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
	.global ov11_02324D54
ov11_02324D54:
	.byte 0x00, 0x00, 0x00, 0x00
	.global ov11_02324D58
ov11_02324D58:
	.byte 0x00, 0x00, 0x00, 0x00
	.byte 0x00, 0x00, 0x00, 0x00
	.global ov11_02324D60
ov11_02324D60:
	.word ov11_0232295C
	.word ov11_0232296C
	.word ov11_02322964
	.global ov11_02324D6C
ov11_02324D6C:
	.byte 0x00, 0x00, 0x00, 0x00
	.global ov11_02324D70
ov11_02324D70:
	.byte 0x00, 0x00, 0x00, 0x00
	.global ov11_02324D74
ov11_02324D74:
	.byte 0x00, 0x00, 0x00, 0x00
	.global ov11_02324D78
ov11_02324D78:
	.byte 0x00, 0x00, 0x00, 0x00
	.global ov11_02324D7C
ov11_02324D7C:
	.byte 0x00, 0x00, 0x00, 0x00
	.global ov11_02324D80
ov11_02324D80:
	.byte 0x00, 0x00, 0x00, 0x00
	.global ov11_02324D84
ov11_02324D84:
	.byte 0x00, 0x00, 0x00, 0x00
	.global ov11_02324D88
ov11_02324D88:
	.byte 0x00, 0x00, 0x00, 0x00
	.global ov11_02324D8C
ov11_02324D8C:
	.byte 0x00, 0x00, 0x00, 0x00
	.global ov11_02324D90
ov11_02324D90:
	.byte 0x00, 0x00, 0x00, 0x00
	.global ov11_02324D94
ov11_02324D94:
	.byte 0x00, 0x00, 0x00, 0x00
	.global ov11_02324D98
ov11_02324D98:
	.byte 0x00, 0x00, 0x00, 0x00
	.byte 0x00, 0x00, 0x00, 0x00
	.global EXCLUSIVE_ITEM_REQUIREMENTS_PTR
EXCLUSIVE_ITEM_REQUIREMENTS_PTR:
	.byte 0x00, 0x00, 0x00, 0x00
	.global SWAP_SHOP_INVENTORY_PTRS
SWAP_SHOP_INVENTORY_PTRS:
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
	.global SPINDA_CAFE_OVERLAY_STATUS
SPINDA_CAFE_OVERLAY_STATUS:
	.byte 0x00, 0x00, 0x00, 0x00
	.global ov11_02324DB0
ov11_02324DB0:
	.byte 0x00, 0x00, 0x00, 0x00
	.global RECYCLE_SHOP_OVERLAY_STATUS
RECYCLE_SHOP_OVERLAY_STATUS:
	.byte 0x00, 0x00, 0x00, 0x00
	.global ov11_02324DB8
ov11_02324DB8:
	.byte 0x00, 0x00, 0x00, 0x00
	.global ov11_02324DBC
ov11_02324DBC:
	.byte 0x00, 0x00, 0x00, 0x00
	.global ov11_02324DC0
ov11_02324DC0:
	.byte 0x00, 0x00, 0x00, 0x00
	.global ov11_02324DC4
ov11_02324DC4:
	.byte 0x00, 0x00, 0x00, 0x00
	.global ov11_02324DC8
ov11_02324DC8:
	.byte 0x00, 0x00, 0x00, 0x00
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
	.global ov11_02324DD4
ov11_02324DD4:
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
	.global ov11_02324DDC
ov11_02324DDC:
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
	.global WORLD_MAP_MODE
WORLD_MAP_MODE:
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
	.byte 0x00, 0x00, 0x00, 0x00
	.global ov11_02324DF0
ov11_02324DF0:
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
	.global ov11_02324DF8
ov11_02324DF8:
	.byte 0x00, 0x00, 0x00, 0x00
	.byte 0x00, 0x00, 0x00, 0x00
	.global ov11_02324E00
ov11_02324E00:
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
	.global ov11_02324E08
ov11_02324E08:
	.byte 0x00, 0x00, 0x00, 0x00
	.byte 0x00, 0x00, 0x00, 0x00
	.global ov11_02324E10
ov11_02324E10:
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
	.global ov11_02324E18
ov11_02324E18:
	.byte 0x00, 0x00, 0x00, 0x00
	.byte 0x00, 0x00, 0x00, 0x00
	.global ov11_02324E20
ov11_02324E20:
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
	.global ov11_02324E28
ov11_02324E28:
	.byte 0x00, 0x00, 0x00, 0x00
	.byte 0x00, 0x00, 0x00, 0x00
	.global ov11_02324E30
ov11_02324E30:
	.byte 0x00, 0x00, 0x00, 0x00
	.global ov11_02324E34
ov11_02324E34:
	.byte 0x00, 0x00, 0x00, 0x00
	.global ov11_02324E38
ov11_02324E38:
	.word ov11_02314FF8
	.word ov11_02315504
	.word ov11_023156B8
	.word ov11_02315758
	.word ov11_02315824
	.word ov11_02315140
	.word ov11_02315A9C
	.word ov11_02315C08
	.word ov11_02315E20
	.word ov11_02315ED8
	.word ov11_02316018
	.word ov11_02315278
	.word ov11_02315278
	.word ov11_02316168
	.word ov11_02316168
	.word ov11_023163E0
	.global ov11_02324E78
ov11_02324E78:
	.byte 0x00, 0x00, 0x00, 0x00

