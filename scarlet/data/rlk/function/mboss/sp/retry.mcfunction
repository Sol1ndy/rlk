# 10 t after sp/wait_arm (scheduled: no executor).
execute unless score #spWait mb matches 1 run return 0
scoreboard players set #spWait mb 0
function rlk:mboss/sp/try
