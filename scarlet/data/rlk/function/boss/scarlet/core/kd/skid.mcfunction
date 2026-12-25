# 등으로 쓸리는 틱(@s = 몸, core/kd/path; 날아온 길이 2칸 이상일 때): 밀려나는 먼지와 뜯긴 억새 · 꽃잎이 잦아들고, 긁히는 소리가 세 번. 지나간 자리의 억새가 눌린다.
execute if score #kdm hr matches 13 at @s rotated as @s rotated ~180 0 positioned ^ ^ ^0.6 positioned ~ 201 ~ run function rlk:boss/scarlet/fx/p/skid {r:10}
execute if score #kdm hr matches 15 at @s rotated as @s rotated ~180 0 positioned ^ ^ ^0.6 positioned ~ 201 ~ run function rlk:boss/scarlet/fx/p/skid {r:9}
execute if score #kdm hr matches 17 at @s rotated as @s rotated ~180 0 positioned ^ ^ ^0.6 positioned ~ 201 ~ run function rlk:boss/scarlet/fx/p/skid {r:7}
execute if score #kdm hr matches 19 at @s rotated as @s rotated ~180 0 positioned ^ ^ ^0.6 positioned ~ 201 ~ run function rlk:boss/scarlet/fx/p/skid {r:5}
execute if score #kdm hr matches 21 at @s rotated as @s rotated ~180 0 positioned ^ ^ ^0.6 positioned ~ 201 ~ run function rlk:boss/scarlet/fx/p/skid {r:3}
execute if score #kdm hr matches 13 at @s run function rlk:boss/scarlet/fx/snd/kd_slide
execute if score #kdm hr matches 16 at @s run function rlk:boss/scarlet/fx/snd/kd_slide
execute if score #kdm hr matches 19 at @s run function rlk:boss/scarlet/fx/snd/kd_slide
execute at @s rotated as @s rotated ~180 0 positioned ^ ^ ^0.4 positioned ~ 201 ~ run function rlk:field/reeds/press
