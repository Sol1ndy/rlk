# 길을 재는 표식이 반 칸 나간다(@s = 표식, 그 자리와 방향)
execute if score #kds rdm matches 12.. run return 0
execute positioned ^ ^ ^0.5 unless function rlk:mboss/mv/ok run return 0
tp @s ^ ^ ^0.5
scoreboard players add #kds rdm 1
execute at @s run function rlk:boss/raiden/core/kd/probe
