# 패턴 44 오프닝의 검기: 72 ~ 79틱
execute if score #pt rdm matches 77 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 77 if score #res rdm matches 1..2 run function rlk:boss/raiden/p/p3_five/met/1
execute if score #pt rdm matches 77 if score #res rdm matches 3 run return run function rlk:boss/raiden/p/p3_five/split
execute if score #pt rdm matches ..76 as @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1] at @s run function rlk:boss/raiden/p/p3_five/run
execute if score #pt rdm matches 77.. as @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1] at @s run function rlk:boss/raiden/p3/fly with storage rlk:rdm fly
execute at @s if score #pt rdm matches 75 run function rlk:boss/raiden/p/p3_five/k/75
execute if score #pt rdm matches 76 at @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1] positioned ~ ~1.2 ~ run function rlk:boss/raiden/fx/snd/zap_big
