# 라이덴이 하던 것이 끊겼다(@s = 라이덴의 몸, p3/cut): 막기를 거두고 선다. 사라졌으면 비는 대로 돌아온다
execute if score #alSt rdm matches 5 if score #alW rdm matches 1 run scoreboard players set #alW rdm 0
scoreboard players set #alG rdm 0
scoreboard players set #alP rdm 0
execute if score #alSt rdm matches 3 as @e[type=minecraft:marker,tag=rlk_rd_al,limit=1] run function rlk:boss/raiden/ally/to/stand
execute if score #alSt rdm matches 8 as @e[type=minecraft:marker,tag=rlk_rd_al,limit=1] run function rlk:boss/raiden/ally/to/stand
execute if score #alSt rdm matches 4 as @e[type=minecraft:marker,tag=rlk_rd_al,limit=1] run function rlk:boss/raiden/ally/to/out
