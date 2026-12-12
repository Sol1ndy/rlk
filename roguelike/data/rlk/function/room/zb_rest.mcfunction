# @s = 구역 표식 (room/zone_build): 남은 조각을 이 틱에 모두 짓는다 — 미리 지은 구역이면 마지막 조각(높은 나무)만, 아니면 전부
function rlk:room/zb_slice
execute if score @s zs < #zn room run function rlk:room/zb_rest
