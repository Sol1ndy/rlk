# 멀리 뻗는 찌르기의 판정 (@s = 플레이어, at 몸 rotated ~ 0; 트리플렛의 셋째 · 쿼드러플렛): 앞 4.8칸은 보통 찌르기처럼 좌우 35도,
# 그 너머 빛줄기가 닿는 6.2칸까지는 빛줄기 폭만큼 좌우 12도
function rlk:player/sk/hit/roll
function rlk:combat/melee_begin
scoreboard players set #skA sk 3500
execute as @e[tag=rlk_mob,distance=..4.8] at @s run function rlk:player/sk/hit/try
scoreboard players set #skA sk 1200
execute as @e[tag=rlk_mob,distance=4.8001..6.2] at @s run function rlk:player/sk/hit/try
function rlk:player/sk/hit/end
