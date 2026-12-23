# 한 바퀴 도는 베기의 판정 (@s = 플레이어, at 몸 rotated ~ 0; 크레센트 슬래시): 앞은 큰 베기와 같고(5.2칸, 좌우 100도), 빛의 고리가
# 지나가는 등 뒤도 3.9칸까지 맞는다
function rlk:player/sk/hit/roll
function rlk:combat/melee_begin
scoreboard players set #skA sk 18000
execute as @e[tag=rlk_mob,distance=..3.9] at @s run function rlk:player/sk/hit/try
scoreboard players set #skA sk 10000
execute as @e[tag=rlk_mob,distance=3.9001..5.2] at @s run function rlk:player/sk/hit/try
function rlk:player/sk/hit/end
