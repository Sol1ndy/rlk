# 관문 4: 원하는 상태로(#flG4 fl 1 닫힘 · 0 열림; 맵 gates[] / arena.gap 의 상자 x 862..871, z 159..162, 청크 (53 ~ 54, 9 ~ 10)).
# 그 청크가 모두 읽혀 있을 때만(아니면 fail). 닫기는 칸에 생물이 닿아 있으면 아무것도 놓지 않고 fail(맵 레인의 close), 맞추면 1.
execute in minecraft:overworld unless loaded 862 201 159 run return fail
execute in minecraft:overworld unless loaded 871 201 162 run return fail
execute in minecraft:overworld unless loaded 862 201 162 run return fail
execute in minecraft:overworld unless loaded 871 201 159 run return fail
execute if score #flG4 fl matches 1 in minecraft:overworld run return run function rlk:field/gate/4/close
execute in minecraft:overworld run function rlk:field/gate/4/open
return 1
