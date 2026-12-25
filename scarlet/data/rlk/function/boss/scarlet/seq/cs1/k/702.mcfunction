# cs1: the timeline at #sq 702 (@s = the body).
data modify entity @e[type=minecraft:text_display,tag=rlk_hr_sqp_card_b,limit=1] text set value {"text": "\ue02c\ue0fe\ue02d\ue0ff\ue02e\ue0fe\ue02f", "font": "rlk:phase", "color": "white"}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^1.5 ^0 run playsound minecraft:entity.generic.explode hostile @a[tag=player] ~ ~ ~ 0.25 0.5 0
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^1.5 ^0 run playsound minecraft:item.elytra.flying hostile @a[tag=player] ~ ~ ~ 0.25 0.5 0
