# 북이 터졌다(@s = 몸): 하던 것은 여기서 끝난다. 넘친 몫은 버리고, 휘청이는 동안 고리가 한 칸 돈다
function rlk:boss/raiden/core/pat/cut
scoreboard players set #dp rdm 0
scoreboard players set #dch rdm 0
scoreboard players set #dtr rdm 0
scoreboard players set #nx rdm 0
scoreboard players set #gv rdm 0
execute at 524c4b4d-5242-4100-8000-000000000013 rotated as @s rotated ~ 0 positioned ^0.013 ^4.395 ^-0.325 run function rlk:boss/raiden/fx/p2/burst
execute at 524c4b4d-5242-4100-8000-000000000013 rotated as @s rotated ~ 0 positioned ^0.013 ^4.395 ^-0.325 run function rlk:boss/raiden/fx/snd/p2/burst
function rlk:boss/raiden/drum/crack
scoreboard players add #dk rdm 1
scoreboard players set #dst rdm 5
scoreboard players operation #fo rdm = #dk rdm
scoreboard players operation #fo rdm += #dk rdm
scoreboard players set #opn rdm 40
scoreboard players set #stg rdm 48
scoreboard players set #ok rdm 51
scoreboard players set #ot rdm 0
function rlk:boss/raiden/rig2/play/p2_burst
function rlk:boss/raiden/rig2/model/drum/rim
execute if score #dk rdm matches 1 run function rlk:boss/raiden/rig2/sink/1
execute if score #dk rdm matches 2 run function rlk:boss/raiden/rig2/sink/2
execute if score #dk rdm matches 3 run function rlk:boss/raiden/rig2/sink/3
execute if score #dk rdm matches 4 run function rlk:boss/raiden/rig2/sink/4
execute if score #dk rdm matches 4 run function rlk:boss/raiden/p2/calm
execute if score #dk rdm matches 5 run function rlk:boss/raiden/out/start
