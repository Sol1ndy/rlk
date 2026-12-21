# round W (통합): 연출 잠금이 플레이어를 잡은 동안(mboss/cam/hold, 태그 rlk_mb_camh) 날아가던 닷지는 끝난다 — 숨은 아바타가 더 움직이지
# 않고, 웅크림도 선다(player/dodge/cut)
execute if entity @s[tag=rlk_mb_camh] run function rlk:player/dodge/cut
# 플레이어별 매 틱 처리 (@s = 플레이어). scarlet/ 팩: 레벨 · 인벤 정렬 · 장비 스캔 · 원소 · 아이템 틱이 없다(고정 스탯: player/stats)

# 아직 초기화되지 않았으면 초기화
execute unless score @s init matches 1 run function rlk:player/init

# 상시 야간투시: 입자 없이 무한 유지. 사망/효과 해제 뒤에도 자동 복구.
# round Z (레인 ZE): 매 틱 플레이어 NBT 전체를 읽어 확인하던 것을 조건 없는 effect give 로 — 같은 무한 효과가 이미 있으면 게임이 아무것도
# 바꾸지 않고(MobEffectInstance.update 가 false: 패킷 없음) 없으면 예전과 같은 틱에 다시 준다
effect give @s minecraft:night_vision infinite 0 true

function rlk:player/apply_attributes
function rlk:player/health_tick
function rlk:player/hunger
# 핫바 잠금
execute at @s run function rlk:player/hotbar/tick

# 공격 쿨다운 / 콤보 유지시간
execute if score @s uiCd matches 1.. run scoreboard players remove @s uiCd 1
# #pmChainOpen 1 = atkCD was already 0 before this tick's decrement, so a click this tick was accepted (it arrives
# before the tick functions). player/swing/tick reads it.
execute store result score #pmChainOpen tmp unless score @s atkCD matches 1..
execute if score @s atkCD matches 1.. run scoreboard players remove @s atkCD 1
scoreboard players add @s cboIdle 1
execute if score @s pmActive matches 1 if score @s atkCD matches 1.. run scoreboard players set @s cboIdle 0
execute if score @s cboIdle matches 20.. run scoreboard players set @s comboStep 0

# 닷지: 재사용 대기(박자가 세계를 멈춘 틱 #btHold cb 에는 흐르지 않는다: 적의 시계와 같이 감) / 이동. 무적(dashInvT)은 닷지가 아닌 것(추락 뒤)만 쓴다
execute if score @s dashCool matches 1.. unless score #btHold cb matches 1 run scoreboard players remove @s dashCool 1
execute if score @s dashInvT matches 1.. run scoreboard players remove @s dashInvT 1
execute if score @s dashMoveT matches 1.. at @e[tag=rlk_body,limit=1] rotated ~ 0 run function rlk:player/dash_move_tick
# 살짝 전진(찌르기 등). 닷지가 시작되면 멈춘다
execute if score @s dashMoveT matches 1.. run scoreboard players set @s stepT 0
execute if score @s stepT matches 1.. at @e[tag=rlk_body,limit=1] rotated ~ 0 run function rlk:player/step_move_tick

# 캐릭터
execute if score @s pmActive matches 1 if score @s dead matches 1 run function rlk:char/motion/stop
function rlk:char/tick
# 액션바 HUD (HP)
function rlk:player/hud/tick

# Apply pose and its hit/audio events after movement and character state.
function rlk:char/motion/tick
