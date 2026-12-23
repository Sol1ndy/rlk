# 검기의 판정 (@s = 표식, at @s): 빗금은 둘레 2.4칸, 세로 검기는 둘레 2칸 · 높이 4칸. 검기 하나는 적 하나를 한 번만 맞힌다(rlk_skh<k>). 작은 적은 뚫고 지나간다
execute if entity @s[tag=rlk_sk_w1] if entity @e[tag=rlk_mob,tag=!rlk_skh1,distance=..2.4,limit=1] run function rlk:player/sk/wave/h1
execute if entity @s[tag=rlk_sk_w2] if entity @e[tag=rlk_mob,tag=!rlk_skh2,distance=..2.4,limit=1] run function rlk:player/sk/wave/h2
execute unless entity @s[tag=rlk_sk_w3] run return 0
execute if entity @e[tag=rlk_mob,tag=!rlk_skh3,distance=..2,limit=1] run return run function rlk:player/sk/wave/h3
execute positioned ~ ~1.8 ~ if entity @e[tag=rlk_mob,tag=!rlk_skh3,distance=..2,limit=1] run function rlk:player/sk/wave/h3
