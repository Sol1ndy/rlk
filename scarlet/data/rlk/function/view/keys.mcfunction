# 지금 누르고 있는 이동 키 (@s = 플레이어; view/move · combat/face · combat/key_mem · combat/key_late) → #f view(1 앞, -1 뒤) · #s view(1 왼쪽, -1 오른쪽). 마주 보는 두 키는 서로 지운다.
# 부활 직후 아직 믿지 않는 입력(#inStale view: view/input_check)은 누르지 않은 것으로 친다
scoreboard players set #f view 0
scoreboard players set #s view 0
execute if score #inStale view matches 1 run return 0
execute if predicate rlk:in_f run scoreboard players add #f view 1
execute if predicate rlk:in_b run scoreboard players remove #f view 1
execute if predicate rlk:in_l run scoreboard players add #s view 1
execute if predicate rlk:in_r run scoreboard players remove #s view 1
