# Q pattern tick 105
execute if score #q_hit hr matches 1 at @s rotated as @s rotated ~ 0 positioned ~ 201 ~ run function rlk:boss/scarlet/fx/p/kick_dust {r:10}
execute if score #q_hit hr matches 1 run function rlk:boss/scarlet/ai/tail
execute if score #q_hit hr matches 1 run kill @e[type=minecraft:item_display,tag=rlk_hr_tr_q1_92]
