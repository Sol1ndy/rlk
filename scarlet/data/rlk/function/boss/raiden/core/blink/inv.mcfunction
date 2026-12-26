# 보이지만 아직 맞지 않는 한 틱(@s = 몸, #inv = 남은 틱)
scoreboard players remove #inv rdm 1
execute if score #inv rdm matches ..0 run tag @s remove rlk_mb_inv
