# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 안에서만 부른다
execute as @e[type=minecraft:item_display,tag=rlk_rd_rg,tag=rlk_rd_rg_a,scores={rdm=60}] run data modify entity @s item.count set value 1
execute as @e[type=minecraft:item_display,tag=rlk_rd_rg,tag=rlk_rd_rg_b,scores={rdm=60}] run data modify entity @s item.count set value 3
scoreboard players set @s rdm 0
data merge entity @s {start_interpolation:0,interpolation_duration:4,PortalCooldown:30000,transformation:{scale:[0.68f,0.68f,1f]}}
