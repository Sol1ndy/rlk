# 봉인이 풀린 뒤의 한 번(@s = 몸): 장면 없이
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
scoreboard players set #sld rdm 0
scoreboard players set #t rdm 350
function rlk:boss/raiden/p3/level
scoreboard players operation @s mhpC = #t2 rdm
scoreboard players set #ph rdm 8
function rlk:boss/raiden/seal/alone
