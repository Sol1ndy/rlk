# 그녀가 막을 것이 나올 자리: 그녀의 틀에서 83.83도(@s = 몸)
execute at @e[type=minecraft:marker,tag=rlk_rd_ah,limit=1] positioned ^2.2 ^ ^1 run summon minecraft:marker ~ ~ ~ {Tags:["rlk_rd_p","rlk_rd_tv_a6","rlk_room","rlk_mb_aux"]}
execute as @e[type=minecraft:marker,tag=rlk_rd_tv_a6,limit=1] at @s rotated as @e[type=minecraft:marker,tag=rlk_rd_ah,limit=1] rotated ~83.83 0 run tp @s ~ ~ ~ ~ ~
