# 느린 화면의 끝(12틱의 세계 틱 뒤, 또는 박자가 중간에 끝남): 늘여 둔 디스플레이의 남은 움직임과 걸음의 길이를 제 길이로 되돌린다
scoreboard players set #btSt cb 0
scoreboard players set #btF cb 1
scoreboard players set #btG cb 1
execute if score #btLd cb matches 1.. run function rlk:player/def/beat/st/lead_end
data modify storage rlk:bt w set value {shadow_strength:1f}
execute as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] run scoreboard players operation #btT cb = @s hrRigT
# (라이덴의 클립의 틱)
execute as @e[type=minecraft:husk,tag=rlk_mb_body,tag=rlk_mb_raiden,limit=1] run scoreboard players operation #btT cb = @s rdRigT
execute as @e[type=#rlk:beat_disp,tag=rlk_bt_st] run function rlk:player/def/beat/st/one
tag @e[type=#rlk:beat_disp,tag=rlk_bt_st] remove rlk_bt_st
# (제 시간의 끝이면 날아가던 먼지는 13틱에 한 번 더 다시 보낸다: st/nudge)
execute unless score #btK cb matches 2 run tag @e[type=minecraft:item_display,tag=rlk_bt_pf] remove rlk_bt_pf
execute unless entity @e[type=minecraft:item_display,tag=rlk_bt_pf,limit=1] run scoreboard players reset * btTp
data remove storage rlk:bt e
data remove storage rlk:bt w
data remove storage rlk:bt l
data remove storage rlk:bt m
