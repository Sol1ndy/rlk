# 큰 베기의 판정 (@s = 플레이어, at 몸 rotated ~ 0): 둘레 5.2칸, 왼쪽 100도에서 앞을 지나 칼이 지나가는 오른쪽 뒤 150도까지
function rlk:player/sk/hit/roll
execute rotated ~25 0 run function rlk:combat/melee_begin
scoreboard players set #skA sk 12500
execute as @e[tag=rlk_mob,distance=..5.2] at @s run function rlk:player/sk/hit/try
function rlk:player/sk/hit/end
