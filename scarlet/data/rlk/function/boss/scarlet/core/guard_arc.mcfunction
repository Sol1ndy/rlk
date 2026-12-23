# @s = the body in a leap (mboss/mv/leap: the arc of mbMvH): the arc is kept; its end (mbMvX1 / Z1) inside 1.6 b of the
# avatar on the floor plane moves straight away from the avatar to 1.7 b (when mv/ok passes there).
kill @e[type=minecraft:marker,tag=rlk_hr_bxn]
execute positioned ~ 201 ~ run summon minecraft:marker ~ ~ ~ {Tags:["rlk_hr_bxn","rlk_room","rlk_mb_aux"]}
execute store result entity @e[type=minecraft:marker,tag=rlk_hr_bxn,limit=1] Pos[0] double 0.001 run scoreboard players get @s mbMvX1
execute store result entity @e[type=minecraft:marker,tag=rlk_hr_bxn,limit=1] Pos[2] double 0.001 run scoreboard players get @s mbMvZ1
kill @e[type=minecraft:marker,tag=rlk_hr_bxa]
execute at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ run summon minecraft:marker ~ ~ ~ {Tags:["rlk_hr_bxa","rlk_room","rlk_mb_aux"]}
execute at @e[type=minecraft:marker,tag=rlk_hr_bxn,limit=1] if entity @e[type=minecraft:marker,tag=rlk_hr_bxa,distance=..1.6] run function rlk:boss/scarlet/core/guard_end
kill @e[type=minecraft:marker,tag=rlk_hr_bxn,limit=1]
kill @e[type=minecraft:marker,tag=rlk_hr_bxa]
