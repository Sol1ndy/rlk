# 표시가 있는 동안 rlk:tick 이 틱마다 부른다(홍련의 줄 뒤). 장면이 이번 틱에 tick 을 불렀으면 할 일이 없다
execute if score #spL sk matches 1 run return run scoreboard players set #spL sk 0
scoreboard players add #spT sk 1
# 장면이 끝나 가거나 멈췄다: 되돌아가던 원은 마저 되돌리고 흐려진다
execute if score #spS sk matches 4 if score #spT sk matches ..3 run return 0
execute if score #spS sk matches 2..4 run return run function rlk:view/skip/out
# 번쩍임 · 흐려짐이 끝나면 없앤다
execute if score #spS sk matches 5 if score #spT sk matches ..5 run return 0
execute if score #spS sk matches 6 if score #spT sk matches ..4 run return 0
function rlk:view/skip/hide
