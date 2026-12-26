# 타격이 닿지 않았다: 닷지로 벗어난 것이면 #res 4
scoreboard players operation #t rdm = #now cb
execute as @a[tag=player,limit=1] run scoreboard players operation #t rdm -= @s dgAt
execute if score #t rdm matches 0..13 run scoreboard players set #res rdm 4
