# 등이 바닥에 닿은 틱(@s = 몸, core/kd/path): 먼지와 둔한 소리, 그 자리의 억새가 눌린다.
execute at @s rotated as @s rotated ~180 0 positioned ^ ^ ^0.4 positioned ~ 201.1 ~ run function rlk:boss/scarlet/fx/p/dust_ring {r:13}
execute at @s run function rlk:boss/scarlet/fx/snd/kd_land
execute at @s rotated as @s rotated ~180 0 positioned ^ ^ ^0.4 positioned ~ 201 ~ run function rlk:field/reeds/press
