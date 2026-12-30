# 패턴 56 등을 맞대고: 53틱
execute at @e[type=minecraft:marker,tag=rlk_rd_tv_g2,limit=1] positioned ^ ^ ^2.6 positioned ~ 202.8 ~ rotated ~180 15 run function rlk:boss/raiden/fx/snd/p3/vortex_shut
execute if score #alG rdm matches 1 run function rlk:boss/raiden/p/p3_round/open/g3
execute if score #alG rdm matches 1 run function rlk:boss/raiden/p/p3_round/show/g3
