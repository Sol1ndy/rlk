# 손(a2)이 떨어진다(@s = 몸): 조각은 다음 틱부터 보이고 손은 그동안에도 움직이므로 두 틱 뒤의 자리에 놓는다(자리 표의 hang)
function rlk:boss/raiden/rig3/hand/a2/off
execute if score #pt rdm matches 60..61 at @s rotated as @s rotated ~ 0 positioned ^-1.81 ^3.27 ^-0.36 run function rlk:boss/raiden/fx/p3/cut
execute if score #pt rdm matches 62..63 at @s rotated as @s rotated ~ 0 positioned ^-1.68 ^2.81 ^0.56 run function rlk:boss/raiden/fx/p3/cut
execute if score #pt rdm matches 64..65 at @s rotated as @s rotated ~ 0 positioned ^-1.32 ^2.37 ^1.32 run function rlk:boss/raiden/fx/p3/cut
execute if score #pt rdm matches 66..67 at @s rotated as @s rotated ~ 0 positioned ^-1.08 ^2.32 ^1.72 run function rlk:boss/raiden/fx/p3/cut
execute if score #pt rdm matches 68..69 at @s rotated as @s rotated ~ 0 positioned ^-1.07 ^2.43 ^1.73 run function rlk:boss/raiden/fx/p3/cut
execute if score #pt rdm matches 70..71 at @s rotated as @s rotated ~ 0 positioned ^-1.1 ^2.52 ^1.59 run function rlk:boss/raiden/fx/p3/cut
execute if score #pt rdm matches 72..73 at @s rotated as @s rotated ~ 0 positioned ^-1.09 ^2.56 ^1.44 run function rlk:boss/raiden/fx/p3/cut
execute if score #pt rdm matches 74..75 at @s rotated as @s rotated ~ 0 positioned ^-1.15 ^2.56 ^1.24 run function rlk:boss/raiden/fx/p3/cut
execute if score #pt rdm matches 76..77 at @s rotated as @s rotated ~ 0 positioned ^-1.37 ^2.79 ^0.78 run function rlk:boss/raiden/fx/p3/cut
execute if score #pt rdm matches 78..79 at @s rotated as @s rotated ~ 0 positioned ^-1.57 ^3.16 ^0.27 run function rlk:boss/raiden/fx/p3/cut
execute if score #pt rdm matches 80..81 at @s rotated as @s rotated ~ 0 positioned ^-1.65 ^3.4 ^-0.05 run function rlk:boss/raiden/fx/p3/cut
execute if score #pt rdm matches 82..83 at @s rotated as @s rotated ~ 0 positioned ^-1.68 ^3.47 ^-0.11 run function rlk:boss/raiden/fx/p3/cut
execute if score #pt rdm matches 84..85 at @s rotated as @s rotated ~ 0 positioned ^-2 ^3.61 ^-0.18 run function rlk:boss/raiden/fx/p3/cut
execute at @s rotated as @s rotated ~ 0 positioned ^-1.07 ^2.43 ^1.73 run function rlk:boss/raiden/fx/snd/p3/cut
