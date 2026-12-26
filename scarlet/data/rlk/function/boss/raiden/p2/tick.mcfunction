# 2페이즈의 한 틱(@s = 몸)
scoreboard players add #clk rdm 1
scoreboard players set #mbFloorHit mb 0
execute if score #bk rdm matches 1.. run function rlk:boss/raiden/core/blink/tick
function rlk:boss/raiden/p2/state
execute if score #pj rdm matches 1.. at @s run function rlk:boss/raiden/proj/tick
execute if score #gone rdm matches 1 if score #bk rdm matches 0 run function rlk:boss/raiden/core/blink/off
execute if score #hitn rdm matches 1.. run function rlk:boss/raiden/p2/hits
execute if score #chip rdm matches 1.. run function rlk:boss/raiden/drum/chips
execute if score #wnd rdm matches 1.. run function rlk:boss/raiden/p2/wind
execute if score #gone rdm matches 0 at @s positioned ~ 201 ~ if entity @e[tag=rlk_body,distance=..3.15,limit=1] run function rlk:boss/raiden/p2/sep/go
