# 패턴 33 칼과 빈손: 24 ~ 31틱
execute if score #pt rdm matches 31 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 31 if score #res rdm matches 0..2 at @e[tag=rlk_body,limit=1] facing entity @s feet rotated ~ 0 positioned ^ ^1.3 ^0.6 run function rlk:boss/raiden/fx/snd/p3/strike_palm
execute if score #pt rdm matches 31 if score #res rdm matches 5 run scoreboard players add #pf rdm 1
execute if score #pt rdm matches ..25 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 31 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches ..25 run function rlk:boss/raiden/core/rim/last
execute if score #pt rdm matches 26..28 run function rlk:boss/raiden/core/rim/lunge
execute if score #pt rdm matches 31 if score #alG rdm matches 1 as @e[type=minecraft:item_display,tag=rlk_rd_vx,tag=rlk_rd_tv_a3] run function rlk:boss/raiden/ally/veil
execute if score #pt rdm matches 28 at @s rotated as @s rotated ~ 0 positioned ^1.84 ^2.27 ^0.98 run function rlk:boss/raiden/fx/snd/p3/palm
execute at @s if score #pt rdm matches 29 run function rlk:boss/raiden/p/p3_empty/k/29
execute at @s if score #pt rdm matches 30 run function rlk:boss/raiden/p/p3_empty/k/30
execute at @s if score #pt rdm matches 31 run function rlk:boss/raiden/p/p3_empty/k/31
