# 플레이어의 오른쪽, 카메라가 보는 쪽에서 62도(@s = 몸). 경기장 밖이면 반대쪽
execute at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ run summon minecraft:marker ~ ~ ~ {Tags:["rlk_rd_p","rlk_rd_rf_h1","rlk_room","rlk_mb_aux"]}
execute as @e[type=minecraft:marker,tag=rlk_rd_rf_h1,limit=1] at @s rotated as @a[tag=player,limit=1] rotated ~62 0 run tp @s ~ ~ ~ ~ ~
execute as @e[type=minecraft:marker,tag=rlk_rd_rf_h1,limit=1] at @s positioned ^ ^ ^1.7 unless entity @e[type=minecraft:marker,tag=rlk_mb_arena,limit=1,distance=..25.3] at @s rotated ~-124 0 run tp @s ~ ~ ~ ~ ~
