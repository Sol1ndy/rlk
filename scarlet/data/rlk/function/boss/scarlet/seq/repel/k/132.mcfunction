# repel: the timeline at #sq 132 (@s = the body).
posteffect remove @a[tag=player,limit=1] rlk:lens_near
posteffect remove @a[tag=player,limit=1] rlk:talk_wide
posteffect remove @a[tag=player,limit=1] rlk:clash_kick
posteffect add @a[tag=player,limit=1] rlk:lens_wide
posteffect add @a[tag=player,limit=1] rlk:talk_wide
posteffect add @a[tag=player,limit=1] rlk:clash_kick
data merge entity @e[type=minecraft:item_display,tag=rlk_cine_right_leg,limit=1] {Glowing:0b,brightness:{sky:15,block:13}}
data merge entity @e[type=minecraft:item_display,tag=rlk_cine_right_shin,limit=1] {Glowing:0b,brightness:{sky:15,block:13}}
kill @e[type=minecraft:text_display,tag=rlk_hr_legl]
