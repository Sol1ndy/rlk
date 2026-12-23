# The fight was cancelled (no kill: /kill, a failed spawn, a reload that lost the body, test/abort, the arena never got
# ready): no hook.
execute if score #mbTest mb matches 1 if data storage rlk:mboss cur run function rlk:mboss/test/won with storage rlk:mboss cur
function rlk:mboss/forget
scoreboard players set #mbTest mb 0
