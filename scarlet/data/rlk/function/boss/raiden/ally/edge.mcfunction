# 플레이어가 경기장의 끝을 등지고 있어 뒤쪽 두 자리가 다 밖이면: 옆(거기서는 막지 않고 서 있기만 한다)
execute at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ facing entity @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] feet rotated ~ 0 positioned ^-2.2 ^ ^0.5 if function rlk:boss/raiden/ally/room run return run function rlk:boss/raiden/ally/home_l
execute at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ facing entity @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] feet rotated ~ 0 positioned ^2.2 ^ ^0.5 if function rlk:boss/raiden/ally/room run return run function rlk:boss/raiden/ally/home_l
return fail
