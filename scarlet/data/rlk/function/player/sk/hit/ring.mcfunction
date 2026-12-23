# 한 바퀴의 큰 고리의 판정 (@s = 플레이어, at 몸 rotated ~ 0; 퍼니싱 엣지): 둘레 5.5칸, 방향은 보지 않는다
function rlk:player/sk/hit/roll
function rlk:combat/melee_begin
execute as @e[tag=rlk_mob,distance=..5.5] at @s run function rlk:player/sk/hit/on
function rlk:player/sk/hit/end
