# 오버 드라이브의 틱 (@s = 플레이어, at 몸 rotated ~ 0). 붉게 물든 몸은 버프의 시계가 되돌린다(player/sk/od/tick)
execute if score #t sk matches 1 run function rlk:player/sk/fx/b3_w
execute if score #t sk matches 4 run function rlk:player/sk/b3/h1
execute if score #t sk matches 13 run function rlk:player/sk/fx/b3_l
execute if score #t sk matches 16 run function rlk:player/sk/fx/b3_g
execute if score #t sk matches 16 run function rlk:char/motion/tint/red
execute if score #t sk matches 20 run function rlk:char/motion/tint/half
