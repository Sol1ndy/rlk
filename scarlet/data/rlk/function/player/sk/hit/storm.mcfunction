# 일대를 덮는 검광의 판정 (@s = 플레이어, at 몸 rotated ~ 0; 템페스트): 둘레 9칸, 공중에 뜬 적도(높이 8칸쯤까지)
function rlk:player/sk/hit/roll
function rlk:combat/melee_begin
tag @e[tag=rlk_mob,distance=..9] add rlk_sk_c
execute positioned ~ ~4 ~ run tag @e[tag=rlk_mob,distance=..8.1] add rlk_sk_c
execute as @e[tag=rlk_sk_c] at @s run function rlk:player/sk/hit/on
tag @e[tag=rlk_sk_c] remove rlk_sk_c
function rlk:player/sk/hit/end
