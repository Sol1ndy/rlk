# 선다 · 걷는다 · 달린다 (@s = 표식, at @s; flow/cp/think · up). 비켜 가거나 도는 중이면 그것부터 끝낸다
execute if score #cpSt fl matches 4..5 if score #cpK fl matches ..11 run return 0
execute if score #cpD fl matches 2.. run return run function rlk:flow/cp/trail
# 곁이 막혔거나 같은 데서 자꾸 막힌다: 선 채로 플레이어를 먼저 보낸다(뒤로 처지면 트인 쪽으로 따라온다)
execute if score #cpO fl matches 0 run return run function rlk:flow/cp/set/halt
execute if score #cpK fl matches 12.. run return run function rlk:flow/cp/set/halt
execute if score #cpW fl matches 1 run return run function rlk:flow/cp/along
# 플레이어가 서 있다: 비켜야 하거나(#cpA 1 · 3) 3.6칸 넘게 떨어졌을 때만 나선다. 나선 길은 자리까지 가고, 한 칸 안이면 거기 선다
execute if score #cpE fl matches 0 run return run function rlk:flow/cp/set/halt
execute if score #cpE fl matches 1 if score #cpA fl matches 0 run return run function rlk:flow/cp/set/halt
execute unless score #cpSt fl matches 1..2 if score #cpA fl matches 0 if score #cpD fl matches 0 if score #cpH fl matches 0 run return 0
execute unless score #cpSt fl matches 1..2 if score #cpA fl matches 2 run return 0
scoreboard players set #cpQ fl 0
execute if score #cpE fl matches 3 if score #cpD fl matches 1 run return run function rlk:flow/cp/set/run
function rlk:flow/cp/set/walk
