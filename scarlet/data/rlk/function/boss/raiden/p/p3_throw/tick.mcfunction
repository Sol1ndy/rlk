# 패턴 34 던지고 따라가기: 한 틱(@s = 몸, #pt rdm 1 ~ 80). 여덟 틱씩 묶었다
execute if score #pt rdm matches ..7 run return run function rlk:boss/raiden/p/p3_throw/b/0
execute if score #pt rdm matches ..15 run return run function rlk:boss/raiden/p/p3_throw/b/1
execute if score #pt rdm matches ..23 run return run function rlk:boss/raiden/p/p3_throw/b/2
execute if score #pt rdm matches ..31 run return run function rlk:boss/raiden/p/p3_throw/b/3
execute if score #pt rdm matches ..39 run return run function rlk:boss/raiden/p/p3_throw/b/4
execute if score #pt rdm matches ..47 run return run function rlk:boss/raiden/p/p3_throw/b/5
execute if score #pt rdm matches ..55 run return run function rlk:boss/raiden/p/p3_throw/b/6
execute if score #pt rdm matches ..63 run return run function rlk:boss/raiden/p/p3_throw/b/7
execute if score #pt rdm matches ..71 run return run function rlk:boss/raiden/p/p3_throw/b/8
execute if score #pt rdm matches ..79 run return run function rlk:boss/raiden/p/p3_throw/b/9
return run function rlk:boss/raiden/p/p3_throw/b/10
