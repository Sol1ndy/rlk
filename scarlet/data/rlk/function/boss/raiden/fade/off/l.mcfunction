# 손(l)이 떨어진다(@s = 몸): 조각은 다음 틱부터 보이고 손은 그동안에도 움직이므로 두 틱 뒤의 자리에 놓는다(자리 표의 hang)
function rlk:boss/raiden/rig3/hand/l/off
execute if score #pt rdm matches 60..61 at @s rotated as @s rotated ~ 0 positioned ^0.93 ^1.59 ^0.29 run function rlk:boss/raiden/fx/p3/cut
execute if score #pt rdm matches 62..63 at @s rotated as @s rotated ~ 0 positioned ^0.94 ^1.11 ^0.33 run function rlk:boss/raiden/fx/p3/cut
execute if score #pt rdm matches 64..65 at @s rotated as @s rotated ~ 0 positioned ^0.79 ^0.68 ^0.29 run function rlk:boss/raiden/fx/p3/cut
execute if score #pt rdm matches 66..67 at @s rotated as @s rotated ~ 0 positioned ^0.58 ^0.53 ^0.24 run function rlk:boss/raiden/fx/p3/cut
execute if score #pt rdm matches 68..69 at @s rotated as @s rotated ~ 0 positioned ^0.5 ^0.49 ^0.25 run function rlk:boss/raiden/fx/p3/cut
execute if score #pt rdm matches 70..71 at @s rotated as @s rotated ~ 0 positioned ^0.53 ^0.54 ^0.28 run function rlk:boss/raiden/fx/p3/cut
execute if score #pt rdm matches 72..73 at @s rotated as @s rotated ~ 0 positioned ^0.62 ^0.6 ^0.29 run function rlk:boss/raiden/fx/p3/cut
execute if score #pt rdm matches 74..75 at @s rotated as @s rotated ~ 0 positioned ^0.67 ^0.67 ^0.27 run function rlk:boss/raiden/fx/p3/cut
execute if score #pt rdm matches 76..77 at @s rotated as @s rotated ~ 0 positioned ^0.69 ^0.76 ^0.23 run function rlk:boss/raiden/fx/p3/cut
execute if score #pt rdm matches 78..79 at @s rotated as @s rotated ~ 0 positioned ^0.71 ^0.9 ^0.22 run function rlk:boss/raiden/fx/p3/cut
execute if score #pt rdm matches 80..81 at @s rotated as @s rotated ~ 0 positioned ^0.77 ^1.35 ^0.24 run function rlk:boss/raiden/fx/p3/cut
execute if score #pt rdm matches 82..83 at @s rotated as @s rotated ~ 0 positioned ^0.7 ^1.79 ^0.17 run function rlk:boss/raiden/fx/p3/cut
execute if score #pt rdm matches 84..85 at @s rotated as @s rotated ~ 0 positioned ^0.7 ^1.8 ^0.18 run function rlk:boss/raiden/fx/p3/cut
execute at @s rotated as @s rotated ~ 0 positioned ^0.5 ^0.49 ^0.25 run function rlk:boss/raiden/fx/snd/p3/cut
