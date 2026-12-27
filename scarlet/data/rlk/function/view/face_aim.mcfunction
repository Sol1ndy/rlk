# 가드의 몸 (@s = 플레이어; view/aim · face_lock): 고른 적(rlk_lock)을, 없으면 조준점(rlk_aim)을 바라본다
execute if function rlk:view/face_tg run return 0
execute as @e[tag=rlk_av,limit=1] at @s anchored eyes facing entity @e[tag=rlk_aim,limit=1] feet run rotate @s ~ ~
