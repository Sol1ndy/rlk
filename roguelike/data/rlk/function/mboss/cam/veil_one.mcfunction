# FN-cam: @s = a display of the fight that would stand in a shot: out of view until the hand-back (mboss/cam/unveil).
execute unless entity @s[type=minecraft:item_display] unless entity @s[type=minecraft:block_display] unless entity @s[type=minecraft:text_display] run return 0
data merge entity @s {view_range:0f}
tag @s add rlk_mb_veil
