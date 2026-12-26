# 발을 떼는 틱(@s = 몸): 아바타가 7.6칸보다 멀어졌으면 이 창이 끝날 때까지 6.5칸으로 다가선다
function rlk:boss/raiden/core/dist
execute if score #d rdm matches 761.. run scoreboard players set #to rdm 650
execute if score #to rdm matches 650 if score #d rdm matches 651.. run function rlk:boss/raiden/p/pass/to
execute if score #left rdm matches 2.. run scoreboard players remove #left rdm 1
