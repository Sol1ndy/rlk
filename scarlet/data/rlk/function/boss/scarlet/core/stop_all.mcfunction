# Every state of the fight stops (death, cleanup, tests; any executor): the pattern / gauntlet, the running
# sequence, the pattern hazards and markers, the glide (the gauge is kept: death_start / cleanup empty it).
function rlk:boss/scarlet/core/cancel_d
execute if score #sqn hr matches 1 run function rlk:boss/scarlet/seq/intro/cancel
execute if score #sqn hr matches 2 run function rlk:boss/scarlet/seq/cs1/cancel
execute if score #sqn hr matches 3 run function rlk:boss/scarlet/seq/lead60/cancel
execute if score #sqn hr matches 4 run function rlk:boss/scarlet/seq/repel/cancel
execute if score #sqn hr matches 5 run function rlk:boss/scarlet/seq/lead5/cancel
execute if score #sqn hr matches 6 run function rlk:boss/scarlet/seq/lead_re/cancel
execute if score #sqn hr matches 7 run function rlk:boss/scarlet/seq/ending/cancel
execute if score #sqn hr matches 8 run function rlk:boss/scarlet/seq/last/cancel
scoreboard players set #pat hr 0
scoreboard players set #pt hr 0
scoreboard players set #done hr 0
scoreboard players set #sqn hr 0
scoreboard players set #sqdone hr 0
scoreboard players set #sq_sig hr 0
scoreboard players set #rvw hr 0
scoreboard players set #grs hr 0
scoreboard players set #rp hr 0
scoreboard players set #ppf hr 0
scoreboard players set #ultq hr 0
scoreboard players set #hp0 hr 0
scoreboard players set #skc hr 0
scoreboard players set #skd hr 0
scoreboard players set #sks hr 0
scoreboard players set #skf hr 0
scoreboard players set #kd hr 0
scoreboard players set #kdRe hr 0
scoreboard players set #kda hr 0
scoreboard players set #kdm hr 0
kill @e[tag=rlk_hr_p]
kill @e[tag=rlk_hr_cut]
kill @e[type=minecraft:marker,tag=rlk_hr_lock]
execute as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1,tag=rlk_mb_mv] run function rlk:mboss/mv/stop
