# 그녀가 막는 소용돌이의 한 틱(@s = 그림): 아바타와 카메라의 사이에 들면 그동안 보이지 않는다
execute at @e[tag=rlk_body,limit=1] positioned ~ 202.7 ~ rotated as @a[tag=player,limit=1] rotated ~ 0 positioned ^ ^ ^-1.3 if entity @s[distance=..1.2] run return run function rlk:boss/raiden/ally/veil_on
execute at @e[tag=rlk_body,limit=1] positioned ~ 202.7 ~ rotated as @a[tag=player,limit=1] rotated ~ 0 positioned ^ ^ ^-2.5 if entity @s[distance=..1.2] run return run function rlk:boss/raiden/ally/veil_on
execute at @e[tag=rlk_body,limit=1] positioned ~ 202.7 ~ rotated as @a[tag=player,limit=1] rotated ~ 0 positioned ^ ^ ^-3.7 if entity @s[distance=..1.2] run return run function rlk:boss/raiden/ally/veil_on
execute at @e[tag=rlk_body,limit=1] positioned ~ 202.7 ~ rotated as @a[tag=player,limit=1] rotated ~ 0 positioned ^ ^ ^-4.9 if entity @s[distance=..1.2] run return run function rlk:boss/raiden/ally/veil_on
execute if entity @s[tag=rlk_rd_vh] run function rlk:boss/raiden/ally/veil_off
