# 패턴 49 소용돌이로 던진 칼 (반대로): 13틱
execute at @s rotated as @s rotated ~ 0 positioned ^-1.7 ^1.53 ^0.4 rotated ~-9 -33 run summon minecraft:marker ~ ~ ~ {Tags:["rlk_rd_p","rlk_rd_fl","rlk_room","rlk_mb_aux"]}
execute at @s rotated as @s rotated ~ 0 positioned ^-1.7 ^1.53 ^0.4 rotated ~-9 -33 run tp @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1] ~ ~ ~ ~ ~
execute at @s rotated as @s rotated ~ 0 positioned ^-1.7 ^1.53 ^0.4 rotated ~-9 -33 run function rlk:boss/raiden/fx/p3/thrown
execute at @s rotated as @s rotated ~ 0 positioned ^-1.7 ^1.53 ^0.4 run function rlk:boss/raiden/fx/snd/p3/throw
function rlk:boss/raiden/rig3/volt/v_h/off
function rlk:boss/raiden/rig3/volt/v_b/off
