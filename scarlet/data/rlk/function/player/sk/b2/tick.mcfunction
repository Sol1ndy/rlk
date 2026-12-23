# 라이징 브레이크의 틱 (@s = 플레이어, at 몸 rotated ~ 0). 몸의 이동은 player/sk/b2/air
execute if score #t sk matches 1 run function rlk:player/sk/fx/b2_w
execute if score #t sk matches 3 run function rlk:player/sk/fx/b2_j
execute if score #t sk matches 13 run function rlk:player/sk/fx/b2_c
execute if score #t sk matches 14 run function rlk:char/motion/tint/half
execute if score #t sk matches 26 run function rlk:player/sk/fx/b2_f
execute if score #t sk matches 34 run function rlk:player/sk/b2/h1
execute if score #t sk matches 35 run function rlk:char/motion/tint/off
