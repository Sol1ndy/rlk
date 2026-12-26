# 장면 없이 2페이즈로(@s = 몸): 찢어진 북의 수 = #tst - 71. 이미 2페이즈면 그 북부터 다시
execute unless score #ph rdm matches 1 unless score #ph rdm matches 4 run return 0
execute if score @s grgT matches 1.. run function rlk:bal/grog/end
execute if score #kd rdm matches 1.. run function rlk:boss/raiden/core/kd/end
function rlk:boss/raiden/core/pat/cut
scoreboard players operation @s mhpC = #floor rdm
scoreboard players set #kd rdm 0
scoreboard players set #skd rdm 0
scoreboard players operation #dk rdm = #tst rdm
scoreboard players remove #dk rdm 71
scoreboard players operation #fo rdm = #dk rdm
scoreboard players operation #fo rdm += #dk rdm
scoreboard players set #ph rdm 3
function rlk:boss/raiden/p2/alone
