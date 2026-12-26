# 창이 하늘로 튕기고, 무릎을 꿇고, 올려다본다(@s = 몸)
execute if score #at rdm matches 66 at @s rotated as @s rotated ~ 0 positioned ^0 ^1.5 ^0.8 run function rlk:boss/raiden/fx/p/sparks {n:18}
execute if score #at rdm matches 66 at @s rotated as @s rotated ~ 0 positioned ^0 ^1.5 ^0.8 run function rlk:boss/raiden/fx/snd/ring
execute if score #at rdm matches 66 at @s rotated as @s rotated ~ 0 positioned ^0 ^1.5 ^0.8 run function rlk:boss/raiden/fx/snd/strike
execute if score #at rdm matches 72 at @s rotated as @s rotated ~ 0 positioned ^-0.6 ^0 ^-0.41 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score #at rdm matches 79 at @s rotated as @s rotated ~ 0 positioned ^-0.24 ^0 ^0.34 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score #at rdm matches 84 at @s rotated as @s rotated ~ 0 positioned ^-0.56 ^0 ^0.18 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/thud {r:8}
execute if score #at rdm matches 84 at @s rotated as @s rotated ~ 0 positioned ^-0.56 ^0.81 ^0.18 run function rlk:boss/raiden/fx/snd/thud
execute if score #at rdm matches 112 if score #flBs fl matches 1 run function rlk:flow/door/fade
execute if score #at rdm matches 128..129 unless score #flBs fl matches 1 run function rlk:boss/raiden/out/leave
execute if score #at rdm matches 140 run function rlk:boss/raiden/out/end
function rlk:boss/raiden/rig/tick
