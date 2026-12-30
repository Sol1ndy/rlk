# 플레이어와 등을 맞대고 내려선다(@s = 라이덴의 몸): 표식은 고리의 가운데에서 뒤를 본다
execute unless entity @e[type=minecraft:marker,tag=rlk_rd_al,limit=1] run function rlk:boss/raiden/ally/spawn
scoreboard players set #alSt rdm 10
scoreboard players set #alW rdm 0
scoreboard players set #alG rdm 1
execute as @e[type=minecraft:marker,tag=rlk_rd_al,limit=1] at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~180 0 run function rlk:boss/raiden/ally/ring/at
