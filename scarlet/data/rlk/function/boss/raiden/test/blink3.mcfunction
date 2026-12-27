# 순간이동(@s = 몸): 가까이 있으면 물러나고, 멀리 있으면 앞으로 온다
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
function rlk:boss/raiden/core/dist
execute if score #d rdm matches ..500 run return run function rlk:boss/raiden/ai3/out
scoreboard players set #rec rdm 6
scoreboard players set #bs rdm 1
scoreboard players set #bkI rdm 0
scoreboard players set #bkP rdm -2
scoreboard players set #bkE rdm 0
scoreboard players set #bkL rdm 5
scoreboard players set #inv rdm 0
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0 positioned ~ 201 ~ run function rlk:boss/raiden/ghost3/out
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^2.6 ^-0.45 run function rlk:boss/raiden/fx/p/burst {r:12}
function rlk:boss/raiden/core/blink/go
