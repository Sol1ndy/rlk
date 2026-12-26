# 이 틱에 때려서 깎은 양을 지금 북에서 뺀다(@s = 몸): #chip 은 북 하나에서 500까지, #chf 는 한도 없이. 다섯째 북 뒤에는 셀 북이 없다
execute if score #dk rdm matches 5.. run return 0
scoreboard players set #t rdm 500
scoreboard players operation #t rdm -= #dch rdm
scoreboard players operation #chip rdm < #t rdm
scoreboard players operation #dch rdm += #chip rdm
scoreboard players operation #dp rdm += #chip rdm
scoreboard players operation #dp rdm += #chf rdm
scoreboard players set #chip rdm 0
scoreboard players set #chf rdm 0
# 고리가 도는 동안(#dst 5) 맞은 것은 올라오는 북의 몫이다. 아직 걸리지 않은 북은 터질 수 없다: 999 에서 멎는다
execute if score #dst rdm matches 5 if score #dp rdm matches 1000.. run scoreboard players set #dp rdm 999
function rlk:boss/raiden/drum/torn
