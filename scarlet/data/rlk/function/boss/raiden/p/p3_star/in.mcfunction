# 발을 떼는 틱(@s = 몸): 아바타가 7.9칸보다 멀어졌으면 이 창이 끝날 때까지 7.5칸으로 다가선다
function rlk:boss/raiden/core/dist
execute if score #d rdm matches 791.. run scoreboard players set #to rdm 750
execute if score #to rdm matches 750 if score #d rdm matches 751.. run function rlk:boss/raiden/p/p3_star/to
execute if score #left rdm matches 2.. run scoreboard players remove #left rdm 1
