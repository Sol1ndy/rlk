# 그녀가 막을 것이 나올 자리: 그녀의 틀에서 -95도(@s = 몸)
execute at @e[type=minecraft:marker,tag=rlk_rd_ah,limit=1] positioned ^1.86 ^ ^0.26 run summon minecraft:marker ~ ~ ~ {Tags:["rlk_rd_p","rlk_rd_tv_g3","rlk_room","rlk_mb_aux"]}
execute as @e[type=minecraft:marker,tag=rlk_rd_tv_g3,limit=1] at @s rotated as @e[type=minecraft:marker,tag=rlk_rd_ah,limit=1] rotated ~-95 0 run tp @s ~ ~ ~ ~ ~
