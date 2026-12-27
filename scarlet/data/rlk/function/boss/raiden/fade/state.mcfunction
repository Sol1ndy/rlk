# 판이 돌고 있지 않은 틱(@s = 몸): 순간이동, 빈손, 클립의 나머지, 다음 판
execute if score #bk rdm matches 1.. run return run function rlk:boss/raiden/ai3/blink
execute if score #stg rdm matches 1.. run scoreboard players remove #stg rdm 1
execute if score #ph rdm matches 8 run return run function rlk:boss/raiden/fade/bare
execute if score #stg rdm matches 1.. run return run function rlk:boss/raiden/fade/tail
function rlk:boss/raiden/fade/round
