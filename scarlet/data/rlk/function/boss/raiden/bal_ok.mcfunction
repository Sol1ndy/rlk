# 지금 그로기가 시작되어도 되는가(@s = 몸): 1 · 3페이즈의 싸움에서만, 일어나는 중이 아닐 때. 3페이즈의 처음과 처음 쓰는 오프닝의 검기는 끊기지 않는다
execute unless score #ph rdm matches 1 unless score #ph rdm matches 6 run return fail
execute if score #rdy rdm matches 1.. run return fail
execute if score #pat rdm matches 44 if score #fvn rdm matches ..1 run return fail
execute if entity @s[tag=rlk_mb_inv] run return fail
execute if score #kd rdm matches 1..20 run return fail
return 1
