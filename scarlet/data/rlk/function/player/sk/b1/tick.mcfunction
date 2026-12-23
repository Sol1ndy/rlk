# 퍼니싱 엣지의 틱 (@s = 플레이어, at 몸 rotated ~ 0)
execute if score #t sk matches 1 run function rlk:player/sk/fx/b1_w
execute if score #t sk matches 2 run function rlk:char/motion/tint/half
execute if score #t sk matches 10 run function rlk:player/sk/fx/b1_s
execute if score #t sk matches 13 run function rlk:player/sk/b1/h1
execute if score #t sk matches 14 run function rlk:char/motion/tint/off
execute if score #t sk matches 35 run function rlk:player/sk/fx/b1_l
