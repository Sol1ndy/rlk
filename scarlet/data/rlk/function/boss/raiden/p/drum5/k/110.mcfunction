# 패턴 15 북 5: 110틱
scoreboard players set #mbQkN mb -110
execute if score #qk opt matches 16.. run scoreboard players set #mbQkN mb -138
scoreboard players operation #mbQkN mb += #qk opt
execute if score #mbQk mb matches 1 run scoreboard players operation #mbQkN mb += #qk opt
