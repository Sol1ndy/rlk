# 흐름(flow/uninstall): 자리 표시 몹 · 점수 · 저장소 · 청크 고정, 맵의 하늘 · 짓기 고리 멈춤(맵의 블록은 남음)
function rlk:flow/uninstall
# 중간보스: 전투 정리 · 보스바 · 점수 · 경기장 청크 고정 해제
function rlk:mboss/uninstall
# 균형치(tools/build_balance.py): 그로기 몹의 AI · 마름모 줄 · 점수
function rlk:bal/uninstall
scoreboard objectives remove lcSeen
execute as @a[tag=player] run function rlk:char/motion/stop
# 시스템 제거: 임시 엔티티/UI 아이템/스코어보드 정리 후 틱 처리 정지 (사용: /function rlk:uninstall)
kill @e[tag=rlk_plkb]
kill @e[tag=rlk_plkb_source]
scoreboard objectives remove pkbT
kill @e[tag=rlk_melee_origin]
kill @e[tag=rlk_mapv]
kill @e[tag=dmgText]
kill @e[type=minecraft:interaction,tag=atkBlock]
kill @e[type=minecraft:interaction,tag=atkStrike]
kill @e[tag=rlk_mshield]
kill @e[tag=rlk_hb_bg]
kill @e[tag=rlk_hb_fg]
kill @e[tag=rlk_hb_num]
kill @e[tag=rlk_hb_lv]
kill @e[tag=rlk_hb_icon]
kill @e[tag=rlk_frz_ice]
kill @e[tag=rlk_shfx]
function rlk:player/death/uninstall
execute as @a[tag=player] if entity @e[tag=rlk_view,limit=1] run function rlk:view/teardown
kill @e[tag=rlk_view]
tag @a remove rlk_body
team remove rlk_cam
team remove rlk_stun
data remove storage rlk:view cam
execute in minecraft:overworld run forceload remove 113 0 127 10
clear @a *[minecraft:custom_data~{rlk_char:1b}]
# 보스 전투가 만든 보조 엔티티(rlk_room 표식)
kill @e[tag=rlk_room]
# 휘두르기: 지금 판은 점프 힘 수정자만 쓴다. 이동 속도 수정자는 D12 판에서 남았을 수 있는 것(player/swing/legacy)
execute as @a run attribute @s minecraft:movement_speed modifier remove rlk:swing_hold
execute as @a run attribute @s minecraft:jump_strength modifier remove rlk:swing_hold
tag @a remove rlk_sw13
tag @e remove rlk_mob
clear @a *[minecraft:custom_data~{rlk_ui:{}}]
# 속성 원복
execute as @a run attribute @s minecraft:max_health base set 20
execute as @a run attribute @s minecraft:movement_speed base set 0.1
execute as @a run attribute @s minecraft:attack_speed base set 4
execute as @a run attribute @s minecraft:attack_damage base set 1
scoreboard objectives remove atk
scoreboard objectives remove atkCD
scoreboard objectives remove atkSpeed
scoreboard objectives remove avId
scoreboard objectives remove buT
scoreboard objectives remove cboIdle
scoreboard objectives remove cmEl
scoreboard objectives remove comboStep
scoreboard objectives remove critChance
scoreboard objectives remove critDamage
scoreboard objectives remove curHealth
scoreboard objectives remove dashCool
scoreboard objectives remove dashDX
scoreboard objectives remove dashDZ
scoreboard objectives remove dashInvT
scoreboard objectives remove dashMoveT
scoreboard objectives remove dashPX
scoreboard objectives remove dashPZ
scoreboard objectives remove dashUX
scoreboard objectives remove dashUZ
scoreboard objectives remove dashUpN
scoreboard objectives remove parAt
scoreboard objectives remove parLk
scoreboard objectives remove parHit
scoreboard objectives remove dgAt
scoreboard objectives remove dgRw
scoreboard objectives remove cb
team remove rlk_cbred
kill @e[tag=rlk_cb_fx]
kill @e[tag=rlk_dgo]
# round V (lane VP): 박자 — 세워 둔 몹 · 기울인 부품 · 늘인 보간을 되돌리고(beat/end) 그 점수판 · 표식 · 대역 리그를 지운다
function rlk:player/def/beat/end
kill @e[tag=rlk_pl]
kill @e[tag=rlk_pl_basis]
kill @e[type=minecraft:marker,tag=rlk_bt_pt]
scoreboard objectives remove btD
scoreboard objectives remove btD0
scoreboard objectives remove btTp
scoreboard objectives remove plActive
scoreboard objectives remove plTick
scoreboard objectives remove plClip
scoreboard objectives remove plLen
scoreboard objectives remove pbGlow
scoreboard objectives remove pbTint
scoreboard objectives remove dmOn
scoreboard objectives remove dmT
scoreboard objectives remove dmKind
scoreboard objectives remove dmChar
schedule clear rlk:char/motion/death/run
scoreboard objectives remove dead
scoreboard objectives remove def
scoreboard objectives remove devMode
scoreboard objectives remove dthP
scoreboard objectives remove dthT
scoreboard objectives remove frzT
scoreboard objectives remove fxT
scoreboard objectives remove gold
scoreboard objectives remove hpKey
scoreboard objectives remove hpMaxPrev
scoreboard objectives remove hudHold
scoreboard objectives remove init
scoreboard objectives remove intOwner
scoreboard objectives remove level
scoreboard objectives remove life
scoreboard objectives remove maxHealth
scoreboard objectives remove mhp0
scoreboard objectives remove mhpC
scoreboard objectives remove mhpM
scoreboard objectives remove moveSpeed
scoreboard objectives remove msid
scoreboard objectives remove pid
scoreboard objectives remove rcT
scoreboard objectives remove rcU
scoreboard objectives remove room
scoreboard objectives remove stacks
scoreboard objectives remove stepT
scoreboard objectives remove stunT
scoreboard objectives remove swCut
scoreboard objectives remove swHold
scoreboard objectives remove swT
scoreboard objectives remove swPrev
scoreboard objectives remove swJump
scoreboard objectives remove swungAt
scoreboard objectives remove tmp
scoreboard objectives remove ttlT
scoreboard objectives remove uiCd
scoreboard objectives remove vAimT
scoreboard objectives remove vBig
scoreboard objectives remove vTtp
scoreboard objectives remove vhp
scoreboard objectives remove view
scoreboard objectives remove stage
# load 가 만든 나머지 점수판
scoreboard objectives remove foodC
scoreboard objectives remove hpDmg
scoreboard objectives remove hpDth
scoreboard objectives remove hpOk
scoreboard objectives remove sneakT
scoreboard objectives remove hbW
scoreboard objectives remove hbH
scoreboard objectives remove hbM
scoreboard objectives remove rlkLeave
execute in minecraft:overworld run forceload remove 1000000 1000000
data modify storage rlk:config installed set value 0b
scoreboard objectives remove snd
scoreboard objectives remove pmAtkPending
scoreboard objectives remove pmAtkStep
scoreboard objectives remove pmAtkKind
scoreboard objectives remove pmStrike
scoreboard objectives remove pmSecond
scoreboard objectives remove pmThird
scoreboard objectives remove pmChain
scoreboard objectives remove pmMoveLock
scoreboard objectives remove pmLockUntil
scoreboard objectives remove pmActive
scoreboard objectives remove pmTick
scoreboard objectives remove pmLen
scoreboard objectives remove pmChar
scoreboard objectives remove pmSpeed
scoreboard objectives remove pmAcc
scoreboard objectives remove pmStep
data remove storage rlk:player_motion active
scoreboard objectives remove pmVisible
scoreboard objectives remove pmRigChar
scoreboard objectives remove pmLocMode
scoreboard objectives remove pmWantMode
scoreboard objectives remove pmLocT
scoreboard objectives remove pmLocAcc
scoreboard objectives remove pmLocSpeed
scoreboard objectives remove pmBlend
scoreboard objectives remove pmPX
scoreboard objectives remove pmPZ
scoreboard objectives remove pmPosValid
scoreboard objectives remove pmWeapon
scoreboard objectives remove pmWantW
scoreboard objectives remove pmSheath
scoreboard objectives remove pmShT
scoreboard objectives remove pmLocS
scoreboard objectives remove pmShFx
scoreboard objectives remove pmWAt
scoreboard objectives remove pmWModel
data remove storage rlk:player_motion loco
scoreboard objectives remove bu
scoreboard objectives remove buTrail
scoreboard objectives remove buLast
scoreboard objectives remove buT
tellraw @a {"text":"[홍련] 시스템이 제거되었습니다. (/reload 하면 다시 설치됩니다. 완전히 끄려면 데이터팩을 비활성화하세요)","color":"red"}
