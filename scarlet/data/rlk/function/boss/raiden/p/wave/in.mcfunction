# 발을 떼는 틱(@s = 몸): 아바타가 9.5칸보다 멀어졌으면 이 창이 끝날 때까지 8.5칸으로 다가선다
function rlk:boss/raiden/core/dist
execute if score #d rdm matches 951.. run scoreboard players set #to rdm 850
execute if score #to rdm matches 850 if score #d rdm matches 851.. run function rlk:boss/raiden/p/wave/to
execute if score #left rdm matches 2.. run scoreboard players remove #left rdm 1
