# 쇼크 웨이브의 조준 (@s = 플레이어; player/sk/begin, view/lock 뒤): 가까이에 고른 적(rlk_lock)이 없으면 조준점 3.5칸 안의 적을 22칸까지 고른다
# (rlk_sk_tg: 몸이 그쪽을 보고(view/face_aim) 검기도 그쪽으로 난다: player/sk/wave/new)
execute if entity @e[tag=rlk_lock,limit=1] run return run tag @e[tag=rlk_lock,limit=1] add rlk_sk_tg
execute at @e[tag=rlk_aim,limit=1] run tag @e[tag=rlk_mob,distance=..3.5,sort=nearest,limit=1] add rlk_sk_tg
execute at @e[tag=rlk_av,limit=1] unless entity @e[tag=rlk_sk_tg,distance=..22] run tag @e[tag=rlk_sk_tg] remove rlk_sk_tg
execute if entity @e[tag=rlk_sk_tg,limit=1] run function rlk:view/face_aim
