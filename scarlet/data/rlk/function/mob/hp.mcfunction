# 몹의 체력을 직접 지정 (@s = 몹). 사용: execute as <몹> run function rlk:mob/hp {hp:5000}   — 1024 를 넘어도 됨. 가득 채움
$scoreboard players set @s mhp0 $(hp)
scoreboard players operation @s mhpM = @s mhp0
scoreboard players operation @s mhpC = @s mhp0
function rlk:mob/vhp_pin
