# 카메라가 보는 쪽에서 -80도(@s = 몸). 경기장 밖이면 반대쪽
execute at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ rotated as @a[tag=player,limit=1] rotated ~ 0 positioned ^ ^ ^0.85 run summon minecraft:marker ~ ~ ~ {Tags:["rlk_rd_p","rlk_rd_tv_h1","rlk_room","rlk_mb_aux"]}
execute as @e[type=minecraft:marker,tag=rlk_rd_tv_h1,limit=1] at @s rotated as @a[tag=player,limit=1] rotated ~-80 0 run tp @s ~ ~ ~ ~ ~
execute as @e[type=minecraft:marker,tag=rlk_rd_tv_h1,limit=1] at @s positioned ^ ^ ^3.4 unless entity @e[type=minecraft:marker,tag=rlk_mb_arena,limit=1,distance=..25.3] at @s rotated ~160 0 run tp @s ~ ~ ~ ~ ~
