# RINGS pattern tick 2
function rlk:mboss/mv/turn {max:10}
execute at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ unless entity @s[distance=..2.4] run function rlk:mboss/mv/step {d:0.3}
