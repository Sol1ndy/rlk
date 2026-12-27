# 화면의 왼쪽으로 도는 틱(@s = 몸): 40도에서 선다
execute at @s facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 0 positioned ^ ^ ^10 rotated as @a[tag=player,limit=1] rotated ~-130 0 positioned ^ ^ ^10 if entity @s[distance=..14.142] at @s facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 0 positioned ^ ^ ^10 rotated as @a[tag=player,limit=1] rotated ~-90 0 positioned ^ ^ ^10 if entity @s[distance=..14.142] run return run function rlk:boss/raiden/ai3/m/0
execute at @s facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 0 positioned ^ ^ ^10 rotated as @a[tag=player,limit=1] rotated ~102 0 positioned ^ ^ ^10 if entity @s[distance=..14.142] run return run function rlk:boss/raiden/ai3/r/right_in
function rlk:boss/raiden/ai3/f/2
