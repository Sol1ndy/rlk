# 빈손으로 서 있는 틱(@s = 몸): 갈라진 원판이 떨어지는 것까지 보고, 그 뒤로는 서 있는다. 돌지 않는다: 떨어진 조각과 칼이 그 자리에 있다
execute if score #stg rdm matches 1.. run return run function rlk:boss/raiden/p3/opn/on
execute unless score @s rdRigC matches 95 run function rlk:boss/raiden/rig3/play/p3_bare
