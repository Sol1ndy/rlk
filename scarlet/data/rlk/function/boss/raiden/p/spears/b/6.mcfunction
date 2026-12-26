# 패턴 18 번개 창 다섯, 내려찍기: 48 ~ 55틱
function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..54 run function rlk:boss/raiden/p2/glide/hold
execute if score #pt rdm matches 50 run function rlk:boss/raiden/proj/spear/throw/4
execute at @s if score #pt rdm matches 55 run function rlk:boss/raiden/p/spears/k/55
