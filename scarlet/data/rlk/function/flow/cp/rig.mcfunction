# 그녀의 몸 (@s = 표식, at @s; flow/cp/on, 부품이 없어졌으면 flow/cp/wrist). 보스의 정리(rlk_mb_aux)가 지우지 않게 그 태그는 뗀다
function rlk:boss/scarlet/rig/spawn
tag @e[type=minecraft:item_display,tag=rlk_hr_part] remove rlk_mb_aux
tag @e[type=minecraft:item_display,tag=rlk_hr_part] remove rlk_mb_part
function rlk:boss/scarlet/rig/look/form/normal
function rlk:boss/scarlet/rig/play/op_stand
