# 바람을 되풀이해 부른다
scoreboard players remove #wnd rdm 1
execute if score #wnd rdm matches 1.. run return 0
scoreboard players set #wnd rdm 290
execute at @s run function rlk:boss/raiden/fx/snd/p2/wind
