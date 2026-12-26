# 4틱(또는 박자가 그 앞에 끝남): 부품과 칼의 빛을 제자리에. 4틱에 보스가 움직였으면 리그의 follow 가 이미 다음 자리로 보냈고, 그 틱에 몸에서 놓인 칼의
# 빛(rlk_hr_trr · rlk_rd_trr 를 잃은 것)만 놓인 자리로 보낸다
scoreboard players set #btLd cb 0
execute as @e[type=minecraft:husk,tag=rlk_mb_body,tag=rlk_mb_raiden,limit=1] run function rlk:boss/raiden/rig/share
execute if score #btA cb matches 4 if score #mv hrRigQ matches 1 as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] at @s run return run function rlk:player/def/beat/st/lead_let
execute as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] at @s run function rlk:player/def/beat/st/lead_m {x:0,y:0,z:0,w:0}
execute at 524c4b4d-4852-4400-8000-000000000000 run tp @e[type=minecraft:item_display,tag=rlk_bt_ld] ~ ~ ~ ~ ~
execute at 524c4b4d-5242-4100-8000-000000000000 run tp @e[type=minecraft:item_display,tag=rlk_bt_ld] ~ ~ ~ ~ ~
tag @e[type=minecraft:item_display,tag=rlk_bt_ld] remove rlk_bt_ld
