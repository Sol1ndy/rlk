# 패턴 51 시계 1바퀴: 시작하는 틱(@s = 몸)
function rlk:boss/raiden/ally/ring/lap1
execute unless entity @e[type=minecraft:item_display,tag=rlk_rd_lt,limit=1] at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~105 0 positioned ^ ^ ^2.95 positioned ~ 204.081 ~ rotated ~90 0 run function rlk:boss/raiden/fx/p3/light
execute at @s rotated as @s rotated ~ 0 positioned ^-0.18 ^1.49 ^0.53 run function rlk:boss/raiden/fx/snd/charge
function rlk:boss/raiden/fx/p3/ring_flare {i:3}
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~105 0 positioned ^ ^ ^3.4 positioned ~ 204.081 ~ rotated ~180 30 run function rlk:boss/raiden/rig3/arm/t1s
function rlk:boss/raiden/rig3/volt/v_h/high
function rlk:boss/raiden/rig3/volt/v_b/low
