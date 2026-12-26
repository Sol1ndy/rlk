# The one running arena job (rlk:mboss arjob, #mbArBuild = slices left): one step per tick, re-scheduled while
# it runs (mboss/init re-arms it after /reload).
execute unless score #mbArBuild mb matches 1.. run return run data remove storage rlk:mboss arjob
execute if data storage rlk:mboss arjob{aid:"hr_field"} in minecraft:overworld run function rlk:mboss/arena/hr_field/tick
execute if data storage rlk:mboss arjob{aid:"rd_plane"} in minecraft:overworld run function rlk:mboss/arena/rd_plane/tick
execute unless data storage rlk:mboss arjob run scoreboard players set #mbArBuild mb 0
execute if score #mbArBuild mb matches 1.. run schedule function rlk:mboss/arena/job_tick 1t replace
