# 슬래시의 틱 (@s = 플레이어, at 몸 rotated ~ 0). 추가타의 유예 19 ~ 40틱
execute if score #t sk matches 4 run function rlk:player/sk/fx/s2_w
execute if score #t sk matches 10 run function rlk:player/sk/go_step {v:300,n:2}
execute if score #t sk matches 13 run function rlk:player/sk/s2/h1
execute if score #t sk matches 19 run function rlk:player/sk/grace {n:22}
