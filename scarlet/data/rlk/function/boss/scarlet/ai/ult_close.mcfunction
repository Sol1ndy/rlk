# HA-09: the gauge is full and the player in the mid band (@s = body): she glides in (A3_GLIDE speed) until
# 4 b from them, at most 40 t; the next decision starts the rings (core/ult_go).
scoreboard players set #ai_uc hr 1
scoreboard players set #ai_mv hr 7
scoreboard players set #rec hr 40
execute unless score @s hrRigC matches 3 run function rlk:boss/scarlet/rig/play/glide
