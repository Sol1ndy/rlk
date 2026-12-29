# 패턴 15 북 5: 159틱
scoreboard players set #mbQkN mb 35
scoreboard players operation #mbQkN mb += #qk opt
execute if score #mbQk mb matches 1 run scoreboard players operation #mbQkN mb += #qk opt
execute at @e[type=minecraft:marker,tag=rlk_rd_p_drum5,scores={mbHzT=..1},limit=1] run function rlk:boss/raiden/fx/p/bolt
execute at @e[type=minecraft:marker,tag=rlk_rd_p_drum5,scores={mbHzT=..1},limit=1] run function rlk:boss/raiden/fx/snd/zap_big
