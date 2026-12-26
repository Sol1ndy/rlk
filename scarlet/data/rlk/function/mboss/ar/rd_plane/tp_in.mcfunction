# @s = player: back to the arrival spot (cur.start) of the fight in rd_plane, the avatar follows.
function rlk:mboss/tp_start with storage rlk:mboss cur.start
function rlk:view/sync
# the player moved: the per-tick body position cache (mv/plpos) reads again
scoreboard players set #mbPlG mb -1
