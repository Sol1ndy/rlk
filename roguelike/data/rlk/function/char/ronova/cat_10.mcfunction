# round Z (레인 ZC; cat_tick 에서 10틱마다): 조각이 운반체에서 내려져 있으면(운반체가 지워졌거나 조각이 tp 됨) 다시 태우고, 도는 각을 보낸다
scoreboard players set #catRd tmp 0
execute as @e[type=minecraft:block_display,tag=rlk_rncat_c,limit=1] on vehicle run scoreboard players set #catRd tmp 1
execute if score #catRd tmp matches 0 run function rlk:char/ronova/cat_mount
function rlk:char/ronova/cat_turn
