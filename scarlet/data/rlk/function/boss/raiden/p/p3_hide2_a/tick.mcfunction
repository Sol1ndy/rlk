# 패턴 43 엇박 두 번 (이르게): 한 틱(@s = 몸, #pt rdm 1 ~ 70). 여덟 틱씩 묶었다
execute if score #pt rdm matches ..7 run return run function rlk:boss/raiden/p/p3_hide2_a/b/0
execute if score #pt rdm matches ..15 run return run function rlk:boss/raiden/p/p3_hide2_a/b/1
execute if score #pt rdm matches ..23 run return run function rlk:boss/raiden/p/p3_hide2_a/b/2
execute if score #pt rdm matches ..31 run return run function rlk:boss/raiden/p/p3_hide2_a/b/3
execute if score #pt rdm matches ..39 run return run function rlk:boss/raiden/p/p3_hide2_a/b/4
execute if score #pt rdm matches ..47 run return run function rlk:boss/raiden/p/p3_hide2_a/b/5
execute if score #pt rdm matches ..55 run return run function rlk:boss/raiden/p/p3_hide2_a/b/6
execute if score #pt rdm matches ..63 run return run function rlk:boss/raiden/p/p3_hide2_a/b/7
return run function rlk:boss/raiden/p/p3_hide2_a/b/8
