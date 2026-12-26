# 막고 한 번씩을 하는 라이덴이 맞았다(on_hit, @s = 몸): 가슴이 열린 동안이면 세고, 아니면 자루로 받은 것으로 보인다
execute if score #pt rdm matches 42..56 run return run function rlk:boss/raiden/p/block/open
execute if score #pt rdm matches 70..84 run return run function rlk:boss/raiden/p/block/open
execute if score #pt rdm matches ..94 run scoreboard players set #gd rdm 1
