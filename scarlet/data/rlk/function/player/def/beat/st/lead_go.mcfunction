# 1틱: st/lead 가 덜 보낸 부품을 걸음 길이 넷으로 제자리를 1/4 지난 곳까지 보낸다 — 3틱의 끝에 제자리를 지나고, 4틱(다음 세계 틱)의 걸음이 같은
# 빠르기로 이어받는다. 그 틱에 걸음이 없으면 st/lead_end 가 제자리로
scoreboard players set #btLd cb 2
scoreboard players set #mv hrRigQ 0
scoreboard players set #mv rdRigQ 0
tag @e[type=minecraft:item_display,tag=rlk_hr_trr] add rlk_bt_ld
tag @e[type=minecraft:item_display,tag=rlk_rd_trr] add rlk_bt_ld
execute as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] at @s run function rlk:player/def/beat/st/lead_m with storage rlk:bt m
