# MX retreat tick (@s = the body): the clock is held at 0; at its end the pattern starts from its tick 0, with all that tick 0
# opens (the clip and, 12-22f, the light on her blade: it was left out after a retreat), and without a second look at the distance.
scoreboard players set #pt hr 0
scoreboard players remove #mx_pre hr 1
function rlk:mboss/mv/face
execute if score #mx_pre hr matches 1.. run return 0
scoreboard players set #mx_pre hr -1
function rlk:boss/scarlet/p/mx/start
