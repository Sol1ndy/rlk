# One step of the move #ai_mv (@s = body; the recovery, a pattern's kept tail): walk / glide in (stop at 3 b), the far
# fallback's glide, strafe left / right, the backstep (straight away from the player while nearer than 5 b,
# its first 10 t); every step mv/ok-checked.
execute if score #ai_mv hr matches 1 at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ unless entity @s[distance=..3] run function rlk:mboss/mv/toward {d:0.12}
execute if score #ai_mv hr matches 5 at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ unless entity @s[distance=..3] run function rlk:mboss/mv/toward {d:0.18}
execute if score #ai_mv hr matches 4 at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ unless entity @s[distance=..8] run function rlk:mboss/mv/toward {d:0.3}
execute if score #ai_mv hr matches 4 at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ if entity @s[distance=..8] run scoreboard players set #rec hr 0
execute if score #ai_mv hr matches 7 at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ unless entity @s[distance=..4] run function rlk:mboss/mv/toward {d:0.3}
execute if score #ai_mv hr matches 7 at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ if entity @s[distance=..4] run scoreboard players set #rec hr 0
execute if score #ai_mv hr matches 1 at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ if entity @s[distance=..3] run function rlk:boss/scarlet/ai/walk_end
execute if score #ai_mv hr matches 2..3 run return run function rlk:boss/scarlet/ai/strafe
execute if score #ai_mv hr matches 6 if score #rec hr matches 2.. at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ if entity @s[distance=..5] at @s facing entity @e[tag=rlk_body,limit=1] feet rotated ~180 0 positioned ^ ^ ^0.3 if function rlk:mboss/mv/ok run tp @s ~ ~ ~
