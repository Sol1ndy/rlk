# 패턴 12 북 2: 43틱
function rlk:boss/raiden/drum/free
scoreboard players set #mbQkN mb -65
scoreboard players operation #mbQkN mb += #qk opt
execute if score #mbQk mb matches 1 run scoreboard players operation #mbQkN mb += #qk opt
function rlk:boss/raiden/rig2/volt/v_g/low
