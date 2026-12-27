# 엇박: 싸움에서 처음은 언제나 둘째(b), 그 뒤로는 셋 가운데 방금 것(#hdl)을 뺀 둘에서 하나. 35 % 아래에서는 두 번 벤다
scoreboard players set #t rdm 2
execute if score #hdn rdm matches 1.. store result score #t rdm run random value 1..2
execute if score #hdn rdm matches 1.. run scoreboard players operation #t rdm += #hdl rdm
execute if score #t rdm matches 4.. run scoreboard players remove #t rdm 3
execute if score #t rdm matches 1 run scoreboard players set #nx rdm 36
execute if score #t rdm matches 2 run scoreboard players set #nx rdm 41
execute if score #t rdm matches 3 run scoreboard players set #nx rdm 42
execute if score #fvn rdm matches 1.. if score #t rdm matches 1 run scoreboard players set #nx rdm 43
execute if score #fvn rdm matches 1.. if score #t rdm matches 2 run scoreboard players set #nx rdm 46
execute if score #fvn rdm matches 1.. if score #t rdm matches 3 run scoreboard players set #nx rdm 47
