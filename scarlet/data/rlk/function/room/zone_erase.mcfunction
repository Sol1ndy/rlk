# 구역 지우기 (@s = 구역 표식, room/clear): 칸마다 구덩이(y 186~198) · 바닥판 복구 · 방(y 200~230) — room/erase_cell
# round Z: 한 맵을 한 틱에 다 지우지 않는다. 칸을 지울 목록(rlk:room eq)에 올리고 room/eq_tick 이 한 틱에 한 칸씩 지운다.
# 새 맵이 그 자리를 쓰기 전에는 room/zone_clean 이 그 구역 자리와 둘레 한 칸을 먼저 지운다
execute unless data entity @s data.cells run return run function rlk:room/zone_erase_old with entity @s data
data modify storage rlk:room q set from entity @s data.cells
function rlk:room/erase_cells
schedule function rlk:room/eq_tick 1t
