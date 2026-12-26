# 공터 4 에서 싸울 채비가 되었나 (@s = 플레이어; flow/zone/wait) → 1: 이동 키를 10틱 잇달아 누르고 있거나(#flMv fl) 베타 · 버스트 스킬을 쓰는 중.
# 채팅 · 보관함 · 메뉴를 연 동안에는 이동 키가 눌리지 않은 것으로 온다
execute if score #id sk matches 1.. run return 1
scoreboard players add #flMv fl 1
execute unless predicate rlk:in_f unless predicate rlk:in_b unless predicate rlk:in_l unless predicate rlk:in_r run scoreboard players set #flMv fl 0
execute if score #flMv fl matches 10.. run return 1
return fail
