# One start attempt (sp/start, then sp/retry every 10 t while #spWait 1). The player must be alive (else wait) and the
# arena built and loaded (ar/ensure 1; else sp/wait). Then sp/go.
execute unless data storage rlk:mboss cur run return run function rlk:mboss/start_cancel
execute unless entity @a[tag=player,scores={dead=0},limit=1] run return run function rlk:mboss/sp/wait_arm
execute in minecraft:overworld unless function rlk:mboss/ar/ensure run return run function rlk:mboss/sp/wait
function rlk:mboss/start_go
