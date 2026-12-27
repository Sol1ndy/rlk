# 패턴 35 소용돌이의 손: 48 ~ 55틱
execute if score #pt rdm matches 55 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 55 if score #res rdm matches 0..2 at @e[tag=rlk_body,limit=1] facing entity @s feet rotated ~ 0 positioned ^ ^1.3 ^0.6 run function rlk:boss/raiden/fx/snd/p3/strike_palm
execute if score #pt rdm matches ..49 run function rlk:boss/raiden/p/p3_rift/follow/h4r
execute if score #pt rdm matches ..49 run function rlk:boss/raiden/p/p3_rift/follow/h4l
execute at @s if score #pt rdm matches 49 run function rlk:boss/raiden/p/p3_rift/k/49
execute if score #pt rdm matches 52 at @e[type=minecraft:marker,tag=rlk_rd_rf_h4r,limit=1] positioned ^ ^ ^1.6 positioned ~ 202.3 ~ rotated ~180 7 run function rlk:boss/raiden/fx/snd/p3/palm
execute at @s if score #pt rdm matches 53 run function rlk:boss/raiden/p/p3_rift/k/53
execute at @s if score #pt rdm matches 54 run function rlk:boss/raiden/p/p3_rift/k/54
