# TO 로 한 걸음(@s = 표식): 방향도 함께 맞춘다
execute at @s if entity @e[type=minecraft:marker,tag=rlk_rd_ah,limit=1,distance=..0.36] at @e[type=minecraft:marker,tag=rlk_rd_ah,limit=1] run tp @s ~ ~ ~
execute at @s unless entity @e[type=minecraft:marker,tag=rlk_rd_ah,limit=1,distance=..0.36] facing entity @e[type=minecraft:marker,tag=rlk_rd_ah,limit=1] feet rotated ~ 0 positioned ^ ^ ^0.35 run tp @s ~ ~ ~
function rlk:boss/raiden/ally/spin
function rlk:boss/raiden/ally/sync
