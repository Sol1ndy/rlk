# 남은 {n} 틱에 나누어 간다(@s = 표식)
execute store result score #t rdm run data get entity @e[type=minecraft:marker,tag=rlk_rd_ah,limit=1] Pos[0] 1000
execute store result score #t3 rdm run data get entity @s Pos[0] 1000
scoreboard players operation #t rdm -= #t3 rdm
$scoreboard players set #t3 rdm $(n)
scoreboard players operation #t rdm /= #t3 rdm
execute store result score #t2 rdm run data get entity @e[type=minecraft:marker,tag=rlk_rd_ah,limit=1] Pos[2] 1000
execute store result score #t3 rdm run data get entity @s Pos[2] 1000
scoreboard players operation #t2 rdm -= #t3 rdm
$scoreboard players set #t3 rdm $(n)
scoreboard players operation #t2 rdm /= #t3 rdm
execute store result storage rlk:rdm al.x double 0.001 run scoreboard players get #t rdm
execute store result storage rlk:rdm al.z double 0.001 run scoreboard players get #t2 rdm
function rlk:boss/raiden/ally/run_by with storage rlk:rdm al
