# 패턴 2 되돌려 베기: 한 틱(@s = 몸, #pt rdm 1 ~ 118). 여덟 틱씩 묶었다
execute if score #pt rdm matches ..7 run return run function rlk:boss/raiden/p/back/b/0
execute if score #pt rdm matches ..15 run return run function rlk:boss/raiden/p/back/b/1
execute if score #pt rdm matches ..23 run return run function rlk:boss/raiden/p/back/b/2
execute if score #pt rdm matches ..31 run return run function rlk:boss/raiden/p/back/b/3
execute if score #pt rdm matches ..39 run return run function rlk:boss/raiden/p/back/b/4
execute if score #pt rdm matches ..47 run return run function rlk:boss/raiden/p/back/b/5
execute if score #pt rdm matches ..55 run return run function rlk:boss/raiden/p/back/b/6
execute if score #pt rdm matches ..63 run return run function rlk:boss/raiden/p/back/b/7
execute if score #pt rdm matches ..71 run return run function rlk:boss/raiden/p/back/b/8
execute if score #pt rdm matches ..79 run return run function rlk:boss/raiden/p/back/b/9
execute if score #pt rdm matches ..87 run return run function rlk:boss/raiden/p/back/b/10
execute if score #pt rdm matches ..95 run return run function rlk:boss/raiden/p/back/b/11
execute if score #pt rdm matches ..103 run return run function rlk:boss/raiden/p/back/b/12
execute if score #pt rdm matches ..111 run return run function rlk:boss/raiden/p/back/b/13
return run function rlk:boss/raiden/p/back/b/14
