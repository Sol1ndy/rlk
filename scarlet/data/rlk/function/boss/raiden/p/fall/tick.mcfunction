# 패턴 5 쓰러지는 창: 한 틱(@s = 몸, #pt rdm 1 ~ 94). 여덟 틱씩 묶었다
execute if score #pt rdm matches ..7 run return run function rlk:boss/raiden/p/fall/b/0
execute if score #pt rdm matches ..15 run return run function rlk:boss/raiden/p/fall/b/1
execute if score #pt rdm matches ..23 run return run function rlk:boss/raiden/p/fall/b/2
execute if score #pt rdm matches ..31 run return run function rlk:boss/raiden/p/fall/b/3
execute if score #pt rdm matches ..39 run return run function rlk:boss/raiden/p/fall/b/4
execute if score #pt rdm matches ..47 run return run function rlk:boss/raiden/p/fall/b/5
execute if score #pt rdm matches ..55 run return run function rlk:boss/raiden/p/fall/b/6
execute if score #pt rdm matches ..63 run return run function rlk:boss/raiden/p/fall/b/7
execute if score #pt rdm matches ..71 run return run function rlk:boss/raiden/p/fall/b/8
execute if score #pt rdm matches ..87 run return run function rlk:boss/raiden/p/fall/b/10
return run function rlk:boss/raiden/p/fall/b/11
