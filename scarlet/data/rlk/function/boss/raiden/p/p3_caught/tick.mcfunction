# 패턴 38 붙잡힌 칼: 한 틱(@s = 몸, #pt rdm 1 ~ 36). 여덟 틱씩 묶었다
execute if score #pt rdm matches ..7 run return run function rlk:boss/raiden/p/p3_caught/b/0
execute if score #pt rdm matches ..15 run return run function rlk:boss/raiden/p/p3_caught/b/1
execute if score #pt rdm matches ..23 run return run function rlk:boss/raiden/p/p3_caught/b/2
execute if score #pt rdm matches ..31 run return run function rlk:boss/raiden/p/p3_caught/b/3
return run function rlk:boss/raiden/p/p3_caught/b/4
