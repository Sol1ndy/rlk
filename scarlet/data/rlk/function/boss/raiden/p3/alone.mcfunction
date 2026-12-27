# 장면 없이 3페이즈로(@s = 몸): 다섯 손의 리그를 세우고 바로 싸움으로
function rlk:boss/raiden/rig3/init
execute at @s run function rlk:boss/raiden/rig3/spawn
scoreboard players set #ph rdm 5
function rlk:boss/raiden/p3/begin
execute at @s run function rlk:boss/raiden/rig3/tick
