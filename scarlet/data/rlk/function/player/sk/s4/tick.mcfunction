# 쇼크 웨이브의 틱 (@s = 플레이어, at 몸 rotated ~ 0). 추가타의 유예 18 ~ 38틱
execute if score #t sk matches 6 run function rlk:player/sk/fx/s4_h1
execute if score #t sk matches 6 run function rlk:player/sk/wave/new {k:1}
execute if score #t sk matches 14 run function rlk:player/sk/fx/s4_h2
execute if score #t sk matches 14 run function rlk:player/sk/wave/new {k:2}
execute if score #t sk matches 18 run function rlk:player/sk/grace {n:21}
