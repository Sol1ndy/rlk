# 패턴 18 번개 창 다섯, 내려찍기: 8 ~ 15틱
function rlk:mboss/mv/turn {max:12}
function rlk:boss/raiden/p2/glide/hold
execute if score #pt rdm matches 9 run function rlk:boss/raiden/proj/spear/form/0
execute if score #pt rdm matches 11 run function rlk:boss/raiden/proj/spear/form/1
execute if score #pt rdm matches 13 run function rlk:boss/raiden/proj/spear/form/2
execute if score #pt rdm matches 15 run function rlk:boss/raiden/proj/spear/form/3
