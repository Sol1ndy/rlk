# 패턴 48 소용돌이로 던진 칼: 한 틱(@s = 몸, #pt rdm 1 ~ 81). 여덟 틱씩 묶었다
execute if score #pt rdm matches ..7 run return run function rlk:boss/raiden/p/p3_gate_a/b/0
execute if score #pt rdm matches ..15 run return run function rlk:boss/raiden/p/p3_gate_a/b/1
execute if score #pt rdm matches ..23 run return run function rlk:boss/raiden/p/p3_gate_a/b/2
execute if score #pt rdm matches ..31 run return run function rlk:boss/raiden/p/p3_gate_a/b/3
execute if score #pt rdm matches ..39 run return run function rlk:boss/raiden/p/p3_gate_a/b/4
execute if score #pt rdm matches ..47 run return run function rlk:boss/raiden/p/p3_gate_a/b/5
execute if score #pt rdm matches ..55 run return run function rlk:boss/raiden/p/p3_gate_a/b/6
execute if score #pt rdm matches ..63 run return run function rlk:boss/raiden/p/p3_gate_a/b/7
execute if score #pt rdm matches ..71 run return run function rlk:boss/raiden/p/p3_gate_a/b/8
execute if score #pt rdm matches ..79 run return run function rlk:boss/raiden/p/p3_gate_a/b/9
return run function rlk:boss/raiden/p/p3_gate_a/b/10
