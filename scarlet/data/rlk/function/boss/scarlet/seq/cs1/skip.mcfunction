# CS1 (hr_design §3.2): the clash, pushed apart, the hat and the bottle, the petal, the cut, the red field; locked 0-755.
# 건너뛴 장면이 서는 틱 (@s = 보스의 몸): 마지막 부분(#sq 601 부터)의 바로 앞 틱의 모습을 한 번에 세운다. 다음 틱부터는 시간표가 여느 때처럼 이어진다.
function rlk:boss/scarlet/seq/lib/land
scoreboard players set #sq hr 600
kill @e[type=minecraft:item_display,tag=rlk_hr_sqp]
kill @e[type=minecraft:text_display,tag=rlk_hr_sqp]
function rlk:boss/scarlet/seq/cs1/m/mark
execute rotated as @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run rotate @s ~180 0
function rlk:boss/scarlet/rig/look/props/none
execute at @s rotated as @s rotated ~ 0 run function rlk:boss/scarlet/rig/follow_now
function rlk:boss/scarlet/rig/play/cs1
scoreboard players set @s hrRigT 602
data merge entity 524c4b4d-4852-4400-8000-000000000000 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.74136f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:601}
data merge entity 524c4b4d-4852-4400-8000-000000000001 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.92886f,0f],left_rotation:[0.08411f,0.00269f,-0.00023f,0.99645f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:601}
data merge entity 524c4b4d-4852-4400-8000-000000000002 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.00051f,1.4834f,0.09429f],left_rotation:[0.21309f,0.0158f,-0.04069f,0.97606f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:601}
data merge entity 524c4b4d-4852-4400-8000-000000000003 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.00051f,1.4834f,0.09429f],left_rotation:[0.21309f,0.0158f,-0.04069f,0.97606f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:601}
data merge entity 524c4b4d-4852-4400-8000-000000000004 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000005 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000006 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000007 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000008 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.34335f,1.36017f,0.07519f],left_rotation:[0.1144f,0.18358f,-0.34861f,0.91197f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000009 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.51281f,1.17748f,0.05503f],left_rotation:[-0.48944f,0.36293f,-0.15333f,0.77796f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:601}
data merge entity 524c4b4d-4852-4400-8000-00000000000a {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.34414f,1.36017f,0.07148f],left_rotation:[0.19566f,-0.25854f,0.12382f,0.93784f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:601}
data merge entity 524c4b4d-4852-4400-8000-00000000000b {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.42749f,1.13698f,-0.00426f],left_rotation:[-0.0783f,-0.28304f,0.04542f,0.95483f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:601}
data merge entity 524c4b4d-4852-4400-8000-00000000000c {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.125f,0.74136f,0f],left_rotation:[-0.22932f,-0.05267f,-0.0364f,0.97124f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:601}
data merge entity 524c4b4d-4852-4400-8000-00000000000d {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.16058f,0.4068f,0.16561f],left_rotation:[0.31087f,-0.06393f,-0.00359f,0.94829f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:601}
data merge entity 524c4b4d-4852-4400-8000-00000000000e {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.125f,0.74136f,0f],left_rotation:[-0.2611f,0.05632f,0.02034f,0.96345f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:601}
data merge entity 524c4b4d-4852-4400-8000-00000000000f {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.15072f,0.4178f,0.18781f],left_rotation:[0.14268f,0.05976f,-0.00368f,0.98796f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:601}
data merge entity 524c4b4d-4852-4400-8000-000000000010 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000011 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000012 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000013 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000014 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.26f,0.83136f,0.1f],left_rotation:[-0.04358f,-0.00505f,0.11505f,0.99239f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:601}
data merge entity 524c4b4d-4852-4400-8000-000000000015 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.04359f,1.93634f,0.30164f],left_rotation:[0.37987f,0.00494f,0.04435f,0.92396f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:601}
data merge entity 524c4b4d-4852-4400-8000-000000000016 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.05381f,1.84544f,0.23439f],left_rotation:[0.21279f,-0.00387f,0.0439f,0.9761f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:601}
data merge entity 524c4b4d-4852-4400-8000-000000000017 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.14799f,0.95692f,0.23683f],left_rotation:[-0.85693f,0.13759f,-0.29506f,-0.39959f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000018 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.14799f,0.95692f,0.23683f],left_rotation:[-0.85693f,0.13759f,-0.29506f,-0.39959f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000019 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.25f,0.93136f,0.18f],left_rotation:[-0.81435f,0.13794f,0.21567f,0.52085f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:601}
data merge entity 524c4b4d-4852-4400-8000-00000000001a {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.25f,0.93136f,0.18f],left_rotation:[-0.81435f,0.13794f,0.21567f,0.52085f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:601}
data merge entity 524c4b4d-4852-4400-8000-00000000001b {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.44593f,0.53424f,-0.04171f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:3}
data merge entity 524c4b4d-4852-4400-8000-00000000001c {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.46557f,0.50936f,0.02661f],left_rotation:[-0.07136f,-0.20149f,0.05075f,0.97557f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
function rlk:boss/scarlet/rig/m/forearm_l/open
function rlk:boss/scarlet/rig/m/forearm_r/open
function rlk:boss/scarlet/rig/m/face/smile
scoreboard players set @s hrRigHat 0
scoreboard players set @s hrRigSw 1
scoreboard players set @s hrRigSc 1
scoreboard players set @s hrRigCu 0
scoreboard players set @s hrRigBo 0
execute as @a[tag=player,limit=1] unless entity @s[tag=rlk_body] at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run function rlk:char/cine/spawn
function rlk:char/cine/play {clip:"cs1"}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["rlk_room","rlk_mb_aux","rlk_hr_sqh"]}
execute at @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] rotated ~ 0 run tp @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] ^-0.07 ^1.49 ^1.04
execute as @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] run function rlk:mboss/ar/clampw
execute at @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] rotated ~ 0 run rotate @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] facing ^-0.03 ^1.46 ^0.3
execute at @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] rotated as @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] run function rlk:mboss/cam/spawn_at {id:1}
kill @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1]
execute as @e[type=minecraft:item_display,tag=rlk_mb_cam1,limit=1] run function rlk:boss/scarlet/seq/lib/camin
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["rlk_room","rlk_mb_aux","rlk_hr_sqh"]}
execute at @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] rotated ~ 0 run tp @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] ^-0.07 ^1.49 ^1.04
execute as @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] run function rlk:mboss/ar/clampw
execute at @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] rotated ~ 0 run rotate @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] facing ^-0.03 ^1.46 ^0.3
execute at @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] rotated as @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] run function rlk:mboss/cam/spawn_at {id:2}
kill @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1]
execute as @e[type=minecraft:item_display,tag=rlk_mb_cam2,limit=1] run function rlk:boss/scarlet/seq/lib/camin
scoreboard players set #mbCamId mb 2
posteffect add @a[tag=player,limit=1] rlk:cs1_under
execute unless score #mbMusPh mb matches 0 run function rlk:mboss/music/set {ph:0}
function rlk:boss/scarlet/fx/hud/ovl {g:"black",in:0,hold:6,out:8}
execute as @e[type=minecraft:item_display,tag=rlk_hr_part] run data merge entity @s {teleport_duration:1}
execute as @e[type=minecraft:item_display,tag=rlk_cine_part] run data merge entity @s {teleport_duration:1}
