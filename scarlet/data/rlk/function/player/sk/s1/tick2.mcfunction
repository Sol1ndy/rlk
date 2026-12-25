# 쿼드러플렛의 틱 (@s = 플레이어, at 몸 rotated ~ 0): 웅크림 1 ~ 3 · 발을 떼기 4 · 공중 5 ~ 12 · 앞발이 닿으며 타격 13 · 미끄러짐 14 ~ 16. 뜨는 것은 리그뿐이고 몸(마네킹)은
# 바닥에 있다: 카메라가 오르내리지 않는다. 적이 코앞(2.3칸)이면 웅크리며 조금 물러나고(2 · 3틱) 떠 있는 동안은 그 앞에서 기다린다: 찌르는 네 틱(10 ~ 13)에 나아갈 자리를 남긴다.
# 1.9칸 안에서는 더 나아가지 않는다: 뻗은 손이 적의 가슴 앞까지 온다
execute if score #t sk matches 1 run function rlk:player/sk/fx/s1b_w
execute if score #t sk matches 1..2 positioned ^ ^ ^1.2 if entity @e[tag=rlk_mob,distance=..1.1] run function rlk:player/sk/go_step {v:-200,n:1}
execute if score #t sk matches 4 run function rlk:player/sk/fx/s1b_j
execute if score #t sk matches 4..8 positioned ^ ^ ^1.2 unless entity @e[tag=rlk_mob,distance=..1.1] run function rlk:player/sk/go_step {v:120,n:1}
execute if score #t sk matches 9..12 positioned ^ ^ ^0.95 unless entity @e[tag=rlk_mob,distance=..0.95] run function rlk:player/sk/go_step {v:120,n:1}
execute if score #t sk matches 13 run function rlk:player/sk/s1/h4
execute if score #t sk matches 14 run function rlk:player/sk/s1/slide
execute if score #t sk matches 15 positioned ^ ^ ^0.95 unless entity @e[tag=rlk_mob,distance=..0.95] run function rlk:player/sk/go_step {v:40,n:1}
