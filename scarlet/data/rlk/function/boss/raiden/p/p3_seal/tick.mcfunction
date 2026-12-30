# 패턴 44 봉인이 풀린 뒤의 한 번: 한 틱(@s = 몸, #pt rdm 1 ~ 52). 여덟 틱씩 묶었다
execute if score #pt rdm matches ..7 run return run function rlk:boss/raiden/p/p3_seal/b/0
execute if score #pt rdm matches ..15 run return run function rlk:boss/raiden/p/p3_seal/b/1
execute if score #pt rdm matches ..23 run return run function rlk:boss/raiden/p/p3_seal/b/2
execute if score #pt rdm matches ..31 run return run function rlk:boss/raiden/p/p3_seal/b/3
execute if score #pt rdm matches ..39 run return run function rlk:boss/raiden/p/p3_seal/b/4
return run function rlk:boss/raiden/p/p3_seal/b/6
