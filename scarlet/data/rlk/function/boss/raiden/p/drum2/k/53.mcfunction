# 패턴 12 북 2: 53틱
scoreboard players set #mbQkN mb -65
scoreboard players operation #mbQkN mb += #qk opt
execute if score #mbQk mb matches 1 run scoreboard players operation #mbQkN mb += #qk opt
