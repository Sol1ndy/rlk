# 가드의 몸 (@s = 플레이어; view/aim · face_lock): 고른 적(rlk_lock)을, 없으면 조준점(rlk_aim)을 바라본다
execute if function rlk:view/face_tg run return 0
# 막기가 이어지는 동안은 한 틱에 남은 각도의 반씩 돈다: 고른 적을 놓을 때와 공격한 뒤 다시 설 때 몸이 튀지 않는다(지금 보는 쪽과 조준점 쪽을 더한 쪽)
execute if score @s pmClip matches 31 as @e[tag=rlk_av,limit=1] at @s facing entity @e[tag=rlk_aim,limit=1] feet rotated ~ 0 positioned ^ ^ ^8 rotated as @s rotated ~ 0 positioned ^ ^ ^8 facing entity @s feet run return run rotate @s ~180 0
execute as @e[tag=rlk_av,limit=1] at @s anchored eyes facing entity @e[tag=rlk_aim,limit=1] feet run rotate @s ~ ~
