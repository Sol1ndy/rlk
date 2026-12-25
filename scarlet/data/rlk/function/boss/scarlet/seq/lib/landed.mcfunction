# 건너뛴 장면이 서는 틱의 앞부분 (@s = 보스의 몸): 장면이 띄워 둔 자막 · 덮개 · 화면 효과 · 빛 · 소리가 모두 그치고, 카메라가 없어지고, 달이 제자리로 간다.
# 건너뛴 그 스페이스바로 뛰지도 않는다: 뗄 때까지 무시한다(#kdJ; view/move).
scoreboard players set #sq_skd hr 99
function rlk:boss/scarlet/fx/hud/clear
execute as @a[tag=player,limit=1] run function rlk:view/post/clear
function rlk:boss/scarlet/fx/clear
stopsound @a[tag=player] hostile
function rlk:mboss/mv/stop
kill @e[type=minecraft:item_display,tag=rlk_hr_sw]
kill @e[type=minecraft:item_display,tag=rlk_hr_tr]
execute if score @s hrRigForm matches 1.. run function rlk:boss/scarlet/rig/look/form/normal
tag @s remove rlk_hr_ghost
function rlk:mboss/cam/kill
function rlk:view/moon/home
scoreboard players set #kdJ sk 1
