# KCUT cancel (any executor; idempotent): its hazards and markers, the body glide, the
# body back on the floor when airborne, the stance.
kill @e[tag=rlk_hr_p_kcut]
execute as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1,tag=rlk_mb_mv] run function rlk:mboss/mv/stop
execute as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] run function rlk:boss/scarlet/rig/look/blade/edge
function rlk:view/post/cut_off
execute as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] if score @s hrRigForm matches 1.. unless entity @s[tag=rlk_hr_ghost] run function rlk:boss/scarlet/rig/look/form/normal
