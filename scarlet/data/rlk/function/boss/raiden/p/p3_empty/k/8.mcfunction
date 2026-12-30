# 패턴 33 칼과 빈손: 8틱
function rlk:boss/raiden/core/dist
execute at @s rotated as @s rotated ~ 0 positioned ^-0.82 ^1.73 ^-0.02 run function rlk:boss/raiden/fx/snd/charge
function rlk:boss/raiden/ally/guard/al_b2
execute if score #alG rdm matches 1 at @e[type=minecraft:marker,tag=rlk_rd_tv_a1,limit=1] positioned ^ ^ ^3.722 positioned ~ 203.2 ~ rotated ~180 16 run function rlk:boss/raiden/rig3/arm/t1s
function rlk:boss/raiden/rig3/volt/v_h/high
