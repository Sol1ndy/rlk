# 달려 나간다
scoreboard players set #alSt rdm 4
scoreboard players set #alG rdm 0
scoreboard players set #alD rdm 0
data merge entity 524c4b4d-4852-4400-8000-000000000040 {view_range:2f}
execute as @e[type=minecraft:marker,tag=rlk_rd_al,limit=1] run function rlk:boss/scarlet/rig/play/al_dash
