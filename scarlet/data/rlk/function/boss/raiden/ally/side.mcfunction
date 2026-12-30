# 화면의 오른쪽(보는 쪽 = 카메라가 보는 쪽). 라이덴이 거기 있으면 아니다
execute at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ rotated as @a[tag=player,limit=1] rotated ~ 0 positioned ^-2.2 ^ ^-1 unless entity @e[type=minecraft:husk,tag=rlk_mb_body,limit=1,distance=..2] if function rlk:boss/raiden/ally/room run return 1
return fail
