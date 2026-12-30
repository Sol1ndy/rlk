# 다시 보인다(@s = 표식). 사라져 있던 것이 아니면 아무것도 쓰지 않는다: 쓰면 가던 움직임이 끊긴다
execute unless score @s hrRigS matches 1 run return 0
function rlk:boss/scarlet/rig/state/normal
data merge entity 524c4b4d-4852-4400-8000-000000000000 {view_range:2f}
data merge entity 524c4b4d-4852-4400-8000-000000000040 {view_range:2f}
