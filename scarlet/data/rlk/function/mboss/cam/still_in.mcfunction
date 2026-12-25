# FN-cam: mboss/cam/still 의 안쪽 (@s = 잡혀 있는 플레이어). 아바타의 리그는 배우의 마지막 자세 = 서기 동작의 첫 자세로 선다(char/motion/stand).
execute as @e[type=minecraft:mannequin,tag=rlk_av,limit=1] run tp @s ~ ~ ~ ~ 0
data modify entity @e[type=minecraft:mannequin,tag=rlk_av,limit=1] Motion set value [0.0d,0.0d,0.0d]
# 줄여 둔 아바타의 크기도 여기서 되돌린다. 리그는 제 크기의 아바타에 다시 타는데(char/motion/ride/late), 클라이언트는 타는 틱에는 아직 줄어 있던 키로 자리를 잡고 다음 틱에야
# 제 높이로 올린다: 리그가 보이기(mboss/cam/ready) 전에 끝나 있어야 땅에 박힌 몸이 한순간이라도 보이지 않는다.
execute as @e[type=minecraft:mannequin,tag=rlk_av,limit=1] run attribute @s minecraft:scale modifier remove rlk:mb_cam
# (장면 동안 view/move 는 쉰다: 장면이 시작될 때 눌려 있던 키의 값이 남아 있으므로 지운다)
scoreboard players set #vWk view 0
scoreboard players set #inAct view 0
scoreboard players set #lk view 0
scoreboard players set #vJmp view 0
$scoreboard players set @s pmSheath $(s)
function rlk:char/motion/stand
