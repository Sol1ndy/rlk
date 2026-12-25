# CS0 intro (hr_design §3.1): 16 shots, lines 1-11; seated with the cup and the bottle, the walk, the leap; intro_end: line 11, the draw, the stance.
# 없어진 카메라가 새로 만들어진 틱 (@s = 보스의 몸; mboss/cam/anew): 지난 두 틱의 카메라 줄을 다시 돌린다. 컷의 카메라는 컷보다 두 틱 먼저 놓이므로, 놓인 뒤에
# 없어졌어도 다음 컷이 제자리에서 열린다. 이번 틱의 줄은 이어서 lock 이 돌린다.
scoreboard players set #mbCamN mb 0
scoreboard players remove #sq hr 2
function rlk:boss/scarlet/seq/intro/cam
scoreboard players add #sq hr 1
function rlk:boss/scarlet/seq/intro/cam
scoreboard players add #sq hr 1
# (장면의 길을 따라 놓이는 카메라는 놓인 뒤부터 다시 미끄러진다)
execute if score #mbCamId mb matches 1 run data merge entity @e[type=minecraft:item_display,tag=rlk_mb_cam1,limit=1] {teleport_duration:3}
execute if score #mbCamId mb matches 2 run data merge entity @e[type=minecraft:item_display,tag=rlk_mb_cam2,limit=1] {teleport_duration:3}
