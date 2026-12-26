# 몸의 규칙이 쉬는 한 틱(@s = 몸, #free = 이 틱을 넣어 남은 틱): 플레이어 쪽의 규칙도 함께 쉰다
scoreboard players remove #free rdm 1
tag @s remove rlk_bodyr
execute if score #free rdm matches ..0 if score #gone rdm matches 0 run tag @s add rlk_bodyr
