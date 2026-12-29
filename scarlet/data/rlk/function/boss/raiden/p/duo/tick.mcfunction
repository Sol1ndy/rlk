# 패턴 2 두 번, 쉼, 두 번: 한 틱(@s = 몸, #pt rdm 1 ~ 63). 여덟 틱씩 묶었다
execute if score #pt rdm matches ..7 run return run function rlk:boss/raiden/p/duo/b/0
execute if score #pt rdm matches ..15 run return run function rlk:boss/raiden/p/duo/b/1
execute if score #pt rdm matches ..23 run return run function rlk:boss/raiden/p/duo/b/2
execute if score #pt rdm matches ..31 run return run function rlk:boss/raiden/p/duo/b/3
execute if score #pt rdm matches ..39 run return run function rlk:boss/raiden/p/duo/b/4
execute if score #pt rdm matches ..47 run return run function rlk:boss/raiden/p/duo/b/5
execute if score #pt rdm matches ..55 run return run function rlk:boss/raiden/p/duo/b/6
return run function rlk:boss/raiden/p/duo/b/7
