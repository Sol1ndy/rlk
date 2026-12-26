# 발을 떼는 틱(@s = 몸, #left = 이 틱까지 남은 틱): 아바타가 2.8칸보다 멀면 2.4칸까지 다가서고, 2.2칸보다 가까우면 물러선다. 그 사이면 재지도 않는다
execute at @s positioned ~ 201 ~ if entity @e[tag=rlk_body,distance=2.2..2.81,limit=1] if score #left rdm matches 2.. run return run scoreboard players remove #left rdm 1
function rlk:boss/raiden/core/dist
execute if score #d rdm matches ..219 run return run function rlk:boss/raiden/core/go/back
execute if score #d rdm matches 281.. run function rlk:boss/raiden/core/go/in_go
execute if score #left rdm matches 2.. run scoreboard players remove #left rdm 1
