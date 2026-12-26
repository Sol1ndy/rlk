# 하던 것을 모두 놓는다(@s = 몸): 돌던 고리는 한 칸 돈 것으로 친다
function rlk:boss/raiden/core/pat/cut
execute if score #dst rdm matches 5 run function rlk:boss/raiden/drum/click
scoreboard players set #opn rdm 0
scoreboard players set #rec rdm 0
scoreboard players set #stg rdm 0
scoreboard players set #nx rdm 0
scoreboard players set #gv rdm 0
scoreboard players set #skc rdm 0
scoreboard players set #hitn rdm 0
scoreboard players set #chip rdm 0
scoreboard players set #chf rdm 0
scoreboard players set #mv rdm -1
