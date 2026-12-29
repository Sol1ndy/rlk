# 패턴 3 연속 찌르기: 한 틱(@s = 몸, #pt rdm 1 ~ 70). 여덟 틱씩 묶었다
execute if score #pt rdm matches ..7 run return run function rlk:boss/raiden/p/stab/b/0
execute if score #pt rdm matches ..15 run return run function rlk:boss/raiden/p/stab/b/1
execute if score #pt rdm matches ..23 run return run function rlk:boss/raiden/p/stab/b/2
execute if score #pt rdm matches ..31 run return run function rlk:boss/raiden/p/stab/b/3
execute if score #pt rdm matches ..39 run return run function rlk:boss/raiden/p/stab/b/4
execute if score #pt rdm matches ..47 run return run function rlk:boss/raiden/p/stab/b/5
execute if score #pt rdm matches ..55 run return run function rlk:boss/raiden/p/stab/b/6
execute if score #pt rdm matches ..63 run return run function rlk:boss/raiden/p/stab/b/7
return run function rlk:boss/raiden/p/stab/b/8
