# 손(a3)이 떨어진다(@s = 몸): 조각은 다음 틱부터 보이고 손은 그동안에도 움직이므로 두 틱 뒤의 자리에 놓는다(자리 표의 hang)
function rlk:boss/raiden/rig3/hand/a3/off
execute if score #pt rdm matches 60..61 at @s rotated as @s rotated ~ 0 positioned ^1.64 ^2.45 ^-0.06 run function rlk:boss/raiden/fx/p3/cut
execute if score #pt rdm matches 62..63 at @s rotated as @s rotated ~ 0 positioned ^1.3 ^2.13 ^0.93 run function rlk:boss/raiden/fx/p3/cut
execute if score #pt rdm matches 64..65 at @s rotated as @s rotated ~ 0 positioned ^0.96 ^1.79 ^1.66 run function rlk:boss/raiden/fx/p3/cut
execute if score #pt rdm matches 66..67 at @s rotated as @s rotated ~ 0 positioned ^0.89 ^1.65 ^1.9 run function rlk:boss/raiden/fx/p3/cut
execute if score #pt rdm matches 68..69 at @s rotated as @s rotated ~ 0 positioned ^0.91 ^1.64 ^1.84 run function rlk:boss/raiden/fx/p3/cut
execute if score #pt rdm matches 70..71 at @s rotated as @s rotated ~ 0 positioned ^0.95 ^1.67 ^1.65 run function rlk:boss/raiden/fx/p3/cut
execute if score #pt rdm matches 72..73 at @s rotated as @s rotated ~ 0 positioned ^0.95 ^1.71 ^1.5 run function rlk:boss/raiden/fx/p3/cut
execute if score #pt rdm matches 74..75 at @s rotated as @s rotated ~ 0 positioned ^1.03 ^1.8 ^1.41 run function rlk:boss/raiden/fx/p3/cut
execute if score #pt rdm matches 76..77 at @s rotated as @s rotated ~ 0 positioned ^1.31 ^2.28 ^1.18 run function rlk:boss/raiden/fx/p3/cut
execute if score #pt rdm matches 78..79 at @s rotated as @s rotated ~ 0 positioned ^1.56 ^3.15 ^0.64 run function rlk:boss/raiden/fx/p3/cut
execute if score #pt rdm matches 80..81 at @s rotated as @s rotated ~ 0 positioned ^1.62 ^3.88 ^0.07 run function rlk:boss/raiden/fx/p3/cut
execute if score #pt rdm matches 82..83 at @s rotated as @s rotated ~ 0 positioned ^1.61 ^4.08 ^-0.09 run function rlk:boss/raiden/fx/p3/cut
execute if score #pt rdm matches 84..85 at @s rotated as @s rotated ~ 0 positioned ^1.53 ^4.32 ^-0.18 run function rlk:boss/raiden/fx/p3/cut
execute at @s rotated as @s rotated ~ 0 positioned ^0.91 ^1.64 ^1.84 run function rlk:boss/raiden/fx/snd/p3/cut
