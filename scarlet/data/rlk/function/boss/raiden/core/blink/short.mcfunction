# 짧은 순간이동의 한 틱(@s = 몸, p3/blink): 자리는 부른 틱에 골라 두었다
scoreboard players add #bk rdm 1
execute if score #bk rdm matches 2 run function rlk:boss/raiden/core/blink/hide
execute if score #bk rdm matches 2 run function rlk:boss/raiden/core/blink/bolt
execute if score #bk rdm matches 3 run function rlk:boss/raiden/core/blink/move
execute if score #bk rdm matches 4.. run function rlk:boss/raiden/core/blink/show
