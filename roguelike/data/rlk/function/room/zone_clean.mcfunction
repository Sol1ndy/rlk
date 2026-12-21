# @s = 구역 표식, 이 구역에 무엇이든 짓기 직전 (room/zone_build · room/zone_pre): 지난 맵의 칸 가운데 아직 안 지운 것(rlk:room eq)이
# 이 구역의 칸들(나루카미 맵의 첫 구역은 던전 전체를 덮는 띠)이나 그 둘레 20칸에 걸쳐 있으면 지금 지운다 — 새 구역이 옛 블록 위에
# 지어지거나, 벽 바로 너머에 옛 맵의 높은 나무가 남아 보이는 일이 없게. 더 먼 칸은 room/eq_tick 이 한 틱에 한 칸씩 지운다
execute unless data storage rlk:room eq[0] run return 0
# 이 구역 칸들을 감싸는 범위(#nx0..#nx1, #nz0..#nz1). 칸 기록이 없는 옛 구역은 구역 범위
execute store result score #nx0 tmp run data get entity @s data.x0
execute store result score #nx1 tmp run data get entity @s data.x1
execute store result score #nz0 tmp run data get entity @s data.z0
execute store result score #nz1 tmp run data get entity @s data.z1
data modify storage rlk:room eqs set value []
data modify storage rlk:room eqs set from entity @s data.cells
function rlk:room/zone_clean_bb
scoreboard players remove #nx0 tmp 20
scoreboard players remove #nz0 tmp 20
scoreboard players add #nx1 tmp 20
scoreboard players add #nz1 tmp 20
data modify storage rlk:room eqs set from storage rlk:room eq
data modify storage rlk:room eq set value []
function rlk:room/eq_near
