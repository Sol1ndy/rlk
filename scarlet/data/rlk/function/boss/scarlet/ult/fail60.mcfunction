# The 60 % fail hit (ULT60_LETHAL false; position = the impact point, the dive on the player): 750 per mille
# of the player's max HP through mboss/pl_dot (no dodge, no parry, no position check: the failed judge is the hit;
# #mbDotLethal 0: it never kills), the impact effects and sound. The push (pl_dot has no knockback) is ult/fail60_push, at her
# landing point (round X).
scoreboard players set #mbDotPct mb 750
scoreboard players set #mbDotEl mb 0
scoreboard players set #mbDotLethal mb 0
function rlk:mboss/pl_dot
execute positioned ~ ~0.62 ~ run function rlk:boss/scarlet/fx/p/dive_impact {r:30}
execute positioned ~ ~0.62 ~ positioned ~ 201 ~ run function rlk:field/reeds/cut_2
execute positioned ~ ~0.1 ~ run summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_sw","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_a8","rlk_hr_swn","rlk_hr_sw_col"],billboard:"vertical",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[2f,6f,1f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/col_face","minecraft:custom_model_data":{colors:[14857471]}}}}
tag @e[type=minecraft:item_display,tag=rlk_hr_swn] remove rlk_hr_swn
execute positioned ~ ~ ~ run function rlk:boss/scarlet/fx/snd/fail_impact
