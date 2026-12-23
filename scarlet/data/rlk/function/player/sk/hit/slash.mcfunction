# 큰 베기의 판정 (@s = 플레이어, at 몸 rotated ~ 0): 둘레 5.2칸, 좌우 100도
function rlk:player/sk/hit/roll
function rlk:combat/melee_begin
scoreboard players set #skA sk 10000
execute as @e[tag=rlk_mob,distance=..5.2] at @s run function rlk:player/sk/hit/try
function rlk:player/sk/hit/end
