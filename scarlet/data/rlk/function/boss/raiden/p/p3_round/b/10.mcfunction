# 패턴 56 등을 맞대고: 80 ~ 87틱
execute if score #pt rdm matches 80 at @e[type=minecraft:marker,tag=rlk_rd_tv_h4,limit=1] positioned ^ ^ ^2.9 positioned ~ 204.6 ~ rotated ~180 41 run function rlk:boss/raiden/fx/snd/p3/vortex_shut
execute at @s if score #pt rdm matches 87 run function rlk:boss/raiden/p/p3_round/k/87
