# The special was killed: the clear title and the module's reward hook (sp/reward), the test line, forget, then the
# flow's clear hook F:flow/on_clear (the ending and its coda are over: they ran in the death sequence). Returns 1.
function rlk:mboss/sp/reward
execute if score #mbTest mb matches 1 if data storage rlk:mboss cur run function rlk:mboss/test/won with storage rlk:mboss cur
function rlk:mboss/forget
scoreboard players set #mbTest mb 0
function rlk:flow/on_clear
return 1
