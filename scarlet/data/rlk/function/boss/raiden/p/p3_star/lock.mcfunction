# 별의 가운데를 잠근다(@s = 몸): 지금 플레이어의 자리. 남은 줄들이 거기로 미끄러져 한 점에서 만난다
execute at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ run summon minecraft:marker ~ ~ ~ {Tags:["rlk_rd_p","rlk_rd_lock","rlk_room","rlk_mb_aux"]}
execute store result score #stx rdm run data get entity @e[type=minecraft:marker,tag=rlk_rd_lock,limit=1] Pos[0] 100
execute store result score #stz rdm run data get entity @e[type=minecraft:marker,tag=rlk_rd_lock,limit=1] Pos[2] 100
execute at @e[type=minecraft:marker,tag=rlk_rd_lock,limit=1] as @e[type=minecraft:item_display,tag=rlk_rd_st] run tp @s ~ ~ ~
