# One fight tick (@s = body): the module clock, the look requests, the floor, the state of the phase, the arena ambience,
# invulnerability.
scoreboard players add #clk hr 1
function rlk:boss/scarlet/core/look
execute if score #mbFloorHit mb matches 1 run function rlk:boss/scarlet/core/floor_hit
execute if score #mbFloor mb matches 1.. if score @s mhpC <= #mbFloor mb run function rlk:boss/scarlet/core/floor_hit
execute if score #kdRe hr matches 1.. run scoreboard players remove #kdRe hr 1
execute if score #skf hr matches 1.. run scoreboard players remove #skf hr 1
execute if score #skc hr matches 1 run function rlk:boss/scarlet/core/skc/go
execute if score #sks hr matches 1.. run function rlk:boss/scarlet/shield/break
function rlk:boss/scarlet/core/state
execute if score #ph hr matches 1 at @s run function rlk:boss/scarlet/core/body
execute if score #ph hr matches 4 at @s run function rlk:boss/scarlet/core/body
execute if score #ph hr matches 7 at @s run function rlk:boss/scarlet/core/body
execute if score #ph hr matches 9 at @s run function rlk:boss/scarlet/core/body
function rlk:boss/scarlet/core/amb
execute if score #mbSt mb matches 1 run function rlk:boss/scarlet/core/inv
