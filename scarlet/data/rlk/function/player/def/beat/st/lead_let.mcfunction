# @s = 홍련의 몸, at @s (st/lead_end): 이번 세계 틱에 몸에서 놓인 칼의 빛을 그 앞 자리로
function rlk:player/def/beat/st/lead_d
execute store result storage rlk:bt l.x double 0.01 run scoreboard players get #sX cb
execute store result storage rlk:bt l.y double 0.01 run scoreboard players get #sY cb
execute store result storage rlk:bt l.z double 0.01 run scoreboard players get #sZ cb
execute store result storage rlk:bt l.w double 0.01 run scoreboard players get #sW cb
function rlk:player/def/beat/st/lead_l with storage rlk:bt l
tag @e[type=minecraft:item_display,tag=rlk_bt_ld] remove rlk_bt_ld
