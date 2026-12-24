# (나)의 칸 → 숫자 (player/sk/in/moved · input): 9번 = 숫자 1, 8번 = 숫자 2, 3 · 4번 그대로. 우클릭(1번)과 왼쪽 Alt(2번)의 칸이 가장 낮아, 숫자와 같은 순간에 눌러도 숫자가
# 남는다(마인크래프트는 한 클라이언트 틱에 누른 칸 가운데 번호가 가장 큰 것만 고른다)
execute if score #ix sk matches 1 if score #sig sk matches 1 run return run scoreboard players set #prs sk 1
execute if score #ix sk matches 1 run return 0
execute if score #ix sk matches 9 run return run scoreboard players set #new sk 1
execute if score #ix sk matches 8 run return run scoreboard players set #new sk 2
# 2번 칸은 버스트 키가 옮긴 것. 버스트 키를 칸에 지정하지 않았으면(#layS -1 이하) 숫자 2 그대로다. 지정한 것을 알면(2 이상) 버스트 키가 눌린 신호 없이 왔어도 숫자가 아니다:
# 한 클라이언트 틱보다 짧게 스친 버스트 키는 칸만 옮긴다. 지정한 것이 분명하면(3) 그것도 누른 것이다(in/tap)
execute if score #ix sk matches 2 if score #layS sk matches 3.. if score #shT sk matches 0 if score #sig sk matches 0 run return run function rlk:player/sk/in/tap
execute if score #ix sk matches 2 if score #layS sk matches 1.. run return 0
execute if score #ix sk matches 2 if score #shT sk matches 1.. unless score #layS sk matches ..-1 run return 0
execute if score #ix sk matches 2..4 run scoreboard players operation #new sk = #ix sk
