# 패턴 56 등을 맞대고: 72 ~ 79틱
execute if score #pt rdm matches 75 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 75 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_round/met/4
execute if score #pt rdm matches 75 if score #res rdm matches 3 run return run function rlk:boss/raiden/p3/opn/rift
execute if score #pt rdm matches 72 at @e[type=minecraft:marker,tag=rlk_rd_tv_h4,limit=1] positioned ^ ^ ^2.9 positioned ~ 204.6 ~ rotated ~180 41 run function rlk:boss/raiden/fx/snd/p3/thrust
execute at @s if score #pt rdm matches 73 run function rlk:boss/raiden/p/p3_round/k/73
execute at @s if score #pt rdm matches 74 run function rlk:boss/raiden/p/p3_round/k/74
