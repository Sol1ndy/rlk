# 패턴 35 소용돌이의 손: 한 틱(@s = 몸, #pt rdm 1 ~ 72). 여덟 틱씩 묶었다
execute if score #pt rdm matches ..7 run return run function rlk:boss/raiden/p/p3_rift/b/0
execute if score #pt rdm matches ..15 run return run function rlk:boss/raiden/p/p3_rift/b/1
execute if score #pt rdm matches ..23 run return run function rlk:boss/raiden/p/p3_rift/b/2
execute if score #pt rdm matches ..31 run return run function rlk:boss/raiden/p/p3_rift/b/3
execute if score #pt rdm matches ..39 run return run function rlk:boss/raiden/p/p3_rift/b/4
execute if score #pt rdm matches ..47 run return run function rlk:boss/raiden/p/p3_rift/b/5
execute if score #pt rdm matches ..55 run return run function rlk:boss/raiden/p/p3_rift/b/6
execute if score #pt rdm matches ..63 run return run function rlk:boss/raiden/p/p3_rift/b/7
return run function rlk:boss/raiden/p/p3_rift/b/9
