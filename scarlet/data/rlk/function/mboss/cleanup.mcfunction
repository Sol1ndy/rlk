# Idempotent full cleanup without any hook: player/hook_respawn (the player died), uninstall, test stop / abort, the
# flow's reset. Never teleports the player (the flow places the player itself).
function rlk:mboss/cleanup_fight
function rlk:mboss/forget
# special bosses: no special fight pending, no start waiting for its arena
function rlk:mboss/sp/forget
# fight arenas: their forceload goes (ar/<aid>/fl_off aborts a running job of that arena first; sp/start adds it again)
execute in minecraft:overworld run function rlk:mboss/ar/hr_field/fl_off
execute in minecraft:overworld run function rlk:mboss/ar/rd_plane/fl_off
