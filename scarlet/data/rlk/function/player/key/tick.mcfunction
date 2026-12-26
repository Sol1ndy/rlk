# 키의 층 (@s = 플레이어, at @s; rlk:tick 이 player/def/input 바로 앞에서, 어떤 상태에서든 매 틱: 컷신 · 사망 공간에서도). F 와 SPACE 는 모두 여기의 점수로 읽는다
# 서버가 「누르고 있음」을 아는 것은 이동 입력 일곱뿐이다(앞 · 뒤 · 왼 · 오른 · 점프 · 웅크리기 · 달리기). 그래서 키 설정을 「점프」 = F, 「웅크리기」 = SPACE 로 둔다(README 11.8):
# F 를 누르면 「다른 손과 아이템 맞바꾸기」(손의 것이 바뀐다)와 점프 입력이 같이 온다(맞바꾸기가 같은 틱이거나 한 틱 먼저). 점프 입력은 뗄 때까지, 다른 키를 눌러도 이어진다
# 나가는 값(view): #kF F 를 누르고 있음 · #kFn F 를 새로 누른 틱 · #kH F 를 누르고 있는 것이 확실함(막기: player/def/hold) · #kS SPACE 를 누르고 있음 · #kSn SPACE 를 누른 틱 ·
#   #kJ · #kN 이 틱의 점프 · 웅크리기 입력 그대로(바닐라가 하는 일에 맞서는 곳만 읽는다)
# #kyL opt 키 설정: 1 위의 것 · 0 예전 것(점프 = SPACE, F 는 맞바꾸기만) · 없음 아직 모름. 누르는 것을 보고 스스로 안다(jump · none)
execute store success score #kJ view if predicate rlk:in_jump
execute store success score #kN view if predicate rlk:in_sneak
# 맞바꾸기 = 무기가 왼손에 와 있다
execute store success score #kW view if items entity @s weapon.offhand *[minecraft:custom_data~{rlk_ui:{}}]
execute if score @s dgKey matches 1.. run function rlk:player/key/off
# 아무것도 바뀌지 않았고 세는 것도 없으면(#kOn 0) 앞 틱의 값 그대로다. 키 설정을 모르는 동안에는 컷신이 끝난 것도 보아야 한다(space)
execute if score #kOn view matches 0 if score #kyL opt matches 0..1 if score #kJ view = #kJp view if score #kN view = #kNp view if score #kW view matches 0 run return 0
# 맞바꾸기로 핫바에 넘어온 왼손의 채움 아이템(player/hotbar/fill)은 바로 지운다: 뒤의 줄들은 빈손을 보고, 인벤토리에 쌓이지 않는다(player/hotbar/own 은 핫바의 다른 아이템을 인벤토리로 옮긴다)
execute if items entity @s hotbar.* *[minecraft:custom_data~{rlk_off:1b}] run clear @s *[minecraft:custom_data~{rlk_off:1b}]
# F 를 누르고 있는 동안의 맞바꾸기(운영체제의 되풀이)도 아무 일이 아니다
execute if score #kOn view matches 0 if score #kJ view = #kJp view if score #kN view = #kNp view if score #kF view matches 1 if score #kyL opt matches 1 run return 0
function rlk:player/key/run
