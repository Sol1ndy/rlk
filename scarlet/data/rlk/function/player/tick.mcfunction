# round W (통합): 연출 잠금이 플레이어를 잡은 동안(mboss/cam/hold, 태그 rlk_mb_camh) 날아가던 닷지는 끝난다 — 숨은 아바타가 더 움직이지
# 않고, 웅크림도 선다(player/dodge/cut)
execute if entity @s[tag=rlk_mb_camh] run function rlk:player/dodge/cut
# 플레이어별 매 틱 처리 (@s = 플레이어). scarlet/ 팩: 레벨 · 인벤 정렬 · 장비 스캔 · 원소 · 아이템 틱이 없다(고정 스탯: player/stats)

# 아직 초기화되지 않았으면 초기화
execute unless score @s init matches 1 run function rlk:player/init

# 낮 골짜기와 사망 공간의 야간투시: 입자 없이 무한 유지. 사망/효과 해제 뒤에도 자동 복구.
# round Z (레인 ZE): 매 틱 플레이어 NBT 전체를 읽어 확인하던 것을 조건 없는 effect give 로 — 같은 무한 효과가 이미 있으면 게임이 아무것도
# 바꾸지 않고(MobEffectInstance.update 가 false: 패킷 없음) 없으면 예전과 같은 틱에 다시 준다
# 경기장과 그 앞길(z 283 의 남쪽 낮 골짜기를 지난 뒤)에서는 끈다: 달밤과 붉은 밤의 빛(타임라인 rlk:arena_sky)이 그대로 보여야 한다. 그 경계는 해가 높은
# 때라 켜고 꺼도 화면의 밝기가 튀지 않는다
# 일심정토(경기장 rd_plane)에서도 끈다: 제 하늘의 빛이 있다
execute unless entity @s[x=700,y=-64,z=-200,dx=360,dy=448,dz=483] unless entity @s[x=192,y=190,z=352,dx=175,dy=60,dz=175] run effect give @s minecraft:night_vision infinite 0 true
execute if entity @s[x=192,y=190,z=352,dx=175,dy=60,dz=175] run effect clear @s minecraft:night_vision
execute if entity @s[x=700,y=-64,z=-200,dx=360,dy=448,dz=483] run effect clear @s minecraft:night_vision

# 경기장에서는 컷신과 같은 색으로 싸운다
function rlk:view/post/grade

function rlk:player/apply_attributes
function rlk:player/health_tick
function rlk:player/hunger
# 핫바 잠금
execute at @s run function rlk:player/hotbar/tick

# 공격 쿨다운 / 콤보 유지시간
execute if score @s atkCD matches 1.. run scoreboard players remove @s atkCD 1
# 콤보: 다음 타를 받기 시작한 뒤 #cboT 틱 안에 치면 이어지고, 넘기면 1타부터
scoreboard players add @s cboIdle 1
execute if score @s atkCD matches 1.. run scoreboard players set @s cboIdle 0
execute if score @s cboIdle > #cboT tmp run scoreboard players set @s comboStep 0

# 닷지: 재사용 대기(박자가 세계를 멈춘 틱 #btHold cb 에는 흐르지 않는다: 적의 시계와 같이 감) / 이동. 무적(dashInvT)은 닷지가 아닌 것(추락 뒤)만 쓴다
execute if score @s dashCool matches 1.. unless score #btHold cb matches 1 run scoreboard players remove @s dashCool 1
execute if score @s dashInvT matches 1.. run scoreboard players remove @s dashInvT 1
execute if score #dgDr cb matches 1.. unless score @s dashMoveT matches 1.. at @e[tag=rlk_body,limit=1] rotated ~ 0 run function rlk:player/dodge/drift
execute if score @s dashMoveT matches 1.. at @e[tag=rlk_body,limit=1] rotated ~ 0 run function rlk:player/dash_move_tick
# 살짝 전진(찌르기 등). 닷지가 시작되면 멈춘다
execute if score @s dashMoveT matches 1.. run scoreboard players set @s stepT 0
execute if score @s stepT matches 1.. at @e[tag=rlk_body,limit=1] rotated ~ 0 run function rlk:player/step_move_tick

# 캐릭터
function rlk:char/tick
# 액션바 HUD (HP)
function rlk:player/hud/tick

# 아바타 리그: 이동 · 행동이 정해진 뒤에 이번 틱의 자세를
execute if score #id sk matches 6 run function rlk:player/sk/b2/air
function rlk:char/motion/tick
# 평타의 걸음: 이 틱의 자세와 같은 틱에 몸을 옮긴다
execute if score @s pmClip matches 1..4 run function rlk:combat/lunge_tick
# 스킬 · 넉다운의 시계(클립의 틱과 같이 간다)
function rlk:player/sk/tick
execute if score #od sk matches 1.. run function rlk:player/sk/od/tick
execute if score #kd sk matches 1.. run function rlk:player/kd/tick
# 평타의 판정: 칼이 앞에 닿는 자세를 쓴 바로 그 틱(combat/request 가 적은 atkHit)
execute if score @s atkHit matches 1.. run function rlk:combat/hit_tick
# 오버 드라이브: 평타의 시계가 100틱에 35틱 더 간다
execute if score #od sk matches 1.. if score @s cboIdle matches ..1 run function rlk:player/sk/od/extra
