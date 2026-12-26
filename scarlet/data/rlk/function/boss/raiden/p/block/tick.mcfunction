# 패턴 8 막고 한 번씩: 한 틱(@s = 몸, #pt rdm 1 ~ 120). 여덟 틱씩 묶었다
execute if score #pt rdm matches ..7 run return run function rlk:boss/raiden/p/block/b/0
execute if score #pt rdm matches ..15 run return run function rlk:boss/raiden/p/block/b/1
execute if score #pt rdm matches ..23 run return run function rlk:boss/raiden/p/block/b/2
execute if score #pt rdm matches ..31 run return run function rlk:boss/raiden/p/block/b/3
execute if score #pt rdm matches ..39 run return run function rlk:boss/raiden/p/block/b/4
execute if score #pt rdm matches ..47 run return run function rlk:boss/raiden/p/block/b/5
execute if score #pt rdm matches ..55 run return run function rlk:boss/raiden/p/block/b/6
execute if score #pt rdm matches ..63 run return run function rlk:boss/raiden/p/block/b/7
execute if score #pt rdm matches ..71 run return run function rlk:boss/raiden/p/block/b/8
execute if score #pt rdm matches ..79 run return run function rlk:boss/raiden/p/block/b/9
execute if score #pt rdm matches ..87 run return run function rlk:boss/raiden/p/block/b/10
execute if score #pt rdm matches ..95 run return run function rlk:boss/raiden/p/block/b/11
execute if score #pt rdm matches ..103 run return run function rlk:boss/raiden/p/block/b/12
execute if score #pt rdm matches ..111 run return run function rlk:boss/raiden/p/block/b/13
execute if score #pt rdm matches ..119 run return run function rlk:boss/raiden/p/block/b/14
return run function rlk:boss/raiden/p/block/b/15
