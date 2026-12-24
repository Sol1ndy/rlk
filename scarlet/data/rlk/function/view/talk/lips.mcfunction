# 입 모양 한 틱. #tkL sk = 지금 입: 0 다묾 · 1 반쯤 · 2 벌림 · 3 말하지 않음(얼굴 그대로)
execute store result score #tkM sk run data get storage rlk:talk l.m[0]
data remove storage rlk:talk l.m[0]
execute if score #tkM sk = #tkL sk run return 0
scoreboard players operation #tkL sk = #tkM sk
execute if score #tkL sk matches 0 as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] run function rlk:boss/scarlet/rig/m/mouth/0
execute if score #tkL sk matches 1 as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] run function rlk:boss/scarlet/rig/m/mouth/1
execute if score #tkL sk matches 2 as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] run function rlk:boss/scarlet/rig/m/mouth/2
execute if score #tkL sk matches 3 as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] run function rlk:boss/scarlet/rig/m/mouth/off
