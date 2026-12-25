# CS1 (hr_design §3.2): the clash, pushed apart, the hat and the bottle, the petal, the cut, the red field; locked 0-720.
# 건너뛴 장면이 서는 틱 (@s = 보스의 몸): #sq 715 의 모습을 한 번에 세운다. 그 뒤는 여느 때의 끝과 같다.
function rlk:boss/scarlet/seq/lib/landed
scoreboard players set #sq hr 715
kill @e[type=minecraft:item_display,tag=rlk_hr_sqp]
kill @e[type=minecraft:text_display,tag=rlk_hr_sqp]
function rlk:boss/scarlet/seq/cs1/m/mark
execute rotated as @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run rotate @s ~180 0
function rlk:boss/scarlet/rig/look/props/none
function rlk:boss/scarlet/rig/look/phase/p2
scoreboard players set #hrLook hr 2
execute unless score #mbMusPh mb matches 2 run function rlk:mboss/music/set {ph:2}
execute at @s rotated as @s rotated ~ 0 run function rlk:boss/scarlet/rig/follow_now
function rlk:boss/scarlet/rig/play/cs1
scoreboard players set @s hrRigT 719
data merge entity 524c4b4d-4852-4400-8000-000000000000 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.59589f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:719}
data merge entity 524c4b4d-4852-4400-8000-000000000001 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.78122f,0f],left_rotation:[0.12098f,0.22746f,-0.02849f,0.96582f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:718}
data merge entity 524c4b4d-4852-4400-8000-000000000002 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.06192f,1.32634f,0.12416f],left_rotation:[0.14937f,0.06897f,-0.04984f,0.98511f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:718}
data merge entity 524c4b4d-4852-4400-8000-000000000003 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.06192f,1.32634f,0.12416f],left_rotation:[0.14937f,0.06897f,-0.04984f,0.98511f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:718}
data merge entity 524c4b4d-4852-4400-8000-000000000004 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000005 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000006 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000007 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000008 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.25578f,1.20115f,0.25479f],left_rotation:[0.05973f,0.36884f,-0.35882f,0.85536f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:717}
data merge entity 524c4b4d-4852-4400-8000-000000000009 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.41517f,1.01248f,0.30445f],left_rotation:[-0.29011f,0.48853f,-0.1796f,0.80307f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:716}
data merge entity 524c4b4d-4852-4400-8000-00000000000a {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.35695f,1.19579f,-0.06034f],left_rotation:[0.35606f,0.06754f,0.21661f,0.9065f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:716}
data merge entity 524c4b4d-4852-4400-8000-00000000000b {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.45009f,1.03548f,-0.20899f],left_rotation:[-0.20919f,-0.07657f,0.2149f,0.95089f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:720}
data merge entity 524c4b4d-4852-4400-8000-00000000000c {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.125f,0.59372f,0f],left_rotation:[-0.25151f,-0.02f,-0.15143f,0.95573f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:718}
data merge entity 524c4b4d-4852-4400-8000-00000000000d {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.23823f,0.28018f,0.17786f],left_rotation:[0.59508f,-0.1322f,-0.07918f,0.78876f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:717}
data merge entity 524c4b4d-4852-4400-8000-00000000000e {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.125f,0.59372f,0f],left_rotation:[-0.5275f,0.00464f,0.10387f,0.84317f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:718}
data merge entity 524c4b4d-4852-4400-8000-00000000000f {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.19255f,0.43541f,0.33213f],left_rotation:[0.1736f,0.07295f,0.07329f,0.97937f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:719}
data merge entity 524c4b4d-4852-4400-8000-000000000010 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000011 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000012 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000013 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000014 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.26f,0.68664f,0.1f],left_rotation:[-0.04301f,-0.00492f,0.11351f,0.99259f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:720}
data merge entity 524c4b4d-4852-4400-8000-000000000015 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.13144f,1.83439f,0.28348f],left_rotation:[0.15155f,0.07057f,-0.05199f,0.98456f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:717}
data merge entity 524c4b4d-4852-4400-8000-000000000016 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.12405f,1.79198f,0.27248f],left_rotation:[0.0842f,0.07716f,-0.04633f,0.99238f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:717}
data merge entity 524c4b4d-4852-4400-8000-000000000017 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.57686f,0.75366f,-0.07054f],left_rotation:[-0.6082f,-0.38794f,0.53158f,-0.44386f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:717}
data merge entity 524c4b4d-4852-4400-8000-000000000018 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.57686f,0.75366f,-0.07054f],left_rotation:[-0.6082f,-0.38794f,0.53158f,-0.44386f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:717}
data merge entity 524c4b4d-4852-4400-8000-000000000019 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.25f,0.78664f,0.18f],left_rotation:[-0.81435f,0.13794f,0.21567f,0.52085f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:720}
data merge entity 524c4b4d-4852-4400-8000-00000000001a {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.25f,0.68457f,0.18f],left_rotation:[-0.81456f,0.11647f,0.18914f,0.53586f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-00000000001b {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.44593f,0.53424f,-0.04171f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:3}
data merge entity 524c4b4d-4852-4400-8000-00000000001c {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.46557f,0.50936f,0.02661f],left_rotation:[-0.07136f,-0.20149f,0.05075f,0.97557f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
function rlk:boss/scarlet/rig/m/forearm_l/grip
function rlk:boss/scarlet/rig/m/forearm_r/open
function rlk:boss/scarlet/rig/m/face/calm
scoreboard players set @s hrRigHat 0
scoreboard players set @s hrRigSw 0
scoreboard players set @s hrRigSc 1
scoreboard players set @s hrRigCu 0
scoreboard players set @s hrRigBo 0
execute as @a[tag=player,limit=1] unless entity @s[tag=rlk_body] at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run function rlk:char/cine/spawn
function rlk:char/cine/play {clip:"cs1"}
scoreboard players set #cavT cine 720
execute as @a[tag=player,limit=1] run function rlk:char/cine/tick
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["rlk_room","rlk_mb_aux","rlk_hr_sqh"]}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run tp @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] ^0 ^2.419 ^-3.483
execute as @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] run function rlk:mboss/ar/clampw
execute as @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] run function rlk:boss/scarlet/seq/lib/over
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run rotate @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] facing ^0 ^1.439 ^6.469
execute at @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] rotated as @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] run function rlk:mboss/cam/spawn_at {id:1}
kill @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1]
execute as @e[type=minecraft:item_display,tag=rlk_mb_cam1,limit=1] run function rlk:boss/scarlet/seq/lib/camin
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["rlk_room","rlk_mb_aux","rlk_hr_sqh"]}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run tp @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] ^0 ^2.419 ^-3.483
execute as @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] run function rlk:mboss/ar/clampw
execute as @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] run function rlk:boss/scarlet/seq/lib/over
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run rotate @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] facing ^0 ^1.439 ^6.469
execute at @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] rotated as @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] run function rlk:mboss/cam/spawn_at {id:2}
kill @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1]
execute as @e[type=minecraft:item_display,tag=rlk_mb_cam2,limit=1] run function rlk:boss/scarlet/seq/lib/camin
scoreboard players set #mbCamId mb 1
data merge entity @e[type=minecraft:item_display,tag=rlk_mb_cam1,limit=1] {teleport_duration:4}
posteffect add @a[tag=player,limit=1] rlk:air_red
function rlk:boss/scarlet/fx/hud/ovl {g:"black",in:0,hold:2,out:2}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run function rlk:mboss/cam/still {s:0}
execute as @e[type=minecraft:item_display,tag=rlk_hr_part] run data merge entity @s {teleport_duration:1}
execute as @e[type=minecraft:item_display,tag=rlk_cine_part] run data merge entity @s {teleport_duration:1}
