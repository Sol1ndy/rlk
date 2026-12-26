# 패턴 14 북 4: 58틱
scoreboard players set #mbQkN mb -65
scoreboard players operation #mbQkN mb += #qk opt
execute if score #mbQk mb matches 1 run scoreboard players operation #mbQkN mb += #qk opt
