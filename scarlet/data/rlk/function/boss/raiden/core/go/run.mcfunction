# 끌고 달려오는 틱(@s = 몸): 남은 길을 남은 틱으로 나눠 달린다. 한 틱에 0.4칸까지
function rlk:boss/raiden/core/dist
execute if score #d rdm matches 221.. run function rlk:boss/raiden/core/go/run_go
execute if score #left rdm matches 2.. run scoreboard players remove #left rdm 1
