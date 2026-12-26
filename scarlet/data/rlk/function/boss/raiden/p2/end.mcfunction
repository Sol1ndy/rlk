# 패턴이 빈틈 없이 끝까지 갔다(@s = 몸): 짧게 쉰다
function rlk:boss/raiden/core/pat/off
execute store result score #rec rdm run random value 8..14
scoreboard players set #stg rdm 0
scoreboard players set #mv rdm -1
