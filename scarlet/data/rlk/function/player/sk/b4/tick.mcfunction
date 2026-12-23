# 템페스트의 틱 (@s = 플레이어, at 몸 rotated ~ 0): 28 ~ 55틱에 3틱마다 열 번, 64틱에 마지막 큰 베기. 28 ~ 58틱에는 몸이 보이지 않는다(클립)
execute if score #t sk matches 3 run function rlk:player/sk/fx/b4_w
execute if score #t sk matches 26 run function rlk:player/sk/fx/b4_v
execute if score #t sk matches 28 run function rlk:player/sk/fx/b4_x1
execute if score #t sk matches 36 run function rlk:player/sk/fx/b4_x2
execute if score #t sk matches 44 run function rlk:player/sk/fx/b4_x3
execute if score #t sk matches 52 run function rlk:player/sk/fx/b4_x4
scoreboard players operation #n sk = #t sk
scoreboard players remove #n sk 28
scoreboard players operation #n sk %= #3 sk
execute if score #t sk matches 28..55 if score #n sk matches 0 run function rlk:player/sk/b4/h
execute if score #t sk matches 59 run function rlk:player/sk/fx/b4_r
execute if score #t sk matches 64 run function rlk:player/sk/b4/h_end
execute if score #t sk matches 72 run function rlk:player/sk/fx/b4_l
