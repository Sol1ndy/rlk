# 1페이즈의 한 틱(@s = 몸)
scoreboard players add #clk rdm 1
execute if score #mbFloorHit mb matches 1 run return run function rlk:boss/raiden/core/yield/start
execute if score #kdRe rdm matches 1.. run scoreboard players remove #kdRe rdm 1
execute if score #skc rdm matches 1 run function rlk:boss/raiden/core/skc/go
execute if score #gd rdm matches 1 run function rlk:boss/raiden/p/block/guard
execute if score #bp rdm matches 1 run function rlk:boss/raiden/p/block/pip
# 균형 한 칸이 그로기를 불렀으면 이 틱은 여기까지다
execute if score @s grgT matches 1.. run return 0
function rlk:boss/raiden/core/state
execute at @s run function rlk:boss/raiden/core/body
