# 패턴 53 사라지는 박자 3: 32 ~ 39틱
execute if score #pt rdm matches 32 run scoreboard players set #left rdm 6
execute if score #pt rdm matches 39 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 39 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_fade3/met/2
execute if score #pt rdm matches 39 if score #res rdm matches 2..3 run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 39 unless score #res rdm matches 3 unless score #res rdm matches 5 run scoreboard players set #wt rdm 6
execute if score #pt rdm matches 39 run scoreboard players set #parF cb 0
execute if score #pt rdm matches ..33 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 39 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches ..33 run function rlk:boss/raiden/core/rim/last
execute if score #pt rdm matches 34..37 run function rlk:boss/raiden/core/rim/lunge
execute if score #pt rdm matches 32 run function rlk:boss/raiden/fade/free
execute if score #pt rdm matches 33 at @s rotated as @s rotated ~ 0 positioned ^0.48 ^1.48 ^0.44 run function rlk:boss/raiden/fx/p3/pass
execute at @s if score #pt rdm matches 34 run function rlk:boss/raiden/p/p3_fade3/k/34
execute at @s if score #pt rdm matches 35 run function rlk:boss/raiden/p/p3_fade3/k/35
execute at @s if score #pt rdm matches 36 run function rlk:boss/raiden/p/p3_fade3/k/36
execute at @s if score #pt rdm matches 37 run function rlk:boss/raiden/p/p3_fade3/k/37
execute at @s if score #pt rdm matches 38 run function rlk:boss/raiden/p/p3_fade3/k/38
execute at @s if score #pt rdm matches 39 run function rlk:boss/raiden/p/p3_fade3/k/39
