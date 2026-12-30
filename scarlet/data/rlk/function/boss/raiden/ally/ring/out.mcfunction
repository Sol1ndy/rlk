# 시계가 서기 시작한다(@s = 라이덴의 몸): 꽃잎으로 사라져 가운데에 내려선다
scoreboard players set #alW rdm 2
scoreboard players set #alP rdm 0
scoreboard players set #alG rdm 0
execute if score #alSt rdm matches 1..4 as @e[type=minecraft:marker,tag=rlk_rd_al,limit=1] run function rlk:boss/raiden/ally/to/out
execute if score #alSt rdm matches 7..9 as @e[type=minecraft:marker,tag=rlk_rd_al,limit=1] run function rlk:boss/raiden/ally/to/out
