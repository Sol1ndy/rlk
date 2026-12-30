# 봉인이 풀린 뒤의 한 틱(@s = 라이덴의 몸, p3/hook · bal_tick): 카메라와 홍련
function rlk:boss/raiden/ally/cam/tick
execute unless entity @e[type=minecraft:marker,tag=rlk_rd_al,limit=1] run function rlk:boss/raiden/ally/spawn
execute as @e[type=minecraft:marker,tag=rlk_rd_al,limit=1] at @s run function rlk:boss/raiden/ally/live
scoreboard players set #alH rdm 0
