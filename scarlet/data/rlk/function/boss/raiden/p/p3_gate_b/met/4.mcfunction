# 소용돌이로 던진 칼 (반대로): 4째 타가 막혔다(@s = 몸, 타격 다음 틱)
execute at @e[tag=rlk_body,limit=1] facing entity @s feet rotated ~ 0 positioned ^ ^1.34 ^0.6 rotated as @s rotated ~ 0 run function rlk:boss/raiden/fx/snd/p3/strike
execute at @e[tag=rlk_body,limit=1] facing entity @s feet rotated ~ 0 positioned ^ ^1.34 ^0.6 rotated as @s rotated ~ 0 run function rlk:boss/raiden/fx/p/sparks {n:8}
execute at @e[tag=rlk_body,limit=1] facing entity @s feet rotated ~ 0 positioned ^ ^1.34 ^0.6 rotated as @s rotated ~ 0 run function rlk:boss/raiden/fx/p/burst {r:11}
