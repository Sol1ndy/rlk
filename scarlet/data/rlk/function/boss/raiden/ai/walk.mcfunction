# 쉬는 동안의 걸음(@s = 몸): 5칸보다 멀면 다가서고, 2칸보다 가까우면 물러서고, 그 사이에서는 플레이어의 둘레를 천천히 돈다
function rlk:mboss/mv/turn {max:13}
function rlk:boss/raiden/core/dist
execute if score #d rdm matches 500.. unless score #mv rdm matches 1 run function rlk:boss/raiden/ai/m/1
execute if score #d rdm matches ..199 unless score #mv rdm matches 7 run function rlk:boss/raiden/ai/m/7
execute if score #mv rdm matches 1 if score #d rdm matches ..320 run function rlk:boss/raiden/ai/side
execute if score #mv rdm matches 7 if score #d rdm matches 250.. run function rlk:boss/raiden/ai/side
execute unless score #mv rdm matches 1..3 unless score #mv rdm matches 7 run function rlk:boss/raiden/ai/side
scoreboard players set #v rdm 12
execute if score #mv rdm matches 7 run scoreboard players set #v rdm 10
execute if score #mv rdm matches 1 run function rlk:boss/raiden/core/go/to
execute if score #mv rdm matches 7 run function rlk:boss/raiden/core/go/from
execute if score #mv rdm matches 2 at @s rotated as @s rotated ~ 0 positioned ^0.1 ^ ^ if function rlk:mboss/mv/ok run tp @s ~ ~ ~
execute if score #mv rdm matches 3 at @s rotated as @s rotated ~ 0 positioned ^-0.1 ^ ^ if function rlk:mboss/mv/ok run tp @s ~ ~ ~
execute if score #mv rdm matches 1 run function rlk:boss/raiden/ai/f/1
execute if score #mv rdm matches 2 run function rlk:boss/raiden/ai/f/2
execute if score #mv rdm matches 3 run function rlk:boss/raiden/ai/f/3
execute if score #mv rdm matches 7 run function rlk:boss/raiden/ai/f/7
