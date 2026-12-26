# 그녀의 한 틱 (@s = 표식, at @s; flow/cp/tick): 세 틱에 한 번 생각하고(flow/cp/think), 동작의 시계를 한 틱 보내고, 그 상태의 일을 한다. 그림은 도는 클립의 함수(boss/scarlet/rig/c/<클립>/run)를
# 바로 부른다: boss/scarlet/rig/run 이 클립을 찾는 열두 줄을 아낀다
scoreboard players add #cpB fl 1
execute if score #cpB fl matches 3.. run function rlk:flow/cp/think
scoreboard players add @s hrRigT 1
execute if score #cpSt fl matches 1 at @s run return run function rlk:flow/cp/walk
# 달려서 따라가거나 지나가기를 기다리는데 플레이어가 막 섰다
execute if score #cpW fl matches 1 unless score #vWk view matches 1 at @s run function rlk:flow/cp/up
execute if score #cpSt fl matches 2 at @s run return run function rlk:flow/cp/run
execute if score #cpSt fl matches 4 at @s run return run function rlk:flow/cp/past
execute if score #cpSt fl matches 5 at @s run return run function rlk:flow/cp/wheel
# 서 있는데 플레이어가 막 걷기 시작했다
execute if score #cpW fl matches 0 if score #vWk view matches 1 unless score #flZs fl matches 1 at @s run function rlk:flow/cp/up
execute if score #cpSt fl matches 3 at @s run return run function rlk:flow/cp/turn
execute if score #cpSt fl matches 0 at @s run function rlk:flow/cp/rest
