# 패턴 49 소용돌이로 던진 칼 (반대로): 37틱
execute if score #alG rdm matches 0 run kill @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1]
execute if score #alG rdm matches 0 run kill @e[type=minecraft:item_display,tag=rlk_rd_tb]
execute if score #alG rdm matches 1 run kill @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1]
execute if score #alG rdm matches 1 run kill @e[type=minecraft:item_display,tag=rlk_rd_tb]
