# 옛 자리에서 새 자리로 가로지르는 번개(@s = 몸, 아직 옛 자리). #bkD = 길이(1/100칸, 부를 때는 1/10칸). 제자리로 돌아가는 것이면 없다
execute store result score #t rdm run data get entity @s Pos[0] 100
execute store result score #t3 rdm run data get entity @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] Pos[0] 100
scoreboard players operation #t rdm -= #t3 rdm
scoreboard players operation #t rdm *= #t rdm
execute store result score #t2 rdm run data get entity @s Pos[2] 100
execute store result score #t3 rdm run data get entity @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] Pos[2] 100
scoreboard players operation #t2 rdm -= #t3 rdm
scoreboard players operation #t2 rdm *= #t2 rdm
scoreboard players operation #t2 rdm += #t rdm
scoreboard players set #bkD rdm 1000
scoreboard players operation #t rdm = #t2 rdm
scoreboard players operation #t rdm /= #bkD rdm
scoreboard players operation #bkD rdm += #t rdm
scoreboard players operation #bkD rdm /= #c2 rdm
scoreboard players operation #t rdm = #t2 rdm
scoreboard players operation #t rdm /= #bkD rdm
scoreboard players operation #bkD rdm += #t rdm
scoreboard players operation #bkD rdm /= #c2 rdm
scoreboard players operation #t rdm = #t2 rdm
scoreboard players operation #t rdm /= #bkD rdm
scoreboard players operation #bkD rdm += #t rdm
scoreboard players operation #bkD rdm /= #c2 rdm
scoreboard players operation #t rdm = #t2 rdm
scoreboard players operation #t rdm /= #bkD rdm
scoreboard players operation #bkD rdm += #t rdm
scoreboard players operation #bkD rdm /= #c2 rdm
scoreboard players operation #t rdm = #t2 rdm
scoreboard players operation #t rdm /= #bkD rdm
scoreboard players operation #bkD rdm += #t rdm
scoreboard players operation #bkD rdm /= #c2 rdm
scoreboard players operation #t rdm = #t2 rdm
scoreboard players operation #t rdm /= #bkD rdm
scoreboard players operation #bkD rdm += #t rdm
scoreboard players operation #bkD rdm /= #c2 rdm
execute if score #bkD rdm matches ..49 run return 0
scoreboard players operation #bkD rdm /= #c10 rdm
execute store result storage rlk:rdm bk.l int 1 run scoreboard players get #bkD rdm
execute at @s positioned ~ 201 ~ facing entity @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] feet rotated ~ 0 run function rlk:boss/raiden/fx/p/streak with storage rlk:rdm bk
