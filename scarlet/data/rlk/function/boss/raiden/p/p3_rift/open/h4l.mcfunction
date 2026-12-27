# 플레이어의 왼쪽, 카메라가 보는 쪽에서 78도(@s = 몸). 경기장 밖이면 끝을 따라(p/p3_rift/along)
execute at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ run summon minecraft:marker ~ ~ ~ {Tags:["rlk_rd_p","rlk_rd_rf_h4l","rlk_room","rlk_mb_aux"]}
execute as @e[type=minecraft:marker,tag=rlk_rd_rf_h4l,limit=1] at @s rotated as @a[tag=player,limit=1] rotated ~-78 0 run tp @s ~ ~ ~ ~ ~
