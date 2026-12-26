# 패턴 21 퍼지는 번개 두 겹: 한 틱(@s = 몸, #pt rdm 1 ~ 62). 여덟 틱씩 묶었다
execute if score #pt rdm matches ..7 run return run function rlk:boss/raiden/p/rings/b/0
execute if score #pt rdm matches ..15 run return run function rlk:boss/raiden/p/rings/b/1
execute if score #pt rdm matches ..23 run return run function rlk:boss/raiden/p/rings/b/2
execute if score #pt rdm matches ..31 run return run function rlk:boss/raiden/p/rings/b/3
execute if score #pt rdm matches ..39 run return run function rlk:boss/raiden/p/rings/b/4
execute if score #pt rdm matches ..47 run return run function rlk:boss/raiden/p/rings/b/5
execute if score #pt rdm matches ..55 run return run function rlk:boss/raiden/p/rings/b/6
return run function rlk:boss/raiden/p/rings/b/7
