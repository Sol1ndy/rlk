# 패턴 52 사라지는 박자 2: 한 틱(@s = 몸, #pt rdm 1 ~ 88). 여덟 틱씩 묶었다
execute if score #pt rdm matches ..7 run return run function rlk:boss/raiden/p/p3_fade2/b/0
execute if score #pt rdm matches ..15 run return run function rlk:boss/raiden/p/p3_fade2/b/1
execute if score #pt rdm matches ..23 run return run function rlk:boss/raiden/p/p3_fade2/b/2
execute if score #pt rdm matches ..31 run return run function rlk:boss/raiden/p/p3_fade2/b/3
execute if score #pt rdm matches ..39 run return run function rlk:boss/raiden/p/p3_fade2/b/4
execute if score #pt rdm matches ..47 run return run function rlk:boss/raiden/p/p3_fade2/b/5
execute if score #pt rdm matches ..55 run return run function rlk:boss/raiden/p/p3_fade2/b/6
execute if score #pt rdm matches ..63 run return run function rlk:boss/raiden/p/p3_fade2/b/7
execute if score #pt rdm matches ..71 run return run function rlk:boss/raiden/p/p3_fade2/b/8
execute if score #pt rdm matches ..87 run return run function rlk:boss/raiden/p/p3_fade2/b/10
return run function rlk:boss/raiden/p/p3_fade2/b/11
