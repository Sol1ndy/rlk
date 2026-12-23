# 공중제비 차기의 판정 (@s = 플레이어, at 몸 rotated ~ 0): 앞 3.2칸, 좌우 70도
function rlk:player/sk/hit/roll
function rlk:combat/melee_begin
scoreboard players set #skA sk 7000
execute as @e[tag=rlk_mob,distance=..3.2] at @s run function rlk:player/sk/hit/try
function rlk:player/sk/hit/end
