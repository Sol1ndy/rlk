# 시험의 싸움에서는 화면이 어두워지지 않는다: 순간이동처럼 허물어져 번개로 떠난다(@s = 몸)
execute if score #at rdm matches 66 at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0 positioned ~ 201 ~ run function rlk:boss/raiden/ghost/out/low
execute if score #at rdm matches 66 at @s run function rlk:boss/raiden/fx/snd/blink_out
execute if score #at rdm matches 67 run function rlk:boss/raiden/rig/hide
execute if score #at rdm matches 67 at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/rise
execute if score #at rdm matches 67 at @s run function rlk:boss/raiden/fx/snd/rise
