# Start a full build job of rd_plane (34 slices, one per tick; the stamp goes until done; look_rd_plane = "still").
execute if score #mbArBuild mb matches 1.. run return fail
data remove storage rlk:mboss built_rd_plane
data modify storage rlk:mboss arjob set value {aid:"rd_plane",kind:"build",look:"still",i:0,n:34,wait:0}
scoreboard players set #mbArBuild mb 34
schedule function rlk:mboss/arena/job_tick 1t replace
data modify storage rlk:mboss look_rd_plane set value "still"
