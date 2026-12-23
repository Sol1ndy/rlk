# One step of a strafe (@s = body, #ai_mv 2 left / 3 right): across, else slantwise; blocked, the
# other way round them (ai/strafe_back).
execute if score #ai_mv hr matches 2 at @s rotated as @s rotated ~-90 0 positioned ^ ^ ^0.12 if function rlk:mboss/mv/ok run return run tp @s ~ ~ ~
execute if score #ai_mv hr matches 2 at @s rotated as @s rotated ~-70 0 positioned ^ ^ ^0.12 if function rlk:mboss/mv/ok run return run tp @s ~ ~ ~
execute if score #ai_mv hr matches 2 at @s rotated as @s rotated ~-110 0 positioned ^ ^ ^0.12 if function rlk:mboss/mv/ok run return run tp @s ~ ~ ~
execute if score #ai_mv hr matches 2 at @s rotated as @s rotated ~-45 0 positioned ^ ^ ^0.12 if function rlk:mboss/mv/ok run return run tp @s ~ ~ ~
execute if score #ai_mv hr matches 2 at @s rotated as @s rotated ~-135 0 positioned ^ ^ ^0.12 if function rlk:mboss/mv/ok run return run tp @s ~ ~ ~
execute if score #ai_mv hr matches 3 at @s rotated as @s rotated ~90 0 positioned ^ ^ ^0.12 if function rlk:mboss/mv/ok run return run tp @s ~ ~ ~
execute if score #ai_mv hr matches 3 at @s rotated as @s rotated ~70 0 positioned ^ ^ ^0.12 if function rlk:mboss/mv/ok run return run tp @s ~ ~ ~
execute if score #ai_mv hr matches 3 at @s rotated as @s rotated ~110 0 positioned ^ ^ ^0.12 if function rlk:mboss/mv/ok run return run tp @s ~ ~ ~
execute if score #ai_mv hr matches 3 at @s rotated as @s rotated ~45 0 positioned ^ ^ ^0.12 if function rlk:mboss/mv/ok run return run tp @s ~ ~ ~
execute if score #ai_mv hr matches 3 at @s rotated as @s rotated ~135 0 positioned ^ ^ ^0.12 if function rlk:mboss/mv/ok run return run tp @s ~ ~ ~
function rlk:boss/scarlet/ai/strafe_back
