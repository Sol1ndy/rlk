# 오른쪽이 막혔으면 왼쪽, 화면에서 본 것부터(거기서는 막지 않고 서 있기만 한다)
execute at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ rotated as @a[tag=player,limit=1] rotated ~ 0 positioned ^2.2 ^ ^-1 if function rlk:boss/raiden/ally/room run return 1
execute at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ facing entity @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] feet rotated ~ 0 positioned ^2.2 ^ ^-1 if function rlk:boss/raiden/ally/room run return 1
return fail
