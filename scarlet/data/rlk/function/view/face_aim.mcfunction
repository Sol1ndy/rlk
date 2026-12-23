# 아바타가 고른 적(rlk_lock: view/lock)을, 없으면 조준점(rlk_aim)을 바라본다 (@s = 플레이어). 고른 적은 6.5칸을 벗어나면 놓는다
# 쇼크 웨이브는 멀리 있는 적도 본다(rlk_sk_tg: player/sk/aim_far)
execute if entity @e[tag=rlk_sk_tg,limit=1] run return run execute as @e[tag=rlk_av,limit=1] at @s facing entity @e[tag=rlk_sk_tg,limit=1] feet run rotate @s ~ 0
execute if entity @e[tag=rlk_lock,limit=1] at @e[tag=rlk_av,limit=1] unless entity @e[tag=rlk_lock,distance=..6.5] run tag @e[tag=rlk_lock] remove rlk_lock
execute if entity @e[tag=rlk_lock,limit=1] run return run execute as @e[tag=rlk_av,limit=1] at @s facing entity @e[tag=rlk_lock,limit=1] feet run rotate @s ~ 0
execute as @e[tag=rlk_av,limit=1] at @s anchored eyes facing entity @e[tag=rlk_aim,limit=1] feet run rotate @s ~ ~
