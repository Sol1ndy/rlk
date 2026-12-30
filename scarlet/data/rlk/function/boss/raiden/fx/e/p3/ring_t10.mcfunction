# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 안에서만 부른다
execute as @e[type=minecraft:item_display,tag=rlk_rd_rg,tag=rlk_rd_rg_a,scores={rdm=0}] run data merge entity @s {start_interpolation:0,interpolation_duration:16,PortalCooldown:30000,transformation:{left_rotation:[0f,0f,-0.70711f,-0.70711f]}}
execute as @e[type=minecraft:item_display,tag=rlk_rd_rg,tag=rlk_rd_rg_a,scores={rdm=61..66}] run data merge entity @s {start_interpolation:0,interpolation_duration:16,PortalCooldown:30000,transformation:{left_rotation:[0f,0f,-0.70711f,-0.70711f]}}
execute as @e[type=minecraft:item_display,tag=rlk_rd_rg,tag=rlk_rd_rg_a,scores={rdm=67..70}] run data merge entity @s {start_interpolation:0,interpolation_duration:3,PortalCooldown:30000,transformation:{left_rotation:[0f,0f,-0.70711f,-0.70711f]}}
execute as @e[type=minecraft:item_display,tag=rlk_rd_rg,tag=rlk_rd_rg_b,scores={rdm=0}] run data merge entity @s {start_interpolation:0,interpolation_duration:16,PortalCooldown:30000,transformation:{left_rotation:[0f,0f,-0.86603f,0.5f]}}
execute as @e[type=minecraft:item_display,tag=rlk_rd_rg,tag=rlk_rd_rg_b,scores={rdm=61..66}] run data merge entity @s {start_interpolation:0,interpolation_duration:16,PortalCooldown:30000,transformation:{left_rotation:[0f,0f,-0.86603f,0.5f]}}
execute as @e[type=minecraft:item_display,tag=rlk_rd_rg,tag=rlk_rd_rg_b,scores={rdm=67..70}] run data merge entity @s {start_interpolation:0,interpolation_duration:3,PortalCooldown:30000,transformation:{left_rotation:[0f,0f,-0.86603f,0.5f]}}
