# 플레이어가 순간이동한 직후에 부른다 (@s = 플레이어): 아바타와 조준점 표식(rlk_aim)도 그 자리로 — 표식을 두고 가면 옛 자리의 청크와 함께 내려간다
# (view/tick 이 없어진 표식을 새로 만들지만, 옛것이 월드에 남지 않게)
execute unless entity @e[tag=rlk_av,limit=1] run return 0
# 멀리 옮겼는가(64칸 넘게): 그러면 아바타에 탄 것들도 새 자리에서 새로 만든다(view/far)
scoreboard players set #vFar view 0
execute at @s unless entity @e[tag=rlk_av,distance=..64] run scoreboard players set #vFar view 1
execute at @s run tp @e[tag=rlk_av,limit=1] ~ ~ ~ ~ 0
execute at @s run tp @e[tag=rlk_aim] ~ ~ ~
data modify entity @e[tag=rlk_av,limit=1] Motion set value [0.0d,0.0d,0.0d]
# 보이는 몸도 새 자리에서 바로 그쪽을 본다(돌던 중이었어도)
function rlk:char/motion/turn/off
# 새 자리의 첫 걸음은 옛 자리에서 걷던 속도에서 이어지지 않는다(view/steer)
scoreboard players set #vWk view 0
execute if score #vFar view matches 1 run function rlk:view/far
