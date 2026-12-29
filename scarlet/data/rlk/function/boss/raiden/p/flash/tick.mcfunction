# 패턴 4 파고들어 세 번, 옆에서 한 번: 한 틱(@s = 몸, #pt rdm 1 ~ 64). 여덟 틱씩 묶었다
execute if score #pt rdm matches ..7 run return run function rlk:boss/raiden/p/flash/b/0
execute if score #pt rdm matches ..15 run return run function rlk:boss/raiden/p/flash/b/1
execute if score #pt rdm matches ..23 run return run function rlk:boss/raiden/p/flash/b/2
execute if score #pt rdm matches ..31 run return run function rlk:boss/raiden/p/flash/b/3
execute if score #pt rdm matches ..39 run return run function rlk:boss/raiden/p/flash/b/4
execute if score #pt rdm matches ..47 run return run function rlk:boss/raiden/p/flash/b/5
execute if score #pt rdm matches ..55 run return run function rlk:boss/raiden/p/flash/b/6
execute if score #pt rdm matches ..63 run return run function rlk:boss/raiden/p/flash/b/7
return run function rlk:boss/raiden/p/flash/b/8
