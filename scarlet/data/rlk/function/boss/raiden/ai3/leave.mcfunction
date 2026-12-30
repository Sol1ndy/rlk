# 패턴이 끝났거나 빈틈이 끝난 틱(@s = 몸): 번개로 물러날지 정한다. 바로 앞에 물러났으면, 싸움의 첫 패턴 뒤면, 바닥에 닿았으면, 이미 멀면 물러나지 않는다
execute if score #ow rdm matches 1 run return run scoreboard players set #ow rdm 0
execute if score #lock rdm matches 1 run return 0
execute if score #sq rdm matches ..1 run return 0
execute if score #due rdm matches 1.. run return 0
function rlk:boss/raiden/core/dist
execute if score #d rdm matches 601.. run return 0
execute store result score #r rdm run random value 1..100
execute if score #last rdm matches 31 run scoreboard players remove #r rdm 40
execute if score #last rdm matches 32 run scoreboard players remove #r rdm 40
execute if score #last rdm matches 33 run scoreboard players remove #r rdm 30
execute if score #last rdm matches 34 run scoreboard players remove #r rdm 25
execute if score #last rdm matches 48 run scoreboard players remove #r rdm 25
execute if score #last rdm matches 49 run scoreboard players remove #r rdm 25
execute if score #last rdm matches 36 run scoreboard players remove #r rdm 35
execute if score #last rdm matches 41 run scoreboard players remove #r rdm 35
execute if score #last rdm matches 42 run scoreboard players remove #r rdm 35
execute if score #last rdm matches 43 run scoreboard players remove #r rdm 35
execute if score #last rdm matches 46 run scoreboard players remove #r rdm 35
execute if score #last rdm matches 47 run scoreboard players remove #r rdm 35
execute if score #last rdm matches 37 run scoreboard players remove #r rdm 40
# 뽑은 수에서 그 패턴의 확률(%)을 뺐다: 0 이하면 물러난다. 확률이 없는 패턴에서는 1 이상 그대로다
execute if score #r rdm matches ..0 run function rlk:boss/raiden/ai3/out
