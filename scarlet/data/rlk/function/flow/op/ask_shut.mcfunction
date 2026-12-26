# 다 골랐다 (@s = 플레이어, at @s; flow/op/ask, 매 틱): 글을 누른 채팅창은 팩이 닫지 못하고, 열려 있으면 장면 위에 남는다. 닫은 것이 보이면(보는 쪽이 바뀌거나 키가
# 눌린다) 바로, 보이지 않으면 5초 뒤에 장면 a 로. #opW fl 기다린 틱(다시 누르면 0: settings/click), #opY0 · #opX0 fl 그때 보던 쪽
scoreboard players add #opW fl 1
execute store result score #opY1 fl run data get entity @s Rotation[0] 100
execute store result score #opX1 fl run data get entity @s Rotation[1] 100
execute if score #opW fl matches 1 run scoreboard players operation #opY0 fl = #opY1 fl
execute if score #opW fl matches 1 run scoreboard players operation #opX0 fl = #opX1 fl
execute if score #opW fl matches ..99 if score #opY0 fl = #opY1 fl if score #opX0 fl = #opX1 fl unless predicate rlk:in_f unless predicate rlk:in_b unless predicate rlk:in_l unless predicate rlk:in_r unless predicate rlk:in_jump unless predicate rlk:in_sneak run return 0
function rlk:flow/op/a
