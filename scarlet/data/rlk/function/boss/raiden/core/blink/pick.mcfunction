# 갈 자리를 고른다(@s = 몸, #bs = 자리의 종류): 표식이 거기 선다. 1 = 찾았다, 실패 = 설 곳이 없어 제자리
kill @e[type=minecraft:marker,tag=rlk_rd_bk]
execute at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ run summon minecraft:marker ~ ~ ~ {Tags:["rlk_rd_bk","rlk_room","rlk_mb_aux"]}
# #t = 카메라가 보는 쪽(도). 라이덴이 지금 있는 쪽(#bkA)과 경기장의 가운데가 있는 쪽(#bkC)을 화면에서 잰 각도
execute as @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] at @s rotated as @a[tag=player,limit=1] run tp @s ~ ~ ~ ~ 0
execute store result score #t rdm run data get entity @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] Rotation[0]
execute as @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] at @s facing entity @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] feet run tp @s ~ ~ ~ ~ 0
execute store result score #bkA rdm run data get entity @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] Rotation[0]
scoreboard players operation #bkA rdm -= #t rdm
scoreboard players add #bkA rdm 540
scoreboard players operation #bkA rdm %= #c360 rdm
scoreboard players remove #bkA rdm 180
execute as @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] at @s facing entity @e[type=minecraft:marker,tag=rlk_mb_arena,limit=1] feet run tp @s ~ ~ ~ ~ 0
execute store result score #bkC rdm run data get entity @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] Rotation[0]
scoreboard players operation #bkC rdm -= #t rdm
scoreboard players add #bkC rdm 540
scoreboard players operation #bkC rdm %= #c360 rdm
scoreboard players remove #bkC rdm 180
execute if score #bs rdm matches 1 if function rlk:boss/raiden/core/blink/to/front run return 1
execute if score #bs rdm matches 2 if function rlk:boss/raiden/core/blink/to/side run return 1
execute if score #bs rdm matches 3 if function rlk:boss/raiden/core/blink/to/mid run return 1
execute if score #bs rdm matches 4 if function rlk:boss/raiden/core/blink/to/far run return 1
execute if score #bs rdm matches 5 if function rlk:boss/raiden/core/blink/to/lane run return 1
execute if score #bs rdm matches 6 if function rlk:boss/raiden/core/blink/to/stop run return 1
execute if score #bs rdm matches 7 if function rlk:boss/raiden/core/blink/to/above run return 1
execute if score #bs rdm matches 8 if function rlk:boss/raiden/core/blink/to/front2 run return 1
execute if score #bs rdm matches 9 if function rlk:boss/raiden/core/blink/to/side_r run return 1
execute if score #bs rdm matches 10 if function rlk:boss/raiden/core/blink/to/side_l run return 1
execute if score #bs rdm matches 11 if function rlk:boss/raiden/core/blink/to/far2 run return 1
execute if score #bs rdm matches 12 if function rlk:boss/raiden/core/blink/to/kneel run return 1
execute if score #bs rdm matches 13 if function rlk:boss/raiden/core/blink/to/away run return 1
execute if score #bs rdm matches 14 if function rlk:boss/raiden/core/blink/to/star run return 1
execute if score #bs rdm matches 15 if function rlk:boss/raiden/core/blink/to/pulled run return 1
execute if score #bs rdm matches 16 if function rlk:boss/raiden/core/blink/to/stand run return 1
execute if score #bs rdm matches 17 if function rlk:boss/raiden/core/blink/to/pulled_ck run return 1
execute at @s run tp @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] ~ 201 ~
return fail
