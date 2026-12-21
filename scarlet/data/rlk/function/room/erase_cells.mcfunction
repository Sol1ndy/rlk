# room/zone_erase 의 반복: 구역의 칸(q)을 지울 목록(rlk:room eq)에 올린다
execute unless data storage rlk:room q[0] run return 0
data modify storage rlk:room eq append from storage rlk:room q[0]
data remove storage rlk:room q[0]
function rlk:room/erase_cells
