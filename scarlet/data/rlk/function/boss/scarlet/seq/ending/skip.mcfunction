# The ending (hr_design §3.5): the low cut, the clashes, the run, the fight in the air, the landing, the sheathe, lines 17-23, the hat tip; H at its end, held, while she goes with the petals and the lens comes home (api.END_TAIL; no coda in scarlet/).
# 건너뛴 장면이 서는 틱 (@s = 보스의 몸): #sq 1383 의 모습을 한 번에 세운다. 그 뒤는 여느 때의 끝과 같다.
function rlk:boss/scarlet/seq/lib/landed
scoreboard players set #sq hr 1383
kill @e[type=minecraft:item_display,tag=rlk_hr_sqp]
kill @e[type=minecraft:block_display,tag=rlk_hr_clod]
function rlk:boss/scarlet/seq/ending/m/stage2
function rlk:boss/scarlet/rig/look/blade/off
execute at @e[type=minecraft:marker,tag=rlk_hr_stage2,limit=1] positioned ^0 ^0 ^4.5 run tp @s ~ ~ ~
execute rotated as @e[type=minecraft:marker,tag=rlk_hr_stage2,limit=1] run rotate @s ~180 0
scoreboard players operation #mbT mb = #sq hr
execute unless score #mbMusPh mb matches 3 run function rlk:mboss/music/set {ph:3}
execute at @s rotated as @s rotated ~ 0 run function rlk:boss/scarlet/rig/follow_now
function rlk:boss/scarlet/rig/play/ending
scoreboard players set @s hrRigT 1382
data merge entity 524c4b4d-4852-4400-8000-000000000000 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.72629f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:1348}
data merge entity 524c4b4d-4852-4400-8000-000000000001 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.91379f,0f],left_rotation:[0.08368f,0f,0f,0.99649f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:1372}
data merge entity 524c4b4d-4852-4400-8000-000000000002 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,1.46841f,0.09381f],left_rotation:[0.29657f,-0.02196f,-0.03224f,0.95421f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:1372}
data merge entity 524c4b4d-4852-4400-8000-000000000003 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,1.46841f,0.09381f],left_rotation:[0.29657f,-0.02196f,-0.03224f,0.95421f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:1372}
data merge entity 524c4b4d-4852-4400-8000-000000000004 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000005 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000006 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000007 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000008 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.34375f,1.34516f,0.07296f],left_rotation:[0.19454f,0.35454f,-0.2015f,0.89211f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:1372}
data merge entity 524c4b4d-4852-4400-8000-000000000009 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.46812f,1.13439f,0.02191f],left_rotation:[-0.12567f,0.40232f,-0.0666f,0.90438f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:1372}
data merge entity 524c4b4d-4852-4400-8000-00000000000a {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.34375f,1.34516f,0.07296f],left_rotation:[-0.64822f,-0.11175f,0.68345f,0.31659f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:1372}
data merge entity 524c4b4d-4852-4400-8000-00000000000b {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.41572f,1.5388f,0.21376f],left_rotation:[-0.67691f,-0.18031f,0.66864f,0.2494f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:1372}
data merge entity 524c4b4d-4852-4400-8000-00000000000c {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.125f,0.72629f,0f],left_rotation:[-0.26581f,-0.05755f,-0.0158f,0.96218f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:1310}
data merge entity 524c4b4d-4852-4400-8000-00000000000d {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.14787f,0.40447f,0.19114f],left_rotation:[0.29217f,-0.05704f,0.01756f,0.9545f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:1310}
data merge entity 524c4b4d-4852-4400-8000-00000000000e {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.125f,0.72629f,0f],left_rotation:[-0.28734f,0.05837f,0.01312f,0.95596f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:1372}
data merge entity 524c4b4d-4852-4400-8000-00000000000f {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.14699f,0.41334f,0.20544f],left_rotation:[0.24725f,0.05677f,-0.01888f,0.9671f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:1310}
data merge entity 524c4b4d-4852-4400-8000-000000000010 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000011 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000012 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000013 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000014 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.26f,0.81629f,0.1f],left_rotation:[-0.04359f,-0.00505f,0.11507f,0.99239f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:1372}
data merge entity 524c4b4d-4852-4400-8000-000000000015 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.0291f,1.96162f,0.43424f],left_rotation:[0.36015f,-0.04009f,0.03729f,0.93129f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:1370}
data merge entity 524c4b4d-4852-4400-8000-000000000016 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.03992f,1.87308f,0.3738f],left_rotation:[0.20096f,-0.04713f,0.02929f,0.97803f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:1372}
data merge entity 524c4b4d-4852-4400-8000-000000000017 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.07634f,1.078f,0.33209f],left_rotation:[0f,0f,0.84339f,0.5373f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000018 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.07634f,1.078f,0.33209f],left_rotation:[0f,0f,0.84339f,0.5373f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000019 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.45321f,0.86711f,-0.0349f],left_rotation:[0.09072f,0.54191f,0.82406f,0.13795f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:1372}
data merge entity 524c4b4d-4852-4400-8000-00000000001a {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.45321f,0.86711f,-0.0349f],left_rotation:[0.09072f,0.54191f,0.82406f,0.13795f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:1372}
data merge entity 524c4b4d-4852-4400-8000-00000000001b {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.51741f,0.52479f,0.53623f],left_rotation:[0f,0.12187f,0f,0.99255f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:3}
data merge entity 524c4b4d-4852-4400-8000-00000000001c {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.37654f,0.46454f,-0.064f],left_rotation:[-0.13348f,-0.06949f,-0.02926f,0.98818f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:3}
function rlk:boss/scarlet/rig/m/forearm_l/brim
function rlk:boss/scarlet/rig/m/forearm_r/grip
function rlk:boss/scarlet/rig/m/face/smile
scoreboard players set @s hrRigHat 0
scoreboard players set @s hrRigSw 1
scoreboard players set @s hrRigSc 0
scoreboard players set @s hrRigCu 0
scoreboard players set @s hrRigBo 0
execute as @a[tag=player,limit=1] unless entity @s[tag=rlk_body] at @e[type=minecraft:marker,tag=rlk_hr_stage2,limit=1] run function rlk:char/cine/spawn
function rlk:char/cine/play {clip:"ending"}
scoreboard players set #cavT cine 1372
execute as @a[tag=player,limit=1] run function rlk:char/cine/tick
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["rlk_room","rlk_mb_aux","rlk_hr_sqh"]}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage2,limit=1] run tp @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] ^0 ^2.419 ^-3.483 facing ^0 ^1.439 ^6.469
execute at @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] rotated as @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] run function rlk:mboss/cam/spawn_at {id:1}
kill @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1]
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["rlk_room","rlk_mb_aux","rlk_hr_sqh"]}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage2,limit=1] run tp @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] ^0 ^2.419 ^-3.483 facing ^0 ^1.439 ^6.469
execute at @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] rotated as @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] run function rlk:mboss/cam/spawn_at {id:2}
kill @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1]
scoreboard players set #mbCamId mb 1
data merge entity @e[type=minecraft:item_display,tag=rlk_mb_cam1,limit=1] {teleport_duration:4}
posteffect add @a[tag=player,limit=1] rlk:air_red
function rlk:field/reeds/grow
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^4.6 run function rlk:field/reeds/mow
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^1.6 run function rlk:field/reeds/mow
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^-1.5 run function rlk:field/reeds/mow
execute at @e[type=minecraft:marker,tag=rlk_hr_stage2,limit=1] run function rlk:mboss/cam/still {s:1}
function rlk:boss/scarlet/rig/look/form/gone
execute as @e[type=minecraft:item_display,tag=rlk_hr_part] run data merge entity @s {teleport_duration:1}
execute as @e[type=minecraft:item_display,tag=rlk_cine_part] run data merge entity @s {teleport_duration:1}
