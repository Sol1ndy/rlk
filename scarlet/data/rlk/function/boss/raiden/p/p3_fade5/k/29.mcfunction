# 패턴 55 사라지는 박자 5: 29틱
scoreboard players set #mbQkN mb 35
scoreboard players operation #mbQkN mb += #qk opt
execute if score #mbQk mb matches 1 run scoreboard players operation #mbQkN mb += #qk opt
