# The arena is not ready yet. While an arena job runs (#mbArBuild >= 1) the start waits; 7 misses in a row with no job
# (#mbLd) or 1200 retries in all (#spWaitN, 10 min) give up (start_cancel).
scoreboard players add #spWaitN mb 1
execute if score #spWaitN mb matches 1200.. run return run function rlk:mboss/start_cancel
execute if score #mbArBuild mb matches 1.. run scoreboard players set #mbLd mb 0
execute if score #mbArBuild mb matches 1.. run return run function rlk:mboss/sp/wait_arm
scoreboard players add #mbLd mb 1
execute if score #mbLd mb matches ..6 run return run function rlk:mboss/sp/wait_arm
function rlk:mboss/start_cancel
