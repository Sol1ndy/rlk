# 싸움의 한 틱(@s = 몸)
scoreboard players add #clk rdm 1
execute if score #mbFloorHit mb matches 1 run function rlk:boss/raiden/p3/floor_hit
execute if score #skc rdm matches 1 run function rlk:boss/raiden/p3/skc
execute if score #hitn rdm matches 1 run function rlk:boss/raiden/p3/hits
execute if score #ph rdm matches 9 run return 0
execute if score #rdy rdm matches 1.. run scoreboard players remove #rdy rdm 1
execute if score #kdRe rdm matches 1.. run scoreboard players remove #kdRe rdm 1
execute if score #gr3 rdm matches 1.. run scoreboard players remove #gr3 rdm 1
execute if score #fvw rdm matches 1.. run scoreboard players remove #fvw rdm 1
execute if score #bk rdm matches 1.. run function rlk:boss/raiden/p3/blink
function rlk:boss/raiden/p3/state
# 감춰진 채 순간이동이 멎어 있는 일은 없다. 그래도 그렇게 되면 이 틱에 돌아온다
execute if score #gone rdm matches 1 if score #bk rdm matches 0 run function rlk:boss/raiden/core/blink/off
execute if score #free rdm matches 1.. run return run function rlk:boss/raiden/core/free
execute if score #gone rdm matches 0 at @s run function rlk:boss/raiden/core/body
