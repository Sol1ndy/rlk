# 발을 떼는 틱(@s = 몸): 아바타가 8칸보다 멀어졌으면 이 창이 끝날 때까지 7칸으로 다가선다
function rlk:boss/raiden/core/dist
execute if score #d rdm matches 801.. run scoreboard players set #to rdm 700
execute if score #to rdm matches 700 if score #d rdm matches 701.. run function rlk:boss/raiden/p/p3_gate_b/to
execute if score #left rdm matches 2.. run scoreboard players remove #left rdm 1
