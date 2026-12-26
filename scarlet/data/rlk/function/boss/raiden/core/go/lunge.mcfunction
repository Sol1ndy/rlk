# 겨눔을 잠근 뒤에 내딛는 틱(@s = 몸): 보는 쪽으로 곧게, 2.4칸에서 멈춘다
execute at @s positioned ~ 201 ~ if entity @e[tag=rlk_body,distance=..2.41,limit=1] if score #left rdm matches 2.. run return run scoreboard players remove #left rdm 1
function rlk:boss/raiden/core/dist
execute if score #d rdm matches 241.. run function rlk:boss/raiden/core/go/lunge_go
execute if score #left rdm matches 2.. run scoreboard players remove #left rdm 1
