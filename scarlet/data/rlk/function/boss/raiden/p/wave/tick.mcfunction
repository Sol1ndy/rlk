# 패턴 8 바닥을 달리는 번개: 한 틱(@s = 몸, #pt rdm 1 ~ 48). 여덟 틱씩 묶었다
execute if score #pt rdm matches ..7 run return run function rlk:boss/raiden/p/wave/b/0
execute if score #pt rdm matches ..15 run return run function rlk:boss/raiden/p/wave/b/1
execute if score #pt rdm matches ..23 run return run function rlk:boss/raiden/p/wave/b/2
execute if score #pt rdm matches ..31 run return run function rlk:boss/raiden/p/wave/b/3
execute if score #pt rdm matches ..39 run return run function rlk:boss/raiden/p/wave/b/4
execute if score #pt rdm matches ..47 run return run function rlk:boss/raiden/p/wave/b/5
return run function rlk:boss/raiden/p/wave/b/6
