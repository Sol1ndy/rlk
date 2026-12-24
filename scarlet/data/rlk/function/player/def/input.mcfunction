# 입력 앞 단계 (@s = 플레이어, at @s; rlk:tick 맨 앞, #now cb = 이번 틱 gametime). 이번 틱의 모든 피격보다 먼저 받는다: F · 닷지 키와
# interaction 에 남은 우클릭은 누른 틱 = 0. F5 의 아이템 사용 우클릭(rcU)만 한 틱 늦다(using_item 은 플레이어 자신의 틱, 곧 그 틱의
# 함수들 뒤에 기록됨: 누른 다음 틱이 0 — 창의 길이는 그대로 3틱).
# F: 무기가 왼손에 넘어옴 = 패링(player/f_key). 웅크리고 있어도 같다: 이 팩에는 Shift+F 로 여는 창이 없다(12-22e 까지는 웅크리기를 한 번이라도
# 누르면 그 뒤로 패링이 받아지지 않았다: 웅크린 시간 통계 sneakT 를 비우던 줄이 팩을 나눌 때 빠졌다). 아이템 회수는 player/hotbar/tick
execute if items entity @s weapon.offhand *[minecraft:custom_data~{rlk_ui:{}}] run function rlk:player/f_key
# 닷지 키가 한 서버 틱에 먼저 와서 빈손이었으면 왼손의 채움 아이템(player/hotbar/fill)만 핫바로 넘어온다: 이것도 F 다. 넘어온 채움 아이템은 바로 지운다(뒤의 줄들은 빈손을 본다)
execute if items entity @s hotbar.* *[minecraft:custom_data~{rlk_off:1b}] unless items entity @s weapon.offhand *[minecraft:custom_data~{rlk_ui:{}}] run function rlk:player/f_key
execute if items entity @s hotbar.* *[minecraft:custom_data~{rlk_off:1b}] run clear @s *[minecraft:custom_data~{rlk_off:1b}]
# 닷지 키 · F · 닷지 키가 한 서버 틱에 왔으면(닷지 키를 누르고 있을 때의 되풀이) 그 채움 아이템까지 떨어져 바닥에 있다: 이것도 F 다. 바닥의 것은 key_ev 가 지운다
execute if score @s dgKey matches 1.. unless items entity @s weapon.offhand *[minecraft:custom_data~{rlk_ui:{}}] if entity @e[type=minecraft:item,nbt={Item:{components:{"minecraft:custom_data":{rlk_off:1b}}}}] run function rlk:player/f_key
# 닷지 키 = 바닐라 「선택한 아이템 떨어뜨리기」 키(키 설정에서 왼쪽 Shift 로 옮겨 쓴다: README 11.8). 누를 때마다 손의 아이템이 하나 떨어지고 통계 minecraft.drop(dgKey)이 오른다:
# 누른 다음의 첫 틱에 안다. 누르고 있어 되풀이된 것은 key_ev 가 거르고, 되풀이인지 바로 가릴 수 없는 것은 두 틱 기다려 본다(#dkW cb)
execute if score @s dgKey matches 1.. run function rlk:player/def/key_ev
execute if score #dkW cb matches 1.. run function rlk:player/def/key_wait
# 버스트 키 = 바닐라 「달리기」 키(사용자 12-24: 「버스트 키를 Left Alt로 바꾸고 싶음」; 키 설정에서 왼쪽 Alt 로 옮겨 쓴다). 입력 술어 rlk:in_sprint 는 키가 눌려 있는지다:
# 받침에 탄 채로도 읽힌다. 누른 첫 틱(#shT 4 = 지난 틱에도 눌려 있었음)에는 바로 앞에 누른 숫자를 버스트 스킬로 낸다. 이 키만 누르면 아무 일도 없다
execute if predicate rlk:in_sprint unless score #shT sk matches 4 run function rlk:player/sk/in/pre
# 재사용 대기가 끝나기 직전에 누른 닷지(선입력)
execute if score @s dgBuf matches 1.. run function rlk:player/def/dodge_buf
# 우클릭: 눈앞 입력 실드(atkBlock · atkStrike) · 몹 / 아바타 실드(rlk_mshield)에 남은 우클릭을 지금 소비(combat/rclick_do → 무기면
# 베타 스킬의 입력; player/def/rc_int). 좌클릭은 그대로 틱 끝(combat/atkblock_manage · mshield_tick)
execute as @e[type=minecraft:interaction] if data entity @s interaction run function rlk:player/def/rc_int
# F5: 우클릭을 누르고 있음(아이템 사용 rlk:rc_use → rcU; 처음 틱과 4틱마다, player/def/rc). 지도 화면은 view/map_tick 이 받는다.
# 누른 틱 수 rcT 는 손을 뗀 틱(rcU 없음)에 0 으로: player/def/rc 가 rcU 를 지우므로 그보다 먼저 본다(뒤에 보면 매 틱 0 이 되어
# 누르고 있는 동안 매 틱 우클릭이 된다)
execute if score @s rcT matches 1.. unless score @s rcU matches 1.. run scoreboard players set @s rcT 0
execute if score @s rcU matches 1.. run function rlk:player/def/rc
# 베타 스킬: 이 틱의 우클릭(#rcI sk)과 고른 핫바 칸으로(사용자 12-23: 「스킬 발동은 우클릭 + 숫자키(1234)」)
function rlk:player/sk/input
