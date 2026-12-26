# 패턴 16 빠르게 네 번 베기: 한 틱(@s = 몸, #pt rdm 1 ~ 65). 여덟 틱씩 묶었다
execute if score #pt rdm matches ..7 run return run function rlk:boss/raiden/p/cuts/b/0
execute if score #pt rdm matches ..15 run return run function rlk:boss/raiden/p/cuts/b/1
execute if score #pt rdm matches ..23 run return run function rlk:boss/raiden/p/cuts/b/2
execute if score #pt rdm matches ..31 run return run function rlk:boss/raiden/p/cuts/b/3
execute if score #pt rdm matches ..39 run return run function rlk:boss/raiden/p/cuts/b/4
execute if score #pt rdm matches ..47 run return run function rlk:boss/raiden/p/cuts/b/5
execute if score #pt rdm matches ..55 run return run function rlk:boss/raiden/p/cuts/b/6
execute if score #pt rdm matches ..63 run return run function rlk:boss/raiden/p/cuts/b/7
return run function rlk:boss/raiden/p/cuts/b/8
