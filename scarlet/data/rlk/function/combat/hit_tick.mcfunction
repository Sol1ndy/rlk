# 평타의 판정까지 남은 틱 (@s = 플레이어; player/tick 의 끝, atkHit 1 이상일 때)
scoreboard players remove @s atkHit 1
execute if score @s atkHit matches 1.. run return 0
execute at @e[tag=rlk_body,limit=1] run function rlk:combat/strike
