# 패턴 6 머리 위에서 내려꽂기: 한 틱(@s = 몸, #pt rdm 1 ~ 56). 여덟 틱씩 묶었다
execute if score #pt rdm matches ..7 run return run function rlk:boss/raiden/p/drop/b/0
execute if score #pt rdm matches ..15 run return run function rlk:boss/raiden/p/drop/b/1
execute if score #pt rdm matches ..23 run return run function rlk:boss/raiden/p/drop/b/2
execute if score #pt rdm matches ..31 run return run function rlk:boss/raiden/p/drop/b/3
execute if score #pt rdm matches ..39 run return run function rlk:boss/raiden/p/drop/b/4
execute if score #pt rdm matches ..47 run return run function rlk:boss/raiden/p/drop/b/5
execute if score #pt rdm matches ..55 run return run function rlk:boss/raiden/p/drop/b/6
return run function rlk:boss/raiden/p/drop/b/7
