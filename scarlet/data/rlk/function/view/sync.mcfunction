# 플레이어가 순간이동한 직후에 부른다 (@s = 플레이어): 아바타와 그 표식 둘(rlk_vmk 이동 방향 · rlk_aim 조준점)도 그 자리로 — 표식을 두고 가면
# 옛 자리의 청크와 함께 내려가 view/move 가 방향을 못 잰다(view/tick 이 없어진 표식을 새로 만들지만, 옛것이 월드에 남지 않게)
execute unless entity @e[tag=rlk_av,limit=1] run return 0
execute at @s run tp @e[tag=rlk_av,limit=1] ~ ~ ~ ~ 0
execute at @s run tp @e[tag=rlk_vmk] ~ ~ ~
execute at @s run tp @e[tag=rlk_aim] ~ ~ ~
data modify entity @e[tag=rlk_av,limit=1] Motion set value [0.0d,0.0d,0.0d]
