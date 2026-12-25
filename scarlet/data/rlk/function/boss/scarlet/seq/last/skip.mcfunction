# last, the counter at 5 % (hr_design §3.4b): the shadow, the eight, the lotus; he has her scabbard, her thrust ends in it, the one cut, he throws her the sword; the bar empty at 97; locked 0-140, the bars on; the ending follows on the same stage.
# 건너뛴 장면이 서는 틱 (@s = 보스의 몸): #sq 139 의 모습을 한 번에 세운다. 그 뒤는 여느 때의 끝과 같다.
function rlk:boss/scarlet/seq/lib/landed
scoreboard players set #sq hr 139
kill @e[type=minecraft:item_display,tag=rlk_hr_sqp]
kill @e[type=minecraft:item_display,tag=rlk_hr_sh]
kill @e[type=minecraft:item_display,tag=rlk_hr_ls]
kill @e[type=minecraft:item_display,tag=rlk_hr_lt]
kill @e[type=minecraft:block_display,tag=rlk_hr_lt]
execute as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] if score @s hrRigForm matches 1.. run function rlk:boss/scarlet/rig/look/form/normal
kill @e[type=minecraft:text_display,tag=rlk_hr_gl]
kill @e[type=minecraft:item_display,tag=rlk_hr_fx_c]
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^4.7 run tp @s ~ ~ ~
execute rotated as @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run rotate @s ~180 0
scoreboard players set #sq_sig hr 5
function rlk:mboss/music/set {ph:0}
execute at @s rotated as @s rotated ~ 0 run function rlk:boss/scarlet/rig/follow_now
function rlk:boss/scarlet/rig/play/last
scoreboard players set @s hrRigT 138
data merge entity 524c4b4d-4852-4400-8000-000000000000 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.49307f,0f],left_rotation:[0f,0.12187f,0f,0.99255f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000001 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.68057f,0f],left_rotation:[0.20337f,0.20337f,-0.04323f,0.95677f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000002 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.09306f,1.19444f,0.20901f],left_rotation:[0.08953f,0.04209f,-0.07389f,0.99235f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000003 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.09306f,1.19444f,0.20901f],left_rotation:[0.08953f,0.04209f,-0.07389f,0.99235f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000004 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000005 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000006 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000007 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000008 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.24165f,1.08025f,0.30238f],left_rotation:[0.19295f,0.32432f,-0.41097f,0.82987f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000009 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.44347f,0.93331f,0.28896f],left_rotation:[-0.19319f,0.47242f,-0.2256f,0.82982f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-00000000000a {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.38641f,1.08025f,0.02275f],left_rotation:[0.71088f,-0.07898f,0.04029f,0.69771f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-00000000000b {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.42854f,1.08373f,-0.22365f],left_rotation:[-0.12805f,-0.07976f,-0.03872f,0.9878f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-00000000000c {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.12129f,0.49307f,0.03024f],left_rotation:[-0.25939f,0.10824f,-0.17193f,0.94416f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-00000000000d {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.22198f,0.1907f,0.22788f],left_rotation:[0.67994f,-0.09271f,-0.18078f,0.70456f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-00000000000e {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.12129f,0.49307f,-0.03024f],left_rotation:[-0.62444f,0.08129f,0.18226f,0.75515f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-00000000000f {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.26258f,0.43543f,0.31231f],left_rotation:[0.19327f,0.19277f,0.05165f,0.96064f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000010 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000011 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000012 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000013 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000014 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.27647f,0.58307f,0.03413f],left_rotation:[-0.02924f,0.11593f,0.11952f,0.98561f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000015 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.17632f,1.71989f,0.30161f],left_rotation:[0.08953f,0.04209f,-0.07389f,0.99235f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000016 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.1713f,1.6935f,0.29733f],left_rotation:[0.04807f,0.04645f,-0.07189f,0.99517f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000017 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.39522f,0.75229f,-0.13881f],left_rotation:[-0.13495f,-0.61976f,0.76534f,-0.10928f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000018 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.39522f,0.75229f,-0.13881f],left_rotation:[-0.13495f,-0.61976f,0.76534f,-0.10928f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000019 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.19903f,0.68307f,0.23513f],left_rotation:[-0.77495f,0.19887f,0.31424f,0.51104f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-00000000001a {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.22252f,0.68241f,0.21304f],left_rotation:[-0.79033f,0.17185f,0.27325f,0.52075f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-00000000001b {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.49404f,0.80152f,-0.65801f],left_rotation:[0f,-0.34202f,0f,0.93969f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-00000000001c {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.12464f,0.92657f,0.73025f],left_rotation:[-0.3299f,-0.59773f,0.33875f,0.6474f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
function rlk:boss/scarlet/rig/m/forearm_l/grip
function rlk:boss/scarlet/rig/m/forearm_r/open
function rlk:boss/scarlet/rig/m/face/smile
scoreboard players set @s hrRigHat 0
scoreboard players set @s hrRigSw 0
scoreboard players set @s hrRigSc 1
scoreboard players set @s hrRigCu 0
scoreboard players set @s hrRigBo 0
execute as @a[tag=player,limit=1] unless entity @s[tag=rlk_body] at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run function rlk:char/cine/spawn
function rlk:char/cine/play {clip:"last"}
execute as @e[type=minecraft:item_display,tag=rlk_cine_part] run data merge entity @s {view_range:0f}
scoreboard players set #cavT cine 140
execute as @a[tag=player,limit=1] run function rlk:char/cine/tick
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["rlk_room","rlk_mb_aux","rlk_hr_sqh"]}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run tp @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] ^1.3 ^1.2 ^-0.35 facing ^-0.8 ^1 ^2.45
execute at @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] rotated as @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] run function rlk:mboss/cam/spawn_at {id:1}
kill @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1]
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["rlk_room","rlk_mb_aux","rlk_hr_sqh"]}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run tp @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] ^0.5 ^0.9 ^1.95 facing ^0.1 ^1.42 ^4.7
execute at @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] rotated as @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] run function rlk:mboss/cam/spawn_at {id:2}
kill @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1]
scoreboard players set #mbCamId mb 1
posteffect add @a[tag=player,limit=1] rlk:lens_full
posteffect add @a[tag=player,limit=1] rlk:talk_wide
posteffect add @a[tag=player,limit=1] rlk:tilt_open
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^1.5 run function rlk:field/reeds/grow
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-1 ^0 ^1.5 run function rlk:field/reeds/cut_5
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^4.6 run function rlk:field/reeds/mow
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^1.6 run function rlk:field/reeds/mow
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^-1.5 run function rlk:field/reeds/mow
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^1.9 ^0 ^5.5 run function rlk:field/reeds/mow
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^1.9 ^0 ^3.5 run function rlk:field/reeds/mow
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^7.5 run function rlk:field/reeds/mow
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^10.5 run function rlk:field/reeds/mow
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^13.5 run function rlk:field/reeds/mow
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^16.5 run function rlk:field/reeds/mow
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^19.5 run function rlk:field/reeds/mow
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^22.5 run function rlk:field/reeds/mow
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^25.5 run function rlk:field/reeds/mow
execute as @e[type=minecraft:item_display,tag=rlk_cine_part] run data merge entity @s {view_range:2f}
function rlk:view/moon/set {x:930.45d,y:223.88d,z:15.94d,s:1.185}
execute positioned 930.45 223.88 15.94 rotated 138.87 -3.27 as @e[type=minecraft:text_display,tag=rlk_fc_moon,distance=..1] run tp @s ~ ~ ~ ~ ~
execute positioned 930.45 223.88 15.94 rotated 138.87 -3.27 as @e[type=minecraft:text_display,tag=rlk_fc_halo,distance=..1] run tp @s ^ ^ ^-0.2 ~ ~
execute as @e[type=minecraft:item_display,tag=rlk_hr_part] run data merge entity @s {teleport_duration:1}
execute as @e[type=minecraft:item_display,tag=rlk_cine_part] run data merge entity @s {teleport_duration:1}
