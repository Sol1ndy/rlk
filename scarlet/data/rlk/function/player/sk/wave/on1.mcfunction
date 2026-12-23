# 검기 1 에 닿은 적 (@s = 적, at @s): 이 검기는 다시 맞히지 않는다. 홍련의 몸에 닿으면 검기는 거기서 흩어진다
tag @s add rlk_skh1
execute if entity @s[tag=rlk_mb_body] run scoreboard players set #wvE sk 1
function rlk:player/sk/hit/on
