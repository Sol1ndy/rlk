# 트리플렛의 틱 (@s = 플레이어, at 몸 rotated ~ 0): 전진은 정한 틱의 한 틱 앞에 건다(player/sk/step). 추가타의 유예 21 ~ 42틱
execute if score #t sk matches 1 run function rlk:player/sk/fx/s1_w
execute if score #t sk matches 4 run function rlk:player/sk/go_step {v:150,n:2}
execute if score #t sk matches 6 run function rlk:player/sk/s1/h1
execute if score #t sk matches 9 run function rlk:player/sk/s1/h2
execute if score #t sk matches 14 run function rlk:player/sk/go_step {v:400,n:3}
execute if score #t sk matches 18 run function rlk:player/sk/s1/h3
execute if score #t sk matches 21 run function rlk:player/sk/grace {n:22}
