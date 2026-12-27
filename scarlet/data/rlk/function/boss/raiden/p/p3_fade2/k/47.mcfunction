# 패턴 52 사라지는 박자 2: 47틱
function rlk:boss/raiden/core/dist
scoreboard players set #mbQkN mb 35
scoreboard players operation #mbQkN mb += #qk opt
execute if score #mbQk mb matches 1 run scoreboard players operation #mbQkN mb += #qk opt
