# 지난 맵 지우기 (room/zone_erase 가 예약; 런이 끝난 뒤에도 돈다): 한 틱에 한 칸. 목록이 비면 멈춘다
execute unless data storage rlk:room eq[0] run return 0
execute in minecraft:overworld run function rlk:room/erase_cell with storage rlk:room eq[0]
data remove storage rlk:room eq[0]
# 새 맵의 닫힌 문은 두 벽 두께라 건너편 절반이 아직 안 지은 구역의 칸에 있다: 방금 지운 칸이 그 절반을 지웠을 수 있으니 문을 다시 그린다
execute if score #active room matches 1 in minecraft:overworld as @e[tag=rlk_door,scores={dst=1..}] run function rlk:room/door_draw
execute if data storage rlk:room eq[0] run schedule function rlk:room/eq_tick 1t
