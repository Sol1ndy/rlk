# Cancels every running library effect (death, tests).
kill @e[tag=rlk_mb_hz]
kill @e[tag=rlk_mb_pullpt]
execute as @e[tag=rlk_mb_mv] run function rlk:mboss/mv/stop
