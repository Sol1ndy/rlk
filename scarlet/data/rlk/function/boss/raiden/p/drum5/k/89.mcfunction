# 패턴 15 북 5: 89틱
scoreboard players set #mbQkN mb -65
scoreboard players operation #mbQkN mb += #qk opt
execute if score #mbQk mb matches 1 run scoreboard players operation #mbQkN mb += #qk opt
