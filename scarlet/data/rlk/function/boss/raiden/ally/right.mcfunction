# 화면에서 본 제자리(ally/side)가 막혔으면: 라이덴 쪽에서 본 플레이어의 오른쪽 -> 1(표식 TO), 아니면 실패
execute at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ facing entity @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] feet rotated ~ 0 positioned ^-2.2 ^ ^-1 if function rlk:boss/raiden/ally/room run return 1
return fail
