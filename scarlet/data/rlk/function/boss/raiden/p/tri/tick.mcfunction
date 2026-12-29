# 패턴 1 빠르게 세 번 베기: 한 틱(@s = 몸, #pt rdm 1 ~ 49). 여덟 틱씩 묶었다
execute if score #pt rdm matches ..7 run return run function rlk:boss/raiden/p/tri/b/0
execute if score #pt rdm matches ..15 run return run function rlk:boss/raiden/p/tri/b/1
execute if score #pt rdm matches ..23 run return run function rlk:boss/raiden/p/tri/b/2
execute if score #pt rdm matches ..31 run return run function rlk:boss/raiden/p/tri/b/3
execute if score #pt rdm matches ..39 run return run function rlk:boss/raiden/p/tri/b/4
execute if score #pt rdm matches ..47 run return run function rlk:boss/raiden/p/tri/b/5
return run function rlk:boss/raiden/p/tri/b/6
