# 마지막 10 % 의 시계(@s = 몸, #lap = 이 바퀴부터, 0 = 처음부터)
execute if score @s grgT matches 1.. run function rlk:bal/grog/end
execute if score #kd rdm matches 1.. run function rlk:boss/raiden/core/kd/end
function rlk:boss/raiden/core/pat/cut
scoreboard players set #rdy rdm 0
scoreboard players set #opn rdm 0
scoreboard players set #stg rdm 0
scoreboard players set #rec rdm 0
scoreboard players set #nx rdm 0
scoreboard players set #fs rdm 0
scoreboard players set #due rdm 0
scoreboard players set #dc rdm -2
scoreboard players set #sld rdm 1
scoreboard players set #t rdm 100
function rlk:boss/raiden/p3/level
scoreboard players operation @s mhpC = #t2 rdm
scoreboard players set #mbFloorHit mb 0
execute unless entity @e[type=minecraft:marker,tag=rlk_rd_al,limit=1] run function rlk:boss/raiden/ally/spawn
function rlk:boss/raiden/clock/start
