# 떠 있는 한 틱(@s = 몸): 아바타의 3칸 앞, 화면의 왼쪽으로 44도 비켜선 자리로, 한 틱에 0.55칸까지 따라간다
execute at @e[tag=rlk_body,limit=1] rotated as @a[tag=player,limit=1] rotated ~-44 0 positioned ^ ^ ^3 positioned ~ 201 ~ if entity @s[distance=..0.55] if function rlk:mboss/mv/ok run return run tp @s ~ ~ ~
execute at @e[tag=rlk_body,limit=1] rotated as @a[tag=player,limit=1] rotated ~-44 0 positioned ^ ^ ^3 positioned ~ 201 ~ facing entity @s feet rotated ~ 0 positioned as @s positioned ^ ^ ^-0.55 if function rlk:mboss/mv/ok run tp @s ~ ~ ~
