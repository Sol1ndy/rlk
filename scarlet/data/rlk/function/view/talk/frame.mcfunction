# 진하기 #tkF 의 색으로
scoreboard players set #tkS sk 1
execute if score #tkP sk matches 0 if score #tkF sk matches 1 run return run function rlk:view/talk/f/0_1
execute if score #tkP sk matches 0 if score #tkF sk matches 2 run return run function rlk:view/talk/f/0_2
execute if score #tkP sk matches 0 if score #tkF sk matches 3 run return run function rlk:view/talk/f/0_3
execute if score #tkP sk matches 0 if score #tkF sk matches 4 run return run function rlk:view/talk/f/0_4
execute if score #tkP sk matches 1 if score #tkF sk matches 1 run return run function rlk:view/talk/f/1_1
execute if score #tkP sk matches 1 if score #tkF sk matches 2 run return run function rlk:view/talk/f/1_2
execute if score #tkP sk matches 1 if score #tkF sk matches 3 run return run function rlk:view/talk/f/1_3
execute if score #tkP sk matches 1 if score #tkF sk matches 4 run return run function rlk:view/talk/f/1_4
