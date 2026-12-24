# repel: the timeline at #sq 129 (@s = the body).
data merge entity @e[type=minecraft:block_display,tag=rlk_hr_clod0,limit=1] {start_interpolation:0,interpolation_duration:6,transformation:{translation:[-0.8800f,0.9200f,5.6000f],left_rotation:[0.0000f,-0.7660f,0.0000f,0.6428f],scale:[0.1100f,0.0880f,0.1100f],right_rotation:[0f,0f,0f,1f]}}
data merge entity @e[type=minecraft:block_display,tag=rlk_hr_clod1,limit=1] {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0.8000f,1.2000f,6.1000f],left_rotation:[0.0000f,-0.5736f,0.0000f,0.8192f],scale:[0.1600f,0.1280f,0.1600f],right_rotation:[0f,0f,0f,1f]}}
data merge entity @e[type=minecraft:block_display,tag=rlk_hr_clod2,limit=1] {start_interpolation:0,interpolation_duration:6,transformation:{translation:[-0.4800f,1.3600f,6.7000f],left_rotation:[0.0000f,-0.3827f,0.0000f,0.9239f],scale:[0.1300f,0.1040f,0.1300f],right_rotation:[0f,0f,0f,1f]}}
data merge entity @e[type=minecraft:block_display,tag=rlk_hr_clod3,limit=1] {start_interpolation:0,interpolation_duration:6,transformation:{translation:[-0.9920f,0.1200f,6.0200f],left_rotation:[0.0000f,-0.8192f,0.0000f,0.5736f],scale:[0.0900f,0.0720f,0.0900f],right_rotation:[0f,0f,0f,1f]}}
data merge entity @e[type=minecraft:block_display,tag=rlk_hr_clod4,limit=1] {start_interpolation:0,interpolation_duration:6,transformation:{translation:[1.4400f,0.6000f,5.1500f],left_rotation:[0.0000f,-0.6756f,0.0000f,0.7373f],scale:[0.1400f,0.1120f,0.1400f],right_rotation:[0f,0f,0f,1f]}}
data merge entity @e[type=minecraft:block_display,tag=rlk_hr_clod5,limit=1] {start_interpolation:0,interpolation_duration:6,transformation:{translation:[-0.3200f,0.5500f,5.1200f],left_rotation:[0.0000f,-0.5000f,0.0000f,0.8660f],scale:[0.0700f,0.0560f,0.0700f],right_rotation:[0f,0f,0f,1f]}}
data merge entity @e[type=minecraft:block_display,tag=rlk_hr_clod6,limit=1] {start_interpolation:0,interpolation_duration:6,transformation:{translation:[-0.8000f,1.4500f,6.1500f],left_rotation:[0.0000f,-0.7934f,0.0000f,0.6088f],scale:[0.0800f,0.0640f,0.0800f],right_rotation:[0f,0f,0f,1f]}}
data merge entity @e[type=minecraft:block_display,tag=rlk_hr_clod7,limit=1] {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0.6400f,0.3500f,6.9000f],left_rotation:[0.0000f,-0.3420f,0.0000f,0.9397f],scale:[0.1200f,0.0960f,0.1200f],right_rotation:[0f,0f,0f,1f]}}
execute unless score #sq_cx hr matches 1 if score #sq_at hr matches 60 run posteffect add @a[tag=player,limit=1] rlk:clash_kick
function rlk:boss/scarlet/fx/snd/kick
execute if score #sq_at hr matches 60 run function rlk:boss/scarlet/seq/repel/m/slide
scoreboard players set #sq_sig hr 3
execute if score #sq_at hr matches 5 unless score #sq_cx hr matches 1 run scoreboard players set #sq_keep hr 1
