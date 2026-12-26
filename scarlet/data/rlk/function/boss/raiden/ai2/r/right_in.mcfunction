# 줄의 반대편에서 줄 쪽으로 도는 틱(@s = 몸): 10도 안이면 되돌아 나가고, 16도까지 돌아왔으면 선다
execute at @s facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 0 positioned ^ ^ ^10 rotated as @a[tag=player,limit=1] rotated ~-80 0 positioned ^ ^ ^10 if entity @s[distance=..14.142] run return run function rlk:boss/raiden/ai2/m/1
execute at @s facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 0 positioned ^ ^ ^10 rotated as @a[tag=player,limit=1] rotated ~-74 0 positioned ^ ^ ^10 if entity @s[distance=..14.142] run return run function rlk:boss/raiden/ai2/m/0
function rlk:boss/raiden/ai2/f/2
