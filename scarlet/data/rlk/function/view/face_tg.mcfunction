# 아바타가 고른 적을 바라본다 (@s = 플레이어; view/face_aim · view/aim · view/lock · combat/face · player/sk/aim_far · b2/aim): 멀리 있는 적(rlk_sk_tg: 쇼크 웨이브 · 라이징 브레이크),
# 없으면 가까운 적(rlk_lock; 6.5칸을 벗어나면 놓는다). 1 = 고른 적이 있다
execute if entity @e[tag=rlk_sk_tg,limit=1] as @e[tag=rlk_av,limit=1] at @s facing entity @e[tag=rlk_sk_tg,limit=1] feet run rotate @s ~ 0
execute if entity @e[tag=rlk_sk_tg,limit=1] run return 1
execute if entity @e[tag=rlk_lock,limit=1] at @e[tag=rlk_av,limit=1] unless entity @e[tag=rlk_lock,distance=..6.5] run tag @e[tag=rlk_lock] remove rlk_lock
execute unless entity @e[tag=rlk_lock,limit=1] run return fail
execute as @e[tag=rlk_av,limit=1] at @s facing entity @e[tag=rlk_lock,limit=1] feet run rotate @s ~ 0
return 1
