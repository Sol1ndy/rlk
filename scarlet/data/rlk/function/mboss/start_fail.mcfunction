# Spawn failed (no registry entry, no body after the spawn hook): retry twice (sp/retry 10 t later), then cancel.
function rlk:mboss/cleanup_aux
scoreboard players add #mbFail mb 1
execute if score #mbFail mb matches ..2 run return run function rlk:mboss/sp/wait_arm
function rlk:mboss/start_cancel
