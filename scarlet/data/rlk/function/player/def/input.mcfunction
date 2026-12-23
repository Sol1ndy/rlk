# 입력 앞 단계 (@s = 플레이어, at @s; rlk:tick 맨 앞, #now cb = 이번 틱 gametime). 이번 틱의 모든 피격보다 먼저 받는다: F · 닷지 키와
# interaction 에 남은 우클릭은 누른 틱 = 0. F5 의 아이템 사용 우클릭(rcU)만 한 틱 늦다(using_item 은 플레이어 자신의 틱, 곧 그 틱의
# 함수들 뒤에 기록됨: 누른 다음 틱이 0 — 창의 길이는 그대로 3틱).
# F: 무기가 왼손에 넘어옴 = 패링(player/f_key). 웅크리고 있어도 같다: 이 팩에는 Shift+F 로 여는 창이 없다(12-22e 까지는 웅크리기를 한 번이라도
# 누르면 그 뒤로 패링이 받아지지 않았다: 웅크린 시간 통계 sneakT 를 비우던 줄이 팩을 나눌 때 빠졌다). 아이템 회수는 player/hotbar/tick
execute if items entity @s weapon.offhand *[minecraft:custom_data~{rlk_ui:{}}] run function rlk:player/f_key
# 닷지 키 = 바닐라 「달리기」 키(사용자 12-21: 「shift 닷지는 달리기로 지정해서 해결해. 달리기 작동 안하게 할꺼야」; 키 설정에서 왼쪽 Shift 로 옮겨
# 쓴다: README 11.8). 입력 술어 rlk:in_sprint 는 키가 눌려 있는지라, 눌린 첫 틱(0 → 1)에만 닷지. 받침에 탄 채로도 읽힌다.
# 숫자를 바로 앞에 누른 것은 버스트 스킬(Shift + 숫자)이다: 닷지하지 않는다(player/sk/in/pre 가 1 을 돌려준다)
execute unless predicate rlk:in_sprint run scoreboard players set @s spkP 0
execute if predicate rlk:in_sprint unless score @s spkP matches 1 unless function rlk:player/sk/in/pre run function rlk:player/def/key_dodge
# 재사용 대기가 끝나기 직전에 누른 닷지(선입력)
execute if score @s dgBuf matches 1.. run function rlk:player/def/dodge_buf
# 우클릭: 눈앞 입력 실드(atkBlock · atkStrike) · 몹 / 아바타 실드(rlk_mshield) · 챕터 보스의 타격 대역(rlk_mb_px)에 남은 우클릭을 지금 소비(combat/rclick_do → 무기면
# 베타 스킬의 입력; player/def/rc_int). 좌클릭은 그대로 틱 끝(combat/atkblock_manage · mshield_tick)
execute as @e[type=minecraft:interaction] if data entity @s interaction run function rlk:player/def/rc_int
# F5: 우클릭을 누르고 있음(아이템 사용 rlk:rc_use → rcU; 처음 틱과 4틱마다, player/def/rc). 지도 화면은 view/map_tick 이 받는다.
# 누른 틱 수 rcT 는 손을 뗀 틱(rcU 없음)에 0 으로: player/def/rc 가 rcU 를 지우므로 그보다 먼저 본다(뒤에 보면 매 틱 0 이 되어
# 누르고 있는 동안 매 틱 우클릭이 된다)
execute if score @s rcT matches 1.. unless score @s rcU matches 1.. run scoreboard players set @s rcT 0
execute if score @s rcU matches 1.. run function rlk:player/def/rc
# 베타 스킬: 이 틱의 우클릭(#rcI sk)과 고른 핫바 칸으로(사용자 12-23: 「스킬 발동은 우클릭 + 숫자키(1234)」)
function rlk:player/sk/input
