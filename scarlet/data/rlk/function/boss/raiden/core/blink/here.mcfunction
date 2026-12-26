# 표식이 선 자리를 적는다
execute store result score #bx rdm run data get entity @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] Pos[0] 1000
execute store result score #bz rdm run data get entity @e[type=minecraft:marker,tag=rlk_rd_bk,limit=1] Pos[2] 1000
return 1
