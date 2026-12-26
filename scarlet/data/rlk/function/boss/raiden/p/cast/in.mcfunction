# 발을 떼는 틱(@s = 몸): 아바타가 11칸보다 멀어졌으면 이 창이 끝날 때까지 10.5칸으로 다가선다
function rlk:boss/raiden/core/dist
execute if score #d rdm matches 1101.. run scoreboard players set #to rdm 1050
execute if score #to rdm matches 1050 if score #d rdm matches 1051.. run function rlk:boss/raiden/p/cast/to
execute if score #left rdm matches 2.. run scoreboard players remove #left rdm 1
