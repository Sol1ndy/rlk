# 충격파의 판정 (@s = 플레이어, at 몸 rotated ~ 0; 라이징 브레이크): 발 앞 1.3칸을 가운데로 둘레 5칸
function rlk:player/sk/hit/roll
execute positioned ^ ^ ^1.3 run function rlk:combat/melee_begin
execute positioned ^ ^ ^1.3 as @e[tag=rlk_mob,distance=..5] at @s run function rlk:player/sk/hit/on
function rlk:player/sk/hit/end
