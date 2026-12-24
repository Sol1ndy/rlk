# ending: the timeline at #sq 132 (@s = the body).
posteffect remove @a[tag=player,limit=1] rlk:lens_wide
posteffect remove @a[tag=player,limit=1] rlk:talk_wide
posteffect add @a[tag=player,limit=1] rlk:lens_near
posteffect add @a[tag=player,limit=1] rlk:talk_wide
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0.05 ^4.6 run function rlk:boss/scarlet/fx/p/dust_ring {r:6}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^4.6 run function rlk:boss/scarlet/fx/snd/grass_step
