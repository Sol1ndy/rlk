# 패턴 62 발목 쓸기 (두 번): 한 틱(@s = 몸, #pt rdm 1 ~ 48). 여덟 틱씩 묶었다
execute if score #pt rdm matches ..7 run return run function rlk:boss/raiden/p/ankle2/b/0
execute if score #pt rdm matches ..15 run return run function rlk:boss/raiden/p/ankle2/b/1
execute if score #pt rdm matches ..23 run return run function rlk:boss/raiden/p/ankle2/b/2
execute if score #pt rdm matches ..31 run return run function rlk:boss/raiden/p/ankle2/b/3
execute if score #pt rdm matches ..39 run return run function rlk:boss/raiden/p/ankle2/b/4
return run function rlk:boss/raiden/p/ankle2/b/6
