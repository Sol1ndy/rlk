# 돌기 시작한다(@s = 몸): 카메라의 줄에서 20도 넘게 벌어졌으면 줄 쪽으로, 아니면 지금 있는 쪽으로 더 벗어난다. 바로 그 줄에 있으면 아무 쪽으로나
execute at @s facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 0 positioned ^ ^ ^10 rotated as @a[tag=player,limit=1] rotated ~110 0 positioned ^ ^ ^10 if entity @s[distance=..14.142] at @s facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 0 positioned ^ ^ ^10 rotated as @a[tag=player,limit=1] rotated ~90 0 positioned ^ ^ ^10 if entity @s[distance=..14.142] run return run function rlk:boss/raiden/ai2/m/2
execute at @s facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 0 positioned ^ ^ ^10 rotated as @a[tag=player,limit=1] rotated ~-110 0 positioned ^ ^ ^10 if entity @s[distance=..14.142] run return run function rlk:boss/raiden/ai2/m/1
execute at @s facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 0 positioned ^ ^ ^10 rotated as @a[tag=player,limit=1] rotated ~91 0 positioned ^ ^ ^10 if entity @s[distance=..14.142] run return run function rlk:boss/raiden/ai2/m/1
execute at @s facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 0 positioned ^ ^ ^10 rotated as @a[tag=player,limit=1] rotated ~-91 0 positioned ^ ^ ^10 if entity @s[distance=..14.142] run return run function rlk:boss/raiden/ai2/m/2
execute store result score #t rdm run random value 0..1
execute if score #t rdm matches 0 run return run function rlk:boss/raiden/ai2/m/1
function rlk:boss/raiden/ai2/m/2
