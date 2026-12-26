# 맞았다(on_hit, @s = 몸): 세워만 둔다. 평타는 맞을 때마다, 스킬은 한 번 쓸 때 한 번(#cs sk 로 안다), 듀얼 브레이커는 찰 때마다
scoreboard players add #hitn rdm 1
execute if score #basic tmp matches 1 run return run scoreboard players add #chip rdm 30
execute unless score #skillDmg tmp matches 1 run return 0
scoreboard players set #skc rdm 1
execute if score #id sk matches 3 if score #st sk matches 1 run return run scoreboard players add #chf rdm 250
execute if score #cst rdm = #cs sk run return 0
scoreboard players operation #cst rdm = #cs sk
execute if score #id sk matches 3 run return run scoreboard players add #chf rdm 400
execute if score #id sk matches 5..8 run return run scoreboard players add #chip rdm 300
scoreboard players add #chip rdm 150
