# 패턴 3 길어지는 찌르기: 16 ~ 23틱
function rlk:mboss/mv/turn {max:13}
execute if score #pt rdm matches ..21 run function rlk:boss/raiden/core/go/in
execute if score #pt rdm matches 21 at @s rotated as @s rotated ~ 0 positioned ^-0.27 ^0 ^-0.4 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:6}
execute if score #pt rdm matches 22 at @s rotated as @s rotated ~ 0 positioned ^-1.16 ^1.01 ^2.08 run function rlk:boss/raiden/fx/snd/tap
