# 순간이동의 한 틱(@s = 몸). 다시 보이는 틱에 #bkS 가 0이 되므로 보통 것을 먼저 본다. 사라지는 박자에서는 보여도 맞지 않는다
execute if score #bkS rdm matches 0 run function rlk:boss/raiden/core/blink/tick
execute if score #bkS rdm matches 1 run function rlk:boss/raiden/core/blink/short
execute if score #ph rdm matches 7.. run tag @s add rlk_mb_inv
