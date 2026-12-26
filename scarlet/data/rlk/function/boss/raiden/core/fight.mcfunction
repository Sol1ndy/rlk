# 1페이즈의 한 틱(@s = 몸)
scoreboard players add #clk rdm 1
execute if score #mbFloorHit mb matches 1 run return run function rlk:boss/raiden/core/yield/start
execute if score #kdRe rdm matches 1.. run scoreboard players remove #kdRe rdm 1
execute if score #gr rdm matches 1.. run scoreboard players remove #gr rdm 1
execute if score #skc rdm matches 1 run function rlk:boss/raiden/core/skc/go
execute if score #inv rdm matches 1.. if score #bk rdm matches 0 run function rlk:boss/raiden/core/blink/inv
execute if score #bk rdm matches 1.. run function rlk:boss/raiden/core/blink/tick
function rlk:boss/raiden/core/state
execute if score #pj rdm matches 1.. at @s run function rlk:boss/raiden/proj/tick
# 감춰진 채 순간이동이 멎어 있는 일은 없다. 그래도 그렇게 되면 이 틱에 돌아온다
execute if score #gone rdm matches 1 if score #bk rdm matches 0 run function rlk:boss/raiden/core/blink/off
execute if score #free rdm matches 1.. run return run function rlk:boss/raiden/core/free
execute if score #gone rdm matches 0 at @s run function rlk:boss/raiden/core/body
