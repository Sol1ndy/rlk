# The ending (hr_design §3.5): the low cut, the clashes, the run, the fight in the air, the landing, the sheathe, lines 17-23, the hat tip; H at its end, held, and the black over it; the hand-back under the black (api.END_TAIL; no coda in scarlet/).
# 건너뛴 장면이 서는 틱 (@s = 보스의 몸): 마지막 부분(#sq 1258 부터)의 바로 앞 틱의 모습을 한 번에 세운다. 다음 틱부터는 시간표가 여느 때처럼 이어진다.
function rlk:boss/scarlet/seq/lib/land
scoreboard players set #sq hr 1257
kill @e[type=minecraft:item_display,tag=rlk_hr_sqp]
kill @e[type=minecraft:block_display,tag=rlk_hr_clod]
function rlk:boss/scarlet/seq/ending/m/stage2
execute at @e[type=minecraft:marker,tag=rlk_hr_stage2,limit=1] positioned ^0 ^0 ^4.5 run tp @s ~ ~ ~
execute rotated as @e[type=minecraft:marker,tag=rlk_hr_stage2,limit=1] run rotate @s ~180 0
scoreboard players operation #mbT mb = #sq hr
function rlk:boss/scarlet/rig/look/blade/off
execute at @s rotated as @s rotated ~ 0 run function rlk:boss/scarlet/rig/follow_now
function rlk:boss/scarlet/rig/play/ending
scoreboard players set @s hrRigT 1257
data merge entity 524c4b4d-4852-4400-8000-000000000000 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.74156f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:1345}
data merge entity 524c4b4d-4852-4400-8000-000000000001 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.94067f,0f],left_rotation:[0.00679f,0.00002f,0.00246f,0.99997f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:1290}
data merge entity 524c4b4d-4852-4400-8000-000000000002 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.00382f,1.50314f,0.00309f],left_rotation:[0.04556f,-0.0002f,-0.00533f,0.99895f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:1293}
data merge entity 524c4b4d-4852-4400-8000-000000000003 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.00382f,1.50314f,0.00309f],left_rotation:[0.04556f,-0.0002f,-0.00533f,0.99895f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:1293}
data merge entity 524c4b4d-4852-4400-8000-000000000004 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000005 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000006 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000007 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000008 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.3459f,1.37643f,0.00594f],left_rotation:[0.12452f,0.3383f,-0.22594f,0.90499f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:1290}
data merge entity 524c4b4d-4852-4400-8000-000000000009 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.46906f,1.16003f,-0.01159f],left_rotation:[-0.1945f,0.39572f,-0.09489f,0.89251f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:1289}
data merge entity 524c4b4d-4852-4400-8000-00000000000a {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.34375f,1.3779f,0.01527f],left_rotation:[0.13269f,-0.35725f,0.14658f,0.91284f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:1248}
data merge entity 524c4b4d-4852-4400-8000-00000000000b {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.43435f,1.14744f,-0.01911f],left_rotation:[-0.09613f,-0.38234f,0.05411f,0.91741f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-00000000000c {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.125f,0.75028f,0f],left_rotation:[-0.22139f,-0.05821f,-0.01314f,0.97336f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:1340}
data merge entity 524c4b4d-4852-4400-8000-00000000000d {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.14426f,0.41217f,0.16104f],left_rotation:[0.24847f,-0.05778f,0.01495f,0.9668f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:1340}
data merge entity 524c4b4d-4852-4400-8000-00000000000e {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.125f,0.75028f,0f],left_rotation:[-0.23719f,0.05892f,0.01028f,0.96962f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:1340}
data merge entity 524c4b4d-4852-4400-8000-00000000000f {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.14296f,0.41755f,0.17203f],left_rotation:[0.20065f,0.05765f,-0.01593f,0.97783f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:1340}
data merge entity 524c4b4d-4852-4400-8000-000000000010 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000011 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000012 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000013 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000014 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.26f,0.81629f,0.1f],left_rotation:[-0.04359f,-0.00505f,0.11507f,0.99239f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:1418}
data merge entity 524c4b4d-4852-4400-8000-000000000015 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,2.03986f,0.07608f],left_rotation:[0.05234f,0f,0f,0.99863f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:1246}
data merge entity 524c4b4d-4852-4400-8000-000000000016 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.00445f,2.02678f,0.05952f],left_rotation:[0.02676f,0.00002f,-0.00657f,0.99962f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:1289}
data merge entity 524c4b4d-4852-4400-8000-000000000017 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.07634f,1.078f,0.33209f],left_rotation:[0f,0f,0.84339f,0.5373f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000018 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.07634f,1.078f,0.33209f],left_rotation:[0f,0f,0.84339f,0.5373f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000019 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.45321f,0.90879f,-0.0228f],left_rotation:[0.09072f,0.54191f,0.82406f,0.13795f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:1324}
data merge entity 524c4b4d-4852-4400-8000-00000000001a {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.45321f,0.90879f,-0.0228f],left_rotation:[0.09072f,0.54191f,0.82406f,0.13795f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:1324}
data merge entity 524c4b4d-4852-4400-8000-00000000001b {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.51741f,0.52479f,0.53623f],left_rotation:[0f,0.12187f,0f,0.99255f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:3}
data merge entity 524c4b4d-4852-4400-8000-00000000001c {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.37654f,0.46454f,-0.064f],left_rotation:[-0.13348f,-0.06949f,-0.02926f,0.98818f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:3}
function rlk:boss/scarlet/rig/m/forearm_l/open
function rlk:boss/scarlet/rig/m/forearm_r/grip
function rlk:boss/scarlet/rig/m/face/smile
scoreboard players set @s hrRigHat 0
scoreboard players set @s hrRigSw 1
scoreboard players set @s hrRigSc 0
scoreboard players set @s hrRigCu 0
scoreboard players set @s hrRigBo 0
execute as @a[tag=player,limit=1] unless entity @s[tag=rlk_body] at @e[type=minecraft:marker,tag=rlk_hr_stage2,limit=1] run function rlk:char/cine/spawn
function rlk:char/cine/play {clip:"ending"}
execute as @e[type=minecraft:item_display,tag=rlk_cine_weapon] run data merge entity @s {view_range:0f}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["rlk_room","rlk_mb_aux","rlk_hr_sqh"]}
execute at @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] rotated ~ 0 run tp @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] ^-0.32 ^1.45 ^1.1 facing ^-0.05 ^1.63 ^0
execute at @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] rotated as @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] run function rlk:mboss/cam/spawn_at {id:1}
kill @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1]
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["rlk_room","rlk_mb_aux","rlk_hr_sqh"]}
execute at @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] rotated ~ 0 run tp @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] ^-0.32 ^1.45 ^1.1 facing ^-0.05 ^1.63 ^0
execute at @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] rotated as @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] run function rlk:mboss/cam/spawn_at {id:2}
kill @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1]
scoreboard players set #mbCamId mb 1
posteffect add @a[tag=player,limit=1] rlk:lens_near
posteffect add @a[tag=player,limit=1] rlk:talk_soft3
execute unless score #mbMusPh mb matches 3 run function rlk:mboss/music/set {ph:3}
function rlk:field/reeds/grow
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^4.6 run function rlk:field/reeds/mow
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^1.6 run function rlk:field/reeds/mow
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^-1.5 run function rlk:field/reeds/mow
function rlk:boss/scarlet/fx/hud/ovl {g:"black",in:0,hold:6,out:8}
execute as @e[type=minecraft:item_display,tag=rlk_hr_part] run data merge entity @s {teleport_duration:1}
execute as @e[type=minecraft:item_display,tag=rlk_cine_part] run data merge entity @s {teleport_duration:1}
