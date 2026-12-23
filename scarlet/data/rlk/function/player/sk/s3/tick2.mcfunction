# 듀얼 브레이커의 틱 (@s = 플레이어, at 몸 rotated ~ 0)
execute if score #t sk matches 1 run function rlk:player/sk/fx/s3c_w
execute if score #t sk matches 14 run function rlk:player/sk/go_step {v:480,n:5}
execute if score #t sk matches 15 run function rlk:player/sk/fx/s3c_j
execute if score #t sk matches 21 run function rlk:player/sk/s3/h2
execute if score #t sk matches 32 run function rlk:player/sk/go_step {v:267,n:3}
execute if score #t sk matches 37 run function rlk:player/sk/s3/h3
execute if score #t sk matches 49 run function rlk:player/sk/fx/s3c_l
