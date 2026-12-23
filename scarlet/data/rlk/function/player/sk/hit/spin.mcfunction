# 짧은 한 바퀴의 판정 (@s = 플레이어, at 몸 rotated ~ 0; 오버 드라이브): 둘레 4.2칸
function rlk:player/sk/hit/roll
function rlk:combat/melee_begin
execute as @e[tag=rlk_mob,distance=..4.2] at @s run function rlk:player/sk/hit/on
function rlk:player/sk/hit/end
