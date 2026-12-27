# 패턴 34 던지고 따라가기: 45틱
execute at @s rotated as @s rotated ~ 0 positioned ^-1.68 ^1.25 ^0.42 facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 0 run summon minecraft:marker ~ ~ ~ {Tags:["rlk_rd_p","rlk_rd_fl","rlk_room","rlk_mb_aux"]}
execute at @s rotated as @s rotated ~ 0 positioned ^-1.68 ^1.25 ^0.42 facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 0 run tp @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1] ~ ~ ~ ~ ~
execute at @s rotated as @s rotated ~ 0 positioned ^-1.68 ^1.25 ^0.42 facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 0 run function rlk:boss/raiden/fx/p3/thrown
execute at @s rotated as @s rotated ~ 0 positioned ^-1.68 ^1.25 ^0.42 run function rlk:boss/raiden/fx/snd/p3/throw
execute at @s rotated as @s rotated ~ 0 positioned ^-1.68 ^1.25 ^0.42 run function rlk:boss/raiden/fx/snd/p3/fly
scoreboard players set #fly rdm 5
function rlk:boss/raiden/rig3/volt/v_h/off
function rlk:boss/raiden/rig3/volt/v_b/off
