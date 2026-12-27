# 두 손바닥 가운데 하나라도 경기장 밖에서 나오게 되면(@s = 몸) 둘 다 경기장의 끝을 따라 양옆에서 나온다
execute as @e[type=minecraft:marker,tag=rlk_rd_rf_h4r,limit=1] at @s facing entity @e[type=minecraft:marker,tag=rlk_mb_arena,limit=1] feet rotated ~90 0 run tp @s ~ ~ ~ ~ ~
execute as @e[type=minecraft:marker,tag=rlk_rd_rf_h4l,limit=1] at @s facing entity @e[type=minecraft:marker,tag=rlk_mb_arena,limit=1] feet rotated ~-90 0 run tp @s ~ ~ ~ ~ ~
