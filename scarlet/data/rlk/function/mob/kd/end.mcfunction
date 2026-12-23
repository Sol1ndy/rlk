# 작은 적이 일어난다 (@s = 적, at @s): 자리에서 내려 뛰어 일어서고, AI 를 돌려준다. 그로기가 아직 걸려 있으면 그쪽이 끝날 때 돌려준다(bal/fam/noai_off)
execute on vehicle run tag @s add rlk_kd_old
ride @s dismount
kill @e[type=minecraft:block_display,tag=rlk_kd_old]
scoreboard players set @s kdT 0
execute if score @s flTk matches -2147483648.. run scoreboard players set @s flTk -20
execute if entity @s[tag=rlk_kd_noai] run return run tag @s remove rlk_kd_noai
execute if score @s grgT matches 1.. run return 0
data merge entity @s {NoAI:0b}
data modify entity @s Motion[1] set value 0.3d
