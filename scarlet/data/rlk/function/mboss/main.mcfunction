# VP beat: a held tick of the perfect parry / dodge beat (player/def/beat/clock) - nothing below runs, the request stays.
# Only the clock of the music goes on: the sound does not stop, and the track would begin again too late
execute if score #btHold cb matches 1 if score #mbMusPh mb matches 1.. run function rlk:mboss/music/tick
# The player can walk while the world stands: in the ring of the clock (raiden, marker rlk_rd_ring; as in player/dodge/ring) he is kept near its middle in these ticks, too
execute if score #btHold cb matches 1 if entity @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] run function rlk:boss/raiden/clock/stay
execute if score #btHold cb matches 1 run return 0
# From rlk:tick, only while #mbLive mb is 1 (set by start_go and mboss/reload, cleared by cleanup_fight and
# here), so outside a fight the server never scans for boss entities. No body any more (killed: death_finish, /kill,
# lost): a running fight ends (#mbOn 1: sp/won -> killed: the reward hook and flow/on_clear; else cancelled), the
# leftovers and the bars go, and the scans stop until the next start.
# FN-cam: the cinematic lock is a per-tick request: cleared here, set again by the running module's tick (#mbCam mb 1;
# rlk:tick holds or releases right after this function), so a pause, a missing player or body and every exit path release
# the player at once.
scoreboard players set #mbCam mb 0
execute if entity @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] run return run function rlk:mboss/world
# 12-22c: no body seen is not a lost body while the arena's entities are not loaded yet (a single-player "Save and Quit" in the
# fight, then the world opened again: the first ticks run before any chunk is up) or while nobody is on: wait, the fight
# goes on when they are back. Not in the death sequence (#mbSt 2: her body goes in it).
execute if score #mbOn mb matches 1 unless score #mbSt mb matches 2 unless entity @a[tag=player,limit=1] run return 0
execute if score #mbOn mb matches 1 unless score #mbSt mb matches 2 unless function rlk:mboss/ar/loaded run return 0
execute if score #mbOn mb matches 1 run function rlk:mboss/sp/won
function rlk:mboss/cleanup_aux
function rlk:mboss/bars_hide
scoreboard players set #mbLive mb 0
