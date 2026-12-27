# 패턴 45 다섯 줄의 별: 80 ~ 87틱
execute if score #pt rdm matches 81 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 81 if score #res rdm matches 5 run return run function rlk:boss/raiden/p3/opn/star
execute at @s if score #pt rdm matches 80 run function rlk:boss/raiden/p/p3_star/k/80
execute if score #pt rdm matches 82 run kill @e[type=minecraft:marker,tag=rlk_rd_lock,limit=1]
