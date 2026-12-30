# 이 패턴 동안은 사라져 있는다(@s = 라이덴의 몸, 패턴의 0틱)
scoreboard players set #alW rdm 1
execute if score #alSt rdm matches 1..4 as @e[type=minecraft:marker,tag=rlk_rd_al,limit=1] run function rlk:boss/raiden/ally/to/out
execute if score #alSt rdm matches 7 as @e[type=minecraft:marker,tag=rlk_rd_al,limit=1] run function rlk:boss/raiden/ally/to/out
