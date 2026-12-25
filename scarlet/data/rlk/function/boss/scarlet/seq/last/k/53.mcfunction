# last: the timeline at #sq 53 (@s = the body).
posteffect remove @a[tag=player,limit=1] rlk:lens_wide
posteffect remove @a[tag=player,limit=1] rlk:air_red
posteffect remove @a[tag=player,limit=1] rlk:last_bloom
posteffect add @a[tag=player,limit=1] rlk:lens_full
posteffect add @a[tag=player,limit=1] rlk:air_red
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0.2 ^0 ^5.8 run function rlk:mboss/mv/glide {t:1}
kill @e[type=minecraft:item_display,tag=rlk_hr_sh]
kill @e[type=minecraft:item_display,tag=rlk_hr_lt]
kill @e[type=minecraft:block_display,tag=rlk_hr_lt]
function rlk:view/moon/set {x:849.36d,y:208.95d,z:2.77d,s:2.821}
execute positioned 849.36 208.95 2.77 rotated -70.77 0.00 as @e[type=minecraft:text_display,tag=rlk_fc_moon,distance=..1] run tp @s ~ ~ ~ ~ ~
execute positioned 849.36 208.95 2.77 rotated -70.77 0.00 as @e[type=minecraft:text_display,tag=rlk_fc_halo,distance=..1] run tp @s ^ ^ ^-0.2 ~ ~
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-0.64 ^1.15 ^4.22 run playsound minecraft:entity.breeze.slide hostile @a[tag=player] ~ ~ ~ 0.6 1 0.2
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-0.64 ^1.15 ^4.22 run playsound minecraft:block.grass.break hostile @a[tag=player] ~ ~ ~ 0.5 0.8 0.17
execute positioned ~ ~0.05 ~ rotated as @s rotated ~ 0 run function rlk:boss/scarlet/fx/p/kick_dust {r:9}
