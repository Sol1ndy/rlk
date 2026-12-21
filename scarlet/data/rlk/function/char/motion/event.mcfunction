# Called once for each authored tick, including intermediate frames at high attack speed.
# scarlet/ pack: no rig character, so no rig attack clip (the queued hits of combat/first|second|third are gone with them).
function rlk:char/motion/event_dispatch with storage rlk:player_motion active
execute if score @s pmMoveLock matches 1 if score @s pmTick >= @s pmLockUntil run function rlk:char/motion/control/unlock
