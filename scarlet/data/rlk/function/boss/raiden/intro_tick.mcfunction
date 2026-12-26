# 등장: 창을 바로 잡는 20틱(@s = 몸, #mbT = 1 부터)
# 입장 장면(rlk:story/e)이 도는 동안에는 등장이 시작되지 않는다: 몸과 시각은 장면이 갖는다
execute if score #stOn st matches 1 run scoreboard players set #mbT mb 0
execute if score #stOn st matches 1 run return run function rlk:boss/raiden/rig/tick
execute if score #mbT mb matches 1 run function rlk:boss/raiden/core/intro/begin
execute if score #mbT mb matches 20.. run function rlk:boss/raiden/core/intro/done
function rlk:boss/raiden/rig/tick
