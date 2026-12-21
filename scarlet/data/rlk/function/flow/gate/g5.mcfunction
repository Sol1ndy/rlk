# 경기장 도착 틈: 원하는 상태로(#flG5 fl 1 닫힘 · 0 열림; 맵 gates[] / arena.gap 의 상자 x 879..881, z 33..34, 청크 (54 ~ 55, 2)).
# 그 청크가 모두 읽혀 있을 때만(아니면 fail). 닫기는 칸에 생물이 닿아 있으면 아무것도 놓지 않고 fail(맵 레인의 close), 맞추면 1.
execute in minecraft:overworld unless loaded 879 201 33 run return fail
execute in minecraft:overworld unless loaded 881 201 34 run return fail
execute if score #flG5 fl matches 1 in minecraft:overworld run return run function rlk:field/gate/arena/close
execute in minecraft:overworld run function rlk:field/gate/arena/open
return 1
