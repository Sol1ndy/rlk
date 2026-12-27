# 패턴 33 칼과 빈손: 56 ~ 63틱
execute if score #pt rdm matches 57 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 57 if score #res rdm matches 0..2 at @e[tag=rlk_body,limit=1] facing entity @s feet rotated ~ 0 positioned ^ ^1.3 ^0.6 run function rlk:boss/raiden/fx/snd/p3/strike_palm
execute if score #pt rdm matches 57 if score #res rdm matches 5 run scoreboard players add #pf rdm 1
execute if score #pt rdm matches 57 if score #res rdm matches 5 if score #pf rdm matches 4.. run return run function rlk:boss/raiden/p3/opn/empty
execute if score #pt rdm matches 57 if score #res rdm matches 5 run return run function rlk:boss/raiden/p3/flinch
execute at @s if score #pt rdm matches 56 run function rlk:boss/raiden/p/p3_empty/k/56
execute at @s if score #pt rdm matches 57 run function rlk:boss/raiden/p/p3_empty/k/57
execute if score #pt rdm matches 59 run function rlk:boss/raiden/rig3/volt/v_h/off
execute if score #pt rdm matches 62 run function rlk:boss/raiden/rig3/volt/v_b/off
