# 팩을 걷는다
function rlk:boss/raiden/p2/still
function rlk:boss/raiden/ally/off
function rlk:boss/raiden/clock/off
function rlk:boss/raiden/ally/cam/off
schedule clear rlk:boss/raiden/core/over
scoreboard players set #mbNpOwn mb 0
scoreboard players set #mbBalOff mb 0
kill @e[type=minecraft:marker,tag=rlk_mb_hz]
function rlk:boss/raiden/proj/clear
function rlk:boss/raiden/ghost/clear
function rlk:boss/raiden/ghost2/clear
function rlk:boss/raiden/ghost3/clear
function rlk:boss/raiden/rig3/arm/clear
function rlk:boss/raiden/fx/clear
schedule clear rlk:boss/raiden/fx/e/p2/burst_snd
schedule clear rlk:boss/raiden/fx/e/p2/home_hum
schedule clear rlk:boss/raiden/fx/e/p2/ring
schedule clear rlk:boss/raiden/fx/e/p3/clock
schedule clear rlk:boss/raiden/fx/e/p3/still
execute as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] at @s run function rlk:boss/raiden/rig/kill
execute as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] at @s run function rlk:boss/raiden/rig2/kill
execute as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] at @s run function rlk:boss/raiden/rig3/kill
function rlk:boss/raiden/rig3/uninstall
function rlk:boss/raiden/rig2/uninstall
function rlk:boss/raiden/rig/uninstall
kill @e[tag=rlk_rd_ah]
kill @e[tag=rlk_rd_al]
kill @e[tag=rlk_rd_bk]
kill @e[tag=rlk_rd_bx]
kill @e[tag=rlk_rd_dr]
kill @e[tag=rlk_rd_fx]
kill @e[tag=rlk_rd_lc]
kill @e[tag=rlk_rd_lock]
kill @e[tag=rlk_rd_lt]
kill @e[tag=rlk_rd_p]
kill @e[tag=rlk_rd_part]
kill @e[tag=rlk_rd_pr]
kill @e[tag=rlk_rd_rg]
kill @e[tag=rlk_rd_ring]
kill @e[tag=rlk_rd_st]
kill @e[tag=rlk_rd_tb]
kill @e[tag=rlk_rd_tr]
kill @e[tag=rlk_rd_wv]
scoreboard objectives remove rdm
data remove storage rlk:rdm al
data remove storage rlk:rdm bk
data remove storage rlk:rdm bx
data remove storage rlk:rdm dash
data remove storage rlk:rdm fly
data remove storage rlk:rdm fx
