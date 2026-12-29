# 패턴 7 번개 창 세 자루, 파고들기: 한 틱(@s = 몸, #pt rdm 1 ~ 73). 여덟 틱씩 묶었다
execute if score #pt rdm matches ..7 run return run function rlk:boss/raiden/p/cast/b/0
execute if score #pt rdm matches ..15 run return run function rlk:boss/raiden/p/cast/b/1
execute if score #pt rdm matches ..23 run return run function rlk:boss/raiden/p/cast/b/2
execute if score #pt rdm matches ..31 run return run function rlk:boss/raiden/p/cast/b/3
execute if score #pt rdm matches ..39 run return run function rlk:boss/raiden/p/cast/b/4
execute if score #pt rdm matches ..47 run return run function rlk:boss/raiden/p/cast/b/5
execute if score #pt rdm matches ..55 run return run function rlk:boss/raiden/p/cast/b/6
execute if score #pt rdm matches ..63 run return run function rlk:boss/raiden/p/cast/b/7
execute if score #pt rdm matches ..71 run return run function rlk:boss/raiden/p/cast/b/8
return run function rlk:boss/raiden/p/cast/b/9
