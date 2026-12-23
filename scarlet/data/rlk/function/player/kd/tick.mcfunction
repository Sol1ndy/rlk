# 넉다운의 시계 (@s = 플레이어; player/tick, #kd 1 이상인 매 틱, char/motion/tick 바로 뒤). #kd 1 넘어지는 중 · 2 누워 있음 · 3 천천히 · 4 빠르게 일어나는 중
scoreboard players add #kdT sk 1
execute if score #kd sk matches 1 run return run function rlk:player/kd/fall
execute if score #kd sk matches 2 run return run function rlk:player/kd/lie
execute if score #kd sk matches 4 if score #kdT sk matches 1 at @e[tag=rlk_body,limit=1] rotated ~ 0 run function rlk:player/sk/fx/kd_kip
execute if score #kd sk matches 3 if score #kdT sk matches 34.. run return run function rlk:player/kd/up
execute if score #kd sk matches 4 if score #kdT sk matches 13.. run function rlk:player/kd/up
