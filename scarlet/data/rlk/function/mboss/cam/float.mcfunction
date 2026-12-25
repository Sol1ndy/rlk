# FN-cam (@s = a camera teleported in this tick): on every other placement OnGround false (a teleport sets it true): the flag then differs from the one
# last sent, which makes the server send the position-sync packet (the rotation as it is) instead of the move packet (the rotation as bytes, in steps of
# 1.40625 degrees). A lens that is placed anew every tick (a shot on a way) turns without steps only so. rlk_mb_camg: the next placement stays true;
# a new camera has it: its flag was sent as false with its summon.
execute if entity @s[tag=rlk_mb_camg] run return run tag @s remove rlk_mb_camg
tag @s add rlk_mb_camg
data merge entity @s {OnGround:0b}
