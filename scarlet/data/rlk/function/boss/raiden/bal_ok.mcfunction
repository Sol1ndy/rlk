# 지금 그로기가 시작되어도 되는가(@s = 몸): 1 · 3페이즈의 싸움에서만, 일어나는 중이 아닐 때. 3페이즈의 처음과 봉인이 풀린 뒤의 한 번은 끊기지 않는다
execute unless score #ph rdm matches 1 unless score #ph rdm matches 6 run return fail
execute if score #rdy rdm matches 1.. run return fail
execute if score #pat rdm matches 44 run return fail
execute if entity @s[tag=rlk_mb_inv] run return fail
execute if score #kd rdm matches 1..20 run return fail
# 3페이즈에서 막아서 무너뜨렸으면 멎어 있는 동안은 기다린다: 물음은 한 번 거절되고(꼬리표 rlk_bal_pend), 세상이 다시 가는 첫 틱에 시작된다. 바로 시작하면 막은 팔과 소용돌이가 그 틱에 사라진다
execute if score #ph rdm matches 6 if score #skc rdm matches 0 unless entity @s[tag=rlk_bal_pend] run return fail
return 1
