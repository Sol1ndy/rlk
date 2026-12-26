# 패턴 17 사라졌다가 옆에서 세 번: 한 틱(@s = 몸, #pt rdm 1 ~ 88). 여덟 틱씩 묶었다
execute if score #pt rdm matches ..7 run return run function rlk:boss/raiden/p/blinks/b/0
execute if score #pt rdm matches ..15 run return run function rlk:boss/raiden/p/blinks/b/1
execute if score #pt rdm matches ..23 run return run function rlk:boss/raiden/p/blinks/b/2
execute if score #pt rdm matches ..31 run return run function rlk:boss/raiden/p/blinks/b/3
execute if score #pt rdm matches ..39 run return run function rlk:boss/raiden/p/blinks/b/4
execute if score #pt rdm matches ..47 run return run function rlk:boss/raiden/p/blinks/b/5
execute if score #pt rdm matches ..55 run return run function rlk:boss/raiden/p/blinks/b/6
execute if score #pt rdm matches ..63 run return run function rlk:boss/raiden/p/blinks/b/7
execute if score #pt rdm matches ..71 run return run function rlk:boss/raiden/p/blinks/b/8
execute if score #pt rdm matches ..79 run return run function rlk:boss/raiden/p/blinks/b/9
execute if score #pt rdm matches ..87 run return run function rlk:boss/raiden/p/blinks/b/10
return run function rlk:boss/raiden/p/blinks/b/11
