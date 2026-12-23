# A strafe that is blocked on its side: the other side, with its clip; hemmed in, she stands (#ai_mv 0).
scoreboard players set #t hr 5
scoreboard players operation #t hr -= #ai_mv hr
scoreboard players set #ai_mv hr 0
execute if score #t hr matches 2 at @s rotated as @s rotated ~-90 0 positioned ^ ^ ^0.12 if function rlk:mboss/mv/ok run scoreboard players set #ai_mv hr 2
execute if score #t hr matches 2 at @s rotated as @s rotated ~-70 0 positioned ^ ^ ^0.12 if function rlk:mboss/mv/ok run scoreboard players set #ai_mv hr 2
execute if score #t hr matches 2 at @s rotated as @s rotated ~-110 0 positioned ^ ^ ^0.12 if function rlk:mboss/mv/ok run scoreboard players set #ai_mv hr 2
execute if score #t hr matches 2 at @s rotated as @s rotated ~-45 0 positioned ^ ^ ^0.12 if function rlk:mboss/mv/ok run scoreboard players set #ai_mv hr 2
execute if score #t hr matches 2 at @s rotated as @s rotated ~-135 0 positioned ^ ^ ^0.12 if function rlk:mboss/mv/ok run scoreboard players set #ai_mv hr 2
execute if score #t hr matches 3 at @s rotated as @s rotated ~90 0 positioned ^ ^ ^0.12 if function rlk:mboss/mv/ok run scoreboard players set #ai_mv hr 3
execute if score #t hr matches 3 at @s rotated as @s rotated ~70 0 positioned ^ ^ ^0.12 if function rlk:mboss/mv/ok run scoreboard players set #ai_mv hr 3
execute if score #t hr matches 3 at @s rotated as @s rotated ~110 0 positioned ^ ^ ^0.12 if function rlk:mboss/mv/ok run scoreboard players set #ai_mv hr 3
execute if score #t hr matches 3 at @s rotated as @s rotated ~45 0 positioned ^ ^ ^0.12 if function rlk:mboss/mv/ok run scoreboard players set #ai_mv hr 3
execute if score #t hr matches 3 at @s rotated as @s rotated ~135 0 positioned ^ ^ ^0.12 if function rlk:mboss/mv/ok run scoreboard players set #ai_mv hr 3
function rlk:boss/scarlet/ai/play_move
