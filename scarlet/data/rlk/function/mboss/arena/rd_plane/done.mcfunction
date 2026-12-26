# (macro arjob) The last slice of a job of rd_plane: the stamp of the look just built, the sentinel check (a wrong
# sentinel restarts one full build: #arRedo). Outside a fight the forceload goes once it is built.
scoreboard players set #mbArBuild mb 0
data remove storage rlk:mboss arjob
$data modify storage rlk:mboss built_rd_plane set value "rd_plane@1:$(look)"
$data modify storage rlk:mboss look_rd_plane set value "$(look)"
scoreboard players set #arOk mb 0
execute if block 280 199 440 minecraft:light_blue_stained_glass run scoreboard players set #arOk mb 1
execute if score #arOk mb matches 1 unless score #spOn mb matches 1 unless score #mbLive mb matches 1 run function rlk:mboss/ar/rd_plane/fl_off
execute if score #arOk mb matches 1 run return run scoreboard players set #arRedo mb 0
data remove storage rlk:mboss built_rd_plane
execute if score #arRedo mb matches 1 run return run scoreboard players set #arRedo mb 0
scoreboard players set #arRedo mb 1
function rlk:mboss/arena/rd_plane/build
