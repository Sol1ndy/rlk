# 빠르게 네 번 베기: 1째 타가 막혔다(@s = 몸, 타격 다음 틱)
execute at @e[tag=rlk_body,limit=1] facing entity @s feet rotated ~ 0 positioned ^ ^1.31 ^0.6 rotated as @s rotated ~ 0 run function rlk:boss/raiden/fx/snd/p2/strike_g
execute at @e[tag=rlk_body,limit=1] facing entity @s feet rotated ~ 0 positioned ^ ^1.31 ^0.6 rotated as @s rotated ~ 0 run function rlk:boss/raiden/fx/p/sparks {n:5}
execute at @e[tag=rlk_body,limit=1] facing entity @s feet rotated ~ 0 positioned ^ ^1.31 ^0.6 rotated as @s rotated ~ 0 run function rlk:boss/raiden/fx/p/burst {r:6}
