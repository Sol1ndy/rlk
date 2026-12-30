# 이 표식이 그녀다(@s = 표식)
tag @s add rlk_rd_al
tag @s add rlk_hr_part
tag @s add rlk_room
tag @s remove rlk_st_hr
tag @e[type=minecraft:item_display,tag=rlk_hr_part] remove rlk_mb_aux
tag @e[type=minecraft:item_display,tag=rlk_hr_part] remove rlk_mb_part
execute unless entity 524c4b4d-4852-4400-8000-000000000000 run function rlk:boss/raiden/ally/rig
scoreboard players set #alSt rdm 1
scoreboard players set #alS rdm 1
