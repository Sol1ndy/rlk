# 베타 에너지가 모자람 (@s = 플레이어; player/sk/in/try): 게이지가 깜빡이고 낮은 소리(player/hud/no). 준비 자세였으면 푼다
scoreboard players set #rdy sk 0
scoreboard players set #imp sk 0
execute if score @s pmClip matches 14 run function rlk:char/motion/finish
function rlk:player/hud/no
