# 패턴 #tst 를 지금 시작한다(@s = 몸). 시작할 거리 밖이면 순간이동부터: 싸움에서와 같은 길이다
execute if score @s grgT matches 1.. run return 0
execute if score #kd rdm matches 1.. run return 0
function rlk:boss/raiden/core/pat/cut
scoreboard players set #rdy rdm 0
scoreboard players set #opn rdm 0
scoreboard players set #stg rdm 0
scoreboard players set #rec rdm 0
scoreboard players set #nx rdm 0
scoreboard players set #fs rdm 0
scoreboard players set #due rdm 0
scoreboard players set #dc rdm -2
scoreboard players operation #nx rdm = #tst rdm
function rlk:boss/raiden/ai3/go
