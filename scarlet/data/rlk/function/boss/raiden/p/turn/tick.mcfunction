# 패턴 10 흘려내고 옆에서: 한 틱(@s = 몸, #pt rdm 1 ~ 40). 여덟 틱씩 묶었다
execute if score #pt rdm matches ..7 run return run function rlk:boss/raiden/p/turn/b/0
execute if score #pt rdm matches ..15 run return run function rlk:boss/raiden/p/turn/b/1
execute if score #pt rdm matches ..23 run return run function rlk:boss/raiden/p/turn/b/2
execute if score #pt rdm matches ..31 run return run function rlk:boss/raiden/p/turn/b/3
execute if score #pt rdm matches ..39 run return run function rlk:boss/raiden/p/turn/b/4
return run function rlk:boss/raiden/p/turn/b/5
