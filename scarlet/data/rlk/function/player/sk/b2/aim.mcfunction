# 라이징 브레이크가 떨어질 적 (@s = 플레이어; player/sk/begin, view/lock 뒤): 가까이에 고른 적(rlk_lock), 없으면 조준점 3.5칸 안의 적, 그것도 없으면 몸 앞의 적을 10칸까지
# 고른다(rlk_sk_tg: 몸이 그쪽을 보고(view/face_aim) 그 앞에 떨어진다: player/sk/b2/way)
execute if entity @e[tag=rlk_lock,limit=1] run return run tag @e[tag=rlk_lock,limit=1] add rlk_sk_tg
execute at @e[tag=rlk_aim,limit=1] run tag @e[tag=rlk_mob,distance=..3.5,sort=nearest,limit=1] add rlk_sk_tg
execute unless entity @e[tag=rlk_sk_tg,limit=1] at @e[tag=rlk_av,limit=1] rotated as @e[tag=rlk_av,limit=1] rotated ~ 0 positioned ^ ^ ^5.5 run tag @e[tag=rlk_mob,distance=..4.5,sort=nearest,limit=1] add rlk_sk_tg
execute at @e[tag=rlk_av,limit=1] unless entity @e[tag=rlk_sk_tg,distance=..10] run tag @e[tag=rlk_sk_tg] remove rlk_sk_tg
execute if entity @e[tag=rlk_sk_tg,limit=1] run function rlk:view/face_aim
