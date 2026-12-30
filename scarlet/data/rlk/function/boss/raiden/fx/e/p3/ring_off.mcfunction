# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# @s = 한 장
scoreboard players set @s rdm 106
data merge entity @s {start_interpolation:0,interpolation_duration:5,PortalCooldown:30000,transformation:{scale:[0.03f,0.03f,1f]}}
