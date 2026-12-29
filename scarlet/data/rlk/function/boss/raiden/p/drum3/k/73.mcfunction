# 패턴 13 북 3: 73틱
scoreboard players set #mbQkN mb -100
execute if score #qk opt matches 16.. run scoreboard players set #mbQkN mb -117
scoreboard players operation #mbQkN mb += #qk opt
execute if score #mbQk mb matches 1 run scoreboard players operation #mbQkN mb += #qk opt
