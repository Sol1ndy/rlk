# 실드 브레이커의 틱 (@s = 플레이어, at 몸 rotated ~ 0)
execute if score #t sk matches 1 run function rlk:player/sk/fx/s3_w
execute if score #t sk matches 7 if score #rcG sk matches 2.. run return run function rlk:player/sk/s3/hold
execute if score #t sk matches 8 run function rlk:player/sk/go_step {v:267,n:3}
execute if score #t sk matches 13 run function rlk:player/sk/s3/h1
execute if score #t sk matches 21 run function rlk:player/sk/fx/s3_l
