# 지금 그로기가 시작되어도 되는가(@s = 몸): 1페이즈의 싸움에서만, 일어나는 중이 아닐 때
execute unless score #ph rdm matches 1 run return fail
execute if entity @s[tag=rlk_mb_inv] run return fail
execute if score #kd rdm matches 1..20 run return fail
return 1
