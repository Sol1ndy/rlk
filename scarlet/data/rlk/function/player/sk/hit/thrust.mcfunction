# 찌르기의 판정 (@s = 플레이어, at 몸 rotated ~ 0; 트리플렛의 첫째 · 둘째): 앞 4.8칸, 좌우 35도
function rlk:player/sk/hit/roll
function rlk:combat/melee_begin
scoreboard players set #skA sk 3500
execute as @e[tag=rlk_mob,distance=..4.8] at @s run function rlk:player/sk/hit/try
function rlk:player/sk/hit/end
