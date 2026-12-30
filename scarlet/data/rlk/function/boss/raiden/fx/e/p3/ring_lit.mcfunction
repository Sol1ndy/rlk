# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# @s = 그 소용돌이의 한 장
scoreboard players set @s rdm 70
execute if score #rdfA tmp matches 3..8 run return run data merge entity @s {start_interpolation:0,interpolation_duration:3,PortalCooldown:30000,transformation:{scale:[0.78f,0.78f,1f]}}
data merge entity @s {start_interpolation:0,interpolation_duration:3,PortalCooldown:30000,transformation:{scale:[0.96f,0.96f,1f]}}
