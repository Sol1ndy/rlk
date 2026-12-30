# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# @s = 열리거나 밝거나 닫히는 소용돌이의 한 장
scoreboard players remove @s rdm 1
execute if score @s rdm matches 10 run data merge entity @s {start_interpolation:0,interpolation_duration:5,PortalCooldown:30000,transformation:{scale:[0.748f,0.748f,1f]}}
execute if score @s rdm matches 4 run data merge entity @s {start_interpolation:0,interpolation_duration:4,PortalCooldown:30000,transformation:{scale:[0.68f,0.68f,1f]}}
execute if score @s rdm matches 60 run function rlk:boss/raiden/fx/e/p3/ring_rest
execute if score @s rdm matches 100 run kill @s
