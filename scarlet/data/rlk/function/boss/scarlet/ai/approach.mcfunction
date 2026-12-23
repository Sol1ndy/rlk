# The far fallback (FAR_RULE glide + A3S): glide in (A3_GLIDE b/t) until within 8 b, then A3S (#ai_nx).
scoreboard players set #ai_mv hr 4
scoreboard players set #rec hr 40
execute unless score @s hrRigC matches 3 run function rlk:boss/scarlet/rig/play/glide
