# 박자(퍼펙트 패링 · 닷지)부터: 세워 둔 몹 · 기울인 부품 · 늘인 보간을 되돌린다(점수판과 표식이 남아 있을 때)
function rlk:player/def/beat/end
# 설정: 흰 방에서 돌려보내고 트리거와 저장소를 치운다(맨 먼저: 아래 줄들이 플레이어의 자리와 점수를 지운다)
function rlk:settings/uninstall
# 흐름(flow/uninstall): 자리 표시 몹 · 점수 · 저장소 · 청크 고정, 맵의 하늘 · 짓기 고리 멈춤(맵의 블록은 남음)
function rlk:flow/uninstall
# 이야기의 장면(tools/build_story.py). mboss/uninstall 보다 먼저: 덮개를 걷는 줄(boss/scarlet/fx/hud/clear)이 뒤에 오면 지운 점수판 hrFx 를 다시 만든다
function rlk:story/stop
# 중간보스: 전투 정리 · 보스바 · 점수 · 경기장 청크 고정 해제
function rlk:mboss/uninstall
# 균형치(tools/build_balance.py): 그로기 몹의 AI · 마름모 줄 · 점수
function rlk:bal/uninstall
scoreboard objectives remove lcSeen
execute as @a[tag=player] run function rlk:char/motion/stop
# 시스템 제거: 임시 엔티티/UI 아이템/스코어보드 정리 후 틱 처리 정지 (사용: /function rlk:uninstall)
# 베타 스킬 · 에너지 · 넉다운 · HUD
kill @e[type=minecraft:marker,tag=rlk_sk_wv]
kill @e[type=minecraft:block_display,tag=rlk_kd_seat]
function rlk:player/sk/fx/uninstall
scoreboard objectives remove sk
scoreboard objectives remove skL
scoreboard objectives remove kdT
# 설정에서 고른 것(난이도)
scoreboard objectives remove opt
data remove storage rlk:hud v
data remove storage rlk:bu def
data remove storage rlk:bu line
data remove storage rlk:bu a
data remove storage rlk:skill b2
data remove storage rlk:skill p
data remove storage rlk:skill q
# 홍련의 대사 표시(tools/build_dialogue.py)
data remove storage rlk:talk def
data remove storage rlk:talk d
data remove storage rlk:talk l
data remove storage rlk:talk who
data remove storage rlk:talk em
data remove storage rlk:talk adv
data remove storage rlk:talk neg
data remove storage rlk:talk nm
# 이야기의 장면: 점수 · 저장소(장면은 위에서 이미 멈췄다)
scoreboard objectives remove st
data remove storage rlk:story sc
data remove storage rlk:story fx
# 컷신의 건너뛰기 표시(tools/build_skip.py)
bossbar remove rlk:skip
data remove storage rlk:skip hex
data remove storage rlk:skip n
data remove storage rlk:skip c
kill @e[tag=rlk_plkb]
kill @e[tag=rlk_plkb_source]
scoreboard objectives remove pkbT
kill @e[tag=rlk_melee_origin]
kill @e[tag=dmgText]
kill @e[type=minecraft:interaction,tag=atkBlock]
kill @e[type=minecraft:interaction,tag=atkStrike]
kill @e[tag=rlk_mshield]
kill @e[tag=rlk_hb_bg]
kill @e[tag=rlk_hb_fg]
kill @e[tag=rlk_hb_num]
function rlk:player/death/uninstall
execute as @a[tag=player] run function rlk:view/post/clear
execute as @a[tag=player] run function rlk:view/post/grade_off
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
clear @a *[minecraft:custom_data~{rlk_off:1b}]
# 속성 원복
execute as @a run attribute @s minecraft:max_health base set 20
execute as @a run attribute @s minecraft:movement_speed base set 0.1
execute as @a run attribute @s minecraft:attack_speed base set 4
execute as @a run attribute @s minecraft:attack_damage base set 1
scoreboard objectives remove atk
scoreboard objectives remove atkCD
scoreboard objectives remove atkStep
scoreboard objectives remove atkHit
scoreboard objectives remove atkBuf
scoreboard objectives remove atkBF
scoreboard objectives remove atkBS
scoreboard objectives remove dgBuf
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
scoreboard objectives remove cbE
scoreboard objectives remove cbS
scoreboard objectives remove cbX
scoreboard objectives remove cbY
scoreboard objectives remove cbZ
kill @e[tag=rlk_cb_fx]
kill @e[tag=rlk_dgo]
# 박자의 나머지 점수판
scoreboard objectives remove btTp
scoreboard objectives remove dead
scoreboard objectives remove def
scoreboard objectives remove devMode
scoreboard objectives remove dthP
scoreboard objectives remove dthT
scoreboard objectives remove frzT
scoreboard objectives remove fxT
scoreboard objectives remove hpKey
scoreboard objectives remove hpMaxPrev
scoreboard objectives remove hudHold
scoreboard objectives remove init
scoreboard objectives remove intOwner
scoreboard objectives remove life
scoreboard objectives remove maxHealth
scoreboard objectives remove mhp0
scoreboard objectives remove mhpC
scoreboard objectives remove mhpM
scoreboard objectives remove moveSpeed
scoreboard objectives remove msid
scoreboard objectives remove pid
scoreboard objectives remove rcT
scoreboard objectives remove dgKey
scoreboard objectives remove rcU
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
# 라이덴의 모델(생성: tools/raiden/build_raiden.mjs)
function rlk:raiden/hide
# 아바타 리그(생성: tools/build_player_rig.mjs): 디스플레이 · 예약 · 점수(예전 판의 것까지)
function rlk:char/motion/uninstall
data modify storage rlk:config installed set value 0b
scoreboard objectives remove snd
scoreboard objectives remove bu
scoreboard objectives remove buTrail
scoreboard objectives remove buLast
scoreboard objectives remove buT
