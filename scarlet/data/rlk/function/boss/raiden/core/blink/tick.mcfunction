# 순간이동의 한 틱(@s = 몸, core/fight). #bk = 부른 틱을 1로 세는 시계, #bkL = 다시 보일 때까지 남은 틱
scoreboard players add #bk rdm 1
scoreboard players remove #bkL rdm 1
execute if score #bk rdm matches 2 run function rlk:boss/raiden/core/blink/hide
execute if score #bkL rdm matches 5 run function rlk:boss/raiden/core/blink/pick
execute if score #bkL rdm matches 3 run function rlk:boss/raiden/core/blink/bolt
execute if score #bkL rdm matches 2 run function rlk:boss/raiden/core/blink/move
execute if score #bkL rdm matches ..0 run function rlk:boss/raiden/core/blink/show
