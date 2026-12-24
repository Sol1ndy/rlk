# repel: the timeline at #sq 56 (@s = the body).
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^1.2 ^1 run playsound minecraft:entity.player.attack.sweep hostile @a[tag=player] ~ ~ ~ 0.7 1.2 0.23
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rc1_53,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_b3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rc1_53,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_b3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rc1_54,tag=rlk_hr_trkfr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_b2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rc1_54,tag=rlk_hr_trkfrh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhr_b2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rc1_54,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_b2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rc1_55,tag=rlk_hr_trkft] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_b1"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rc1_55,tag=rlk_hr_trkfth] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanht_b1"}}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^1.25 ^0.95 run function rlk:boss/scarlet/fx/p/clash_spark
function rlk:boss/scarlet/seq/repel/m/stagger
