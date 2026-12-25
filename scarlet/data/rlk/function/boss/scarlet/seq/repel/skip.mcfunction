# repel, the counter at 60 % (hr_design §3.4): the deflect, the blade lock, the grab, the hilt on her hat, two cuts, back to back, the throw, the kick; HP steps at 49 / 101 / 129; locked 0-148, the bars on.
# 건너뛴 장면이 서는 틱 (@s = 보스의 몸): #sq 143 의 모습을 한 번에 세운다. 그 뒤는 여느 때의 끝과 같다.
function rlk:boss/scarlet/seq/lib/landed
scoreboard players set #sq hr 143
kill @e[type=minecraft:item_display,tag=rlk_hr_sqp]
kill @e[type=minecraft:block_display,tag=rlk_hr_clod]
kill @e[type=minecraft:text_display,tag=rlk_hr_legl]
data merge entity @e[type=minecraft:item_display,tag=rlk_cine_right_leg,limit=1] {Glowing:0b,brightness:{sky:15,block:13}}
data merge entity @e[type=minecraft:item_display,tag=rlk_cine_right_shin,limit=1] {Glowing:0b,brightness:{sky:15,block:13}}
function rlk:boss/scarlet/seq/repel/m/end
execute rotated as @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run rotate @s ~180 0
scoreboard players set #sq_sig hr 6
execute at @s rotated as @s rotated ~ 0 run function rlk:boss/scarlet/rig/follow_now
function rlk:boss/scarlet/rig/play/repel
scoreboard players set @s hrRigT 142
data merge entity 524c4b4d-4852-4400-8000-000000000000 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.68715f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000001 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.87465f,0f],left_rotation:[0.07816f,-0.08689f,0.00684f,0.99312f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000002 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.01528f,1.43023f,0.08666f],left_rotation:[0.09488f,-0.01718f,0.01258f,0.99526f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000003 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.01528f,1.43023f,0.08666f],left_rotation:[0.09488f,-0.01718f,0.01258f,0.99526f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000004 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000005 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000006 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000007 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000008 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.35041f,1.30676f,0.00771f],left_rotation:[-0.23126f,0.16243f,-0.37674f,0.88216f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000009 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.4978f,1.15447f,0.14031f],left_rotation:[-0.56239f,0.29861f,-0.28133f,0.71791f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-00000000000a {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.32664f,1.30676f,0.12709f],left_rotation:[0.19032f,-0.34345f,0.13827f,0.90923f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-00000000000b {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.42219f,1.08444f,0.06431f],left_rotation:[-0.4598f,-0.34887f,-0.12396f,0.80716f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-00000000000c {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.125f,0.68715f,0f],left_rotation:[-0.23493f,-0.03307f,-0.11256f,0.96491f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-00000000000d {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.21228f,0.36305f,0.16722f],left_rotation:[0.46362f,-0.09936f,-0.06237f,0.87823f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-00000000000e {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.125f,0.68715f,0f],left_rotation:[-0.39085f,0.03002f,0.08085f,0.9164f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-00000000000f {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.18937f,0.43163f,0.26681f],left_rotation:[0.17524f,0.06941f,0.05118f,0.98074f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000010 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000011 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000012 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000013 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000014 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.26f,0.77715f,0.1f],left_rotation:[-0.03113f,-0.00255f,0.08156f,0.99618f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000015 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.03056f,1.96033f,0.18841f],left_rotation:[0.09488f,-0.01718f,0.01258f,0.99526f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000016 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.02808f,1.93924f,0.18448f],left_rotation:[0.06194f,-0.02045f,0.01163f,0.9978f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000017 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.24312f,0.8966f,0.28973f],left_rotation:[-0.77106f,0.22514f,-0.37614f,-0.46185f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000018 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.24312f,0.8966f,0.28973f],left_rotation:[-0.77106f,0.22514f,-0.37614f,-0.46185f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000019 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.25f,0.87715f,0.18f],left_rotation:[-0.81435f,0.13794f,0.21567f,0.52085f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-00000000001a {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.31236f,0.69624f,-0.08586f],left_rotation:[-0.81853f,-0.09453f,-0.10806f,0.55624f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:3}
data merge entity 524c4b4d-4852-4400-8000-00000000001b {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.47033f,0.66352f,-0.6154f],left_rotation:[0f,-0.39073f,0f,0.9205f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:3}
data merge entity 524c4b4d-4852-4400-8000-00000000001c {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.04401f,1.07068f,0.7258f],left_rotation:[-0.64358f,-0.59422f,0.23476f,0.42142f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:3}
function rlk:boss/scarlet/rig/m/forearm_l/grip
function rlk:boss/scarlet/rig/m/forearm_r/open
function rlk:boss/scarlet/rig/m/face/calm
scoreboard players set @s hrRigHat 0
scoreboard players set @s hrRigSw 0
scoreboard players set @s hrRigSc 1
scoreboard players set @s hrRigCu 0
scoreboard players set @s hrRigBo 0
execute as @a[tag=player,limit=1] unless entity @s[tag=rlk_body] at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run function rlk:char/cine/spawn
function rlk:char/cine/play {clip:"repel"}
scoreboard players set #cavT cine 148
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
scoreboard players set #mbCamId mb 2
data merge entity @e[type=minecraft:item_display,tag=rlk_mb_cam2,limit=1] {teleport_duration:4}
posteffect add @a[tag=player,limit=1] rlk:air_red
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run function rlk:mboss/cam/still {s:0}
execute as @e[type=minecraft:item_display,tag=rlk_hr_part] run data merge entity @s {teleport_duration:1}
execute as @e[type=minecraft:item_display,tag=rlk_cine_part] run data merge entity @s {teleport_duration:1}
