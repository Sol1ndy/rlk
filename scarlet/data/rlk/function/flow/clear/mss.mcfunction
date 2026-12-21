# #s fl(틱) → rlk:flow clr.o = "m:ss"
execute if score #s fl matches ..-1 run scoreboard players set #s fl 0
scoreboard players set #c fl 20
scoreboard players operation #s fl /= #c fl
scoreboard players set #c fl 60
scoreboard players operation #m fl = #s fl
scoreboard players operation #m fl /= #c fl
scoreboard players operation #s fl %= #c fl
execute store result storage rlk:flow clr.m int 1 run scoreboard players get #m fl
execute store result storage rlk:flow clr.s int 1 run scoreboard players get #s fl
execute if score #s fl matches 10.. run function rlk:flow/clear/o2 with storage rlk:flow clr
execute if score #s fl matches ..9 run function rlk:flow/clear/o1 with storage rlk:flow clr
