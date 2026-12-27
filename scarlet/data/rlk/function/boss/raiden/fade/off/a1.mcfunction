# 손(a1)이 떨어진다(@s = 몸): 조각은 다음 틱부터 보이고 손은 그동안에도 움직이므로 두 틱 뒤의 자리에 놓는다(자리 표의 hang)
function rlk:boss/raiden/rig3/hand/a1/off
execute if score #pt rdm matches 60..61 at @s rotated as @s rotated ~ 0 positioned ^-1.27 ^3.06 ^0.16 run function rlk:boss/raiden/fx/p3/cut
execute if score #pt rdm matches 62..63 at @s rotated as @s rotated ~ 0 positioned ^-0.7 ^2.49 ^0.77 run function rlk:boss/raiden/fx/p3/cut
execute if score #pt rdm matches 64..65 at @s rotated as @s rotated ~ 0 positioned ^0.2 ^1.85 ^1.22 run function rlk:boss/raiden/fx/p3/cut
execute if score #pt rdm matches 66..67 at @s rotated as @s rotated ~ 0 positioned ^0.8 ^1.77 ^1.57 run function rlk:boss/raiden/fx/p3/cut
execute if score #pt rdm matches 68..69 at @s rotated as @s rotated ~ 0 positioned ^0.75 ^1.82 ^1.63 run function rlk:boss/raiden/fx/p3/cut
execute if score #pt rdm matches 70..71 at @s rotated as @s rotated ~ 0 positioned ^0.64 ^1.88 ^1.55 run function rlk:boss/raiden/fx/p3/cut
execute if score #pt rdm matches 72..73 at @s rotated as @s rotated ~ 0 positioned ^0.52 ^2 ^1.53 run function rlk:boss/raiden/fx/p3/cut
execute if score #pt rdm matches 74..75 at @s rotated as @s rotated ~ 0 positioned ^0.48 ^2.21 ^1.45 run function rlk:boss/raiden/fx/p3/cut
execute if score #pt rdm matches 76..77 at @s rotated as @s rotated ~ 0 positioned ^0.43 ^3.01 ^1.3 run function rlk:boss/raiden/fx/p3/cut
execute if score #pt rdm matches 78..79 at @s rotated as @s rotated ~ 0 positioned ^0.1 ^4.11 ^0.8 run function rlk:boss/raiden/fx/p3/cut
execute if score #pt rdm matches 80..81 at @s rotated as @s rotated ~ 0 positioned ^-0.36 ^4.85 ^0.17 run function rlk:boss/raiden/fx/p3/cut
execute if score #pt rdm matches 82..83 at @s rotated as @s rotated ~ 0 positioned ^-0.52 ^5 ^-0.01 run function rlk:boss/raiden/fx/p3/cut
execute if score #pt rdm matches 84..85 at @s rotated as @s rotated ~ 0 positioned ^-0.81 ^4.92 ^-0.15 run function rlk:boss/raiden/fx/p3/cut
execute at @s rotated as @s rotated ~ 0 positioned ^0.75 ^1.82 ^1.63 run function rlk:boss/raiden/fx/snd/p3/cut
