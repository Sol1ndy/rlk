# 봉인이 풀린 바로 뒤(@s = 몸): 장면도 그 뒤의 한 번도 없이 홍련과 함께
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
scoreboard players set #sq rdm 10
scoreboard players set #t rdm 350
function rlk:boss/raiden/p3/level
scoreboard players operation @s mhpC = #t2 rdm
function rlk:boss/raiden/p3/floor
scoreboard players set #mbFloorHit mb 0
function rlk:boss/raiden/ally/spawn
scoreboard players set #rec rdm 10
scoreboard players set #mv rdm -1
