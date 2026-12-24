# 라이징 브레이크가 떨어질 적 (@s = 플레이어; player/sk/begin, combat/face 뒤): 가까이에 고른 적(rlk_lock), 없으면 이동 키로 정한 쪽(#fk view 1)의 적. 키가 없으면 조준점 3.5칸 안의 적,
# 화면이 보는 쪽의 적, 몸 앞의 적의 차례로 10칸까지 고른다(rlk_sk_tg: 몸이 그쪽을 보고(view/face_tg) 그 앞에 떨어진다: player/sk/b2/way)
execute if entity @e[tag=rlk_lock,limit=1] run return run tag @e[tag=rlk_lock,limit=1] add rlk_sk_tg
execute if score #fk view matches 1 at @e[tag=rlk_av,limit=1] rotated as @e[tag=rlk_av,limit=1] rotated ~ 0 run function rlk:view/lock_far
execute if score #fk view matches 0 at @e[tag=rlk_aim,limit=1] run tag @e[tag=rlk_mob,distance=..3.5,sort=nearest,limit=1] add rlk_sk_tg
# 10칸보다 먼 것은 그때마다 놓는다: 남겨 두면 다음 차례(몸 앞의 적)를 막고 끝에 지워져 아무도 고르지 못한다
execute at @e[tag=rlk_av,limit=1] unless entity @e[tag=rlk_sk_tg,distance=..10] run tag @e[tag=rlk_sk_tg] remove rlk_sk_tg
# 조준점이 비켜 갔으면 화면이 보는 쪽의 먼 적
execute if score #fk view matches 0 unless entity @e[tag=rlk_sk_tg,limit=1] at @e[tag=rlk_av,limit=1] rotated as @s rotated ~ 0 run function rlk:view/lock_far
execute at @e[tag=rlk_av,limit=1] unless entity @e[tag=rlk_sk_tg,distance=..10] run tag @e[tag=rlk_sk_tg] remove rlk_sk_tg
execute if score #fk view matches 0 unless entity @e[tag=rlk_sk_tg,limit=1] at @e[tag=rlk_av,limit=1] rotated as @e[tag=rlk_av,limit=1] rotated ~ 0 positioned ^ ^ ^5.5 run tag @e[tag=rlk_mob,distance=..4.5,sort=nearest,limit=1] add rlk_sk_tg
execute at @e[tag=rlk_av,limit=1] unless entity @e[tag=rlk_sk_tg,distance=..10] run tag @e[tag=rlk_sk_tg] remove rlk_sk_tg
execute if entity @e[tag=rlk_sk_tg,limit=1] run function rlk:view/face_tg
