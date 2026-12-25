# CS0 intro (hr_design §3.1): 17 shots, lines 1-11; seated with the cup and the bottle, the walk, the leap; intro_end: line 11, the draw, the stance.
# 건너뛴 장면이 서는 틱 (@s = 보스의 몸): #sq 1435 의 모습을 한 번에 세운다. 그 뒤는 여느 때의 끝과 같다.
function rlk:boss/scarlet/seq/lib/landed
scoreboard players set #sq hr 1435
stopsound @a[tag=player] * minecraft:item.elytra.flying
kill @e[type=minecraft:item_display,tag=rlk_hr_sqp]
kill @e[type=minecraft:text_display,tag=rlk_hr_in]
execute as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] run function rlk:boss/scarlet/rig/m/bright
execute as @e[type=minecraft:item_display,tag=rlk_cine_part] run data merge entity @s {brightness:{sky:15,block:13}}
function rlk:field/cards/moon_normal
execute positioned 884.0 201 5.0 run kill @e[type=minecraft:item_display,tag=rlk_hr_deco,distance=..1]
function rlk:boss/scarlet/rig/look/props/none
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^6.5 run tp @s ~ ~ ~
execute rotated as @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run rotate @s ~180 0
execute unless score #mbMusPh mb matches 1 run function rlk:mboss/music/set {ph:1}
execute at @s rotated as @s rotated ~ 0 run function rlk:boss/scarlet/rig/follow_now
function rlk:boss/scarlet/rig/play/intro_end
scoreboard players set @s hrRigT 144
data merge entity 524c4b4d-4852-4400-8000-000000000000 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.73973f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:150}
data merge entity 524c4b4d-4852-4400-8000-000000000001 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.92723f,0f],left_rotation:[0.03485f,-0.0523f,0.00183f,0.99802f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:150}
data merge entity 524c4b4d-4852-4400-8000-000000000002 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.0041f,1.48836f,0.03902f],left_rotation:[0.06962f,-0.01732f,0.00365f,0.99742f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:150}
data merge entity 524c4b4d-4852-4400-8000-000000000003 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.0041f,1.48836f,0.03902f],left_rotation:[0.06962f,-0.01732f,0.00365f,0.99742f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:150}
data merge entity 524c4b4d-4852-4400-8000-000000000004 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000005 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000006 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000007 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000008 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.34506f,1.36367f,-0.00558f],left_rotation:[0.17247f,0.20752f,-0.12407f,0.95488f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:150}
data merge entity 524c4b4d-4852-4400-8000-000000000009 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.42219f,1.13623f,-0.07505f],left_rotation:[-0.10537f,0.23418f,-0.06013f,0.96459f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:150}
data merge entity 524c4b4d-4852-4400-8000-00000000000a {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.33868f,1.36367f,0.06628f],left_rotation:[0.07432f,-0.3481f,0.04066f,0.93362f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:150}
data merge entity 524c4b4d-4852-4400-8000-00000000000b {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.3706f,1.11725f,0.03866f],left_rotation:[-0.48455f,-0.3064f,-0.17015f,0.80149f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:150}
data merge entity 524c4b4d-4852-4400-8000-00000000000c {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.125f,0.73973f,0f],left_rotation:[-0.23198f,-0.05256f,-0.03663f,0.97061f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:150}
data merge entity 524c4b4d-4852-4400-8000-00000000000d {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.16081f,0.4061f,0.16743f],left_rotation:[0.31364f,-0.06396f,-0.00348f,0.94738f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:150}
data merge entity 524c4b4d-4852-4400-8000-00000000000e {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.125f,0.73973f,0f],left_rotation:[-0.2657f,0.05621f,0.02062f,0.96219f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:150}
data merge entity 524c4b4d-4852-4400-8000-00000000000f {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.15109f,0.418f,0.19087f],left_rotation:[0.14674f,0.05975f,-0.00391f,0.98736f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:150}
data merge entity 524c4b4d-4852-4400-8000-000000000010 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000011 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000012 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000013 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000014 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.26f,0.82973f,0.1f],left_rotation:[-0.04366f,-0.00507f,0.11526f,0.99236f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:150}
data merge entity 524c4b4d-4852-4400-8000-000000000015 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.00933f,2.02311f,0.11395f],left_rotation:[0.06962f,-0.01732f,0.00365f,0.99742f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:150}
data merge entity 524c4b4d-4852-4400-8000-000000000016 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.00913f,2.00287f,0.11113f],left_rotation:[0.03823f,-0.01745f,0.0031f,0.99911f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:150}
data merge entity 524c4b4d-4852-4400-8000-000000000017 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.17477f,0.95482f,0.26982f],left_rotation:[-0.82103f,0.1608f,-0.28302f,-0.46898f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:150}
data merge entity 524c4b4d-4852-4400-8000-000000000018 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.17477f,0.95482f,0.26982f],left_rotation:[-0.82103f,0.1608f,-0.28302f,-0.46898f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:150}
data merge entity 524c4b4d-4852-4400-8000-000000000019 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.25f,0.92973f,0.18f],left_rotation:[-0.83005f,0.09202f,0.14387f,0.53089f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:150}
data merge entity 524c4b4d-4852-4400-8000-00000000001a {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.25f,0.86466f,0.23719f],left_rotation:[-0.75501f,0.23901f,0.3737f,0.4829f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-00000000001b {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.44676f,1.53282f,0.67128f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:3}
data merge entity 524c4b4d-4852-4400-8000-00000000001c {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.47166f,0.28908f,0.26011f],left_rotation:[-0.12963f,-0.32948f,0.03564f,0.93454f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:3}
function rlk:boss/scarlet/rig/m/forearm_l/grip
function rlk:boss/scarlet/rig/m/forearm_r/open
function rlk:boss/scarlet/rig/m/face/calm
scoreboard players set @s hrRigHat 0
scoreboard players set @s hrRigSw 0
scoreboard players set @s hrRigSc 1
scoreboard players set @s hrRigCu 0
scoreboard players set @s hrRigBo 0
execute as @a[tag=player,limit=1] unless entity @s[tag=rlk_body] at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run function rlk:char/cine/spawn
function rlk:char/cine/play {clip:"cs0"}
scoreboard players set #cavT cine 1440
execute as @a[tag=player,limit=1] run function rlk:char/cine/tick
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["rlk_room","rlk_mb_aux","rlk_hr_sqh"]}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run tp @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] ^0 ^2.419 ^-3.483 facing ^0 ^1.439 ^6.469
execute at @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] rotated as @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] run function rlk:mboss/cam/spawn_at {id:1}
kill @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1]
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["rlk_room","rlk_mb_aux","rlk_hr_sqh"]}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run tp @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] ^0 ^2.419 ^-3.483 facing ^0 ^1.439 ^6.469
execute at @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] rotated as @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] run function rlk:mboss/cam/spawn_at {id:2}
kill @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1]
scoreboard players set #mbCamId mb 1
data merge entity @e[type=minecraft:item_display,tag=rlk_mb_cam1,limit=1] {teleport_duration:4}
posteffect add @a[tag=player,limit=1] rlk:cs0
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run function rlk:mboss/cam/still {s:0}
execute as @e[type=minecraft:item_display,tag=rlk_hr_part] run data merge entity @s {teleport_duration:1}
execute as @e[type=minecraft:item_display,tag=rlk_cine_part] run data merge entity @s {teleport_duration:1}
