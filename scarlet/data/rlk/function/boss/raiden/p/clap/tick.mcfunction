# 패턴 20 두 손으로 덮치기, 내려찍기: 한 틱(@s = 몸, #pt rdm 1 ~ 68). 여덟 틱씩 묶었다
execute if score #pt rdm matches ..7 run return run function rlk:boss/raiden/p/clap/b/0
execute if score #pt rdm matches ..15 run return run function rlk:boss/raiden/p/clap/b/1
execute if score #pt rdm matches ..23 run return run function rlk:boss/raiden/p/clap/b/2
execute if score #pt rdm matches ..31 run return run function rlk:boss/raiden/p/clap/b/3
execute if score #pt rdm matches ..39 run return run function rlk:boss/raiden/p/clap/b/4
execute if score #pt rdm matches ..47 run return run function rlk:boss/raiden/p/clap/b/5
execute if score #pt rdm matches ..55 run return run function rlk:boss/raiden/p/clap/b/6
execute if score #pt rdm matches ..63 run return run function rlk:boss/raiden/p/clap/b/7
return run function rlk:boss/raiden/p/clap/b/8
