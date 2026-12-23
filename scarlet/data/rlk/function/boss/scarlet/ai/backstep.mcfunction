# F1 (HR-13, lead decision 11-05): the band was empty twice in a row (@s = body): the backstep clip (12 t; ai/step
# moves her straight away from the player while nearer than 5 b), then the mid pick (#ai_bs).
scoreboard players set #ai_nn hr 0
scoreboard players set #ai_bs hr 1
scoreboard players set #ai_mv hr 6
scoreboard players set #rec hr 12
function rlk:boss/scarlet/rig/play/backstep
execute at @s rotated as @s rotated ~ 0 positioned ~ 201 ~ run function rlk:boss/scarlet/fx/p/kick_dust {r:9}
