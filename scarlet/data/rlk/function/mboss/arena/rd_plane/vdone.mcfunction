# Verify job of rd_plane: the chunks are loaded. Outside a fight, the forceload goes when nothing is rebuilt.
scoreboard players set #mbArBuild mb 0
data remove storage rlk:mboss arjob
execute unless block 280 199 440 minecraft:light_blue_stained_glass run function rlk:mboss/arena/rd_plane/build
execute if score #mbArBuild mb matches 0 unless score #spOn mb matches 1 unless score #mbLive mb matches 1 run function rlk:mboss/ar/rd_plane/fl_off
