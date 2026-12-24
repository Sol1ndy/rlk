# A10 cancel (any executor; idempotent): its hazards and markers, the body glide, the
# body back on the floor when airborne, the stance.
kill @e[tag=rlk_hr_p_a10]
execute as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1,tag=rlk_mb_mv] run function rlk:mboss/mv/stop
function rlk:view/post/fov_off
execute as @a[tag=player,limit=1] run function rlk:view/post/yellow_off
execute as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] at @s run function rlk:boss/scarlet/core/ground
execute as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] if score @s hrRigForm matches 1.. unless entity @s[tag=rlk_hr_ghost] run function rlk:boss/scarlet/rig/look/form/normal
