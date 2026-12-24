# 고른 칸이 바뀐 틱 (@s = 플레이어; player/sk/input): 어느 키가 바꿨는가 → 누른 숫자 #new(없으면 0), 우클릭이 옮겼으면 #prs 1
#   우클릭에는 핫바 칸 하나를 함께 지정한다(README 11.8). 그래야 같은 숫자를 다시 누른 것도 칸이 바뀐 것으로 보인다. 두 가지를 다 받는다:
#     (가) 우클릭 = 「단축 바 슬롯 9」, 숫자는 그대로
#     (나) 우클릭 = 「단축 바 슬롯 1」, 숫자 1 = 「단축 바 슬롯 9」 · 왼쪽 Alt = 「단축 바 슬롯 2」, 숫자 2 = 「단축 바 슬롯 8」
#   서버는 키 설정을 읽지 못하므로 어느 쪽인지 눌린 모양으로 셈한다: #lay -3 ~ 5, -2 이하 = (가), 2 이상 = (나), 그 사이 = 모름
execute store result score #gtm sk run time query gametime
execute if score #sT sk matches ..4 run scoreboard players set #sS sk 1
scoreboard players set #lcN sk 0
execute if score @s lcSeen = #gtm sk run scoreboard players set #lcN sk 1
# 1번 칸으로: 우클릭을 새로 누른 틱이면 (나)의 우클릭, 신호가 없고 두 틱 안에 오지도 않으면(#d1; in/learn_d) 숫자 1 이라 (나)가 아니다
execute if score #ix sk matches 1 if score #prs sk matches 1 run scoreboard players add #lay sk 1
execute if score #ix sk matches 1 if score #sig sk matches 0 if score #lay sk matches 1.. run scoreboard players set #d1 sk 3
# 우클릭을 새로 누른 틱에 1번 칸이었고(#c1 1; player/sk/input) 다시 누르지 않은 채 곧 9 · 8번 칸으로: 모르던 것이면 (나)의 우클릭 → 숫자다(누르고 있는 우클릭의 신호가 그 틱에 겹쳐도)
execute if score #c1 sk matches 1 if score #ix sk matches 8..9 if score #prs sk matches 0 if score #lcN sk matches 0 if score #shT sk matches 0 if score #pT sk <= #inAf sk if score #lay sk matches -1..1 run scoreboard players set #lay sk 2
scoreboard players set #c1 sk 0
# 9번 칸으로: 아직 모르는데 좌클릭과 함께면 왼쪽 버튼에 지정한 것(둘 다 아니다; 아는 것은 지우지 않는다: 베면서 누른 우클릭 · 숫자 1 이 그 틱에 겹친다), 우클릭을 누르고 있고 신호가 없는 틱이면 (나)의 숫자 1
execute if score #ix sk matches 9 if score #lcN sk matches 1 if score #lay sk matches -1..1 run scoreboard players set #lay sk 0
execute if score #ix sk matches 9 if score #sig sk matches 0 if score #rcG sk matches 2.. if score #lcN sk matches 0 run scoreboard players add #lay sk 2
# 우클릭을 새로 누르며 9번 칸으로 온 것(#c9 1)만으로는 모른다: (가)의 우클릭이거나, (나)에서 우클릭과 숫자 1 을 같은 순간에 누른 것이다. 우클릭을 다시 누르지 않고 곧
# 1 ~ 4번 칸으로 옮겨 가면 (가)의 우클릭 → 숫자다: 모르던 것이면 바로 (가)로, (나)로 알던 것이면 모름으로
execute if score #c9 sk matches 1 if score #ix sk matches 1..4 if score #prs sk matches 0 if score #shT sk matches 0 if score #pT sk <= #inAf sk run function rlk:player/sk/in/learn_a
scoreboard players set #c9 sk 0
execute if score #ix sk matches 9 if score #prs sk matches 1 if score #lcN sk matches 0 run scoreboard players set #c9 sk 1
# 8번 칸으로: 우클릭을 누르고 있고 버스트 키는 아니면 (나)의 숫자 2
execute if score #ix sk matches 8 if score #rcG sk matches 2.. if score #shT sk matches 0 run scoreboard players add #lay sk 2
# 아직 모르는데 우클릭 · 좌클릭 · 버스트 키 없이 9 · 8번 칸으로 왔다(#tmB = 그 시각): 곧 우클릭이 1번 칸으로 옮기면 숫자를 먼저 누른 (나)다
execute if score #ix sk matches 1 if score #prs sk matches 1 if score #ixP sk matches 8..9 if score #lay sk matches ..1 run function rlk:player/sk/in/learn_b
execute if score #ix sk matches 8..9 if score #sig sk matches 0 if score #lcN sk matches 0 if score #shT sk matches 0 run scoreboard players operation #tmB sk = #gtm sk
execute if score #lay sk matches 6.. run scoreboard players set #lay sk 5
execute if score #lay sk matches ..-4 run scoreboard players set #lay sk -3

# 버스트 키를 누르고 있고 우클릭은 그 뒤에 누르지 않았다: 버스트 스킬의 숫자
execute if score #md sk matches 2 if score #shT sk matches 1.. if score #prs sk matches 0 run return run function rlk:player/sk/in/num_s
execute if score #lay sk matches 2.. run return run function rlk:player/sk/in/num_b
# (가): 우클릭이 9번 칸으로 옮겼다. 앞 신호 바로 뒤여도 새로 누른 것이다
execute if score #ix sk matches 9 if score #sig sk matches 1 run return run scoreboard players set #prs sk 1
# 새로 누른 우클릭과 한 틱에 1번 칸으로 온 것: (가)인 것이 분명했으면 우클릭과 숫자 1 이 한 서버 틱에 겹쳐 온 것, 아니면 (나)의 우클릭일 수 있어 숫자로 보지 않는다
execute if score #ix sk matches 1 if score #prs sk matches 1 unless score #lay sk matches ..-1 run return 0
# 아직 모르는데 버스트 키와 함께 2번 칸으로 온 것: (나)의 버스트 키일 수 있어 숫자로 보지 않는다
execute if score #ix sk matches 2 if score #shT sk matches 1.. if score #lay sk matches -1.. unless score #layS sk matches ..-1 run return 0
execute if score #ix sk matches 1..4 run scoreboard players operation #new sk = #ix sk
