# 패턴 11 북 1: 62틱
scoreboard players set #mbQkN mb -35
execute if score #qk opt matches 16.. run scoreboard players set #mbQkN mb -109
scoreboard players operation #mbQkN mb += #qk opt
execute if score #mbQk mb matches 1 run scoreboard players operation #mbQkN mb += #qk opt
