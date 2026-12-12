# 구역 건설 (normal27_4, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -40 20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 -40 39 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -40 38 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -21 38 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -39 38 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -39 38 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 23 200 -23 27 200 -22 minecraft:calcite
execute if score #zs room matches 2 run fill 28 200 -32 32 200 -31 minecraft:calcite
execute if score #zs room matches 2 run fill 28 200 -33 32 200 -32 minecraft:gravel
execute if score #zs room matches 2 run fill 26 200 -29 27 200 -28 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 20 203 -27 20 203 -24 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 202 -40 20 202 -36 minecraft:calcite
execute if score #zs room matches 2 run fill 20 201 -30 20 201 -28 minecraft:diorite
execute if score #zs room matches 2 run fill 20 204 -24 20 206 -22 minecraft:calcite
execute if score #zs room matches 2 run fill 20 205 -26 20 207 -22 minecraft:diorite
execute if score #zs room matches 2 run fill 39 208 -40 39 210 -35 minecraft:moss_block
execute if score #zs room matches 2 run fill 39 208 -37 39 210 -32 minecraft:moss_block
execute if score #zs room matches 2 run fill 39 210 -37 39 210 -35 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 209 -27 39 210 -23 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 209 -27 39 210 -26 minecraft:prismarine
execute if score #zs room matches 2 run fill 39 210 -29 39 210 -26 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 34 205 -40 38 205 -40 minecraft:diorite
execute if score #zs room matches 2 run fill 23 201 -40 24 202 -40 minecraft:prismarine
execute if score #zs room matches 2 run fill 38 209 -40 38 210 -40 minecraft:calcite
execute if score #zs room matches 2 run fill 27 210 -40 31 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 26 201 -40 30 202 -40 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill 32 207 -40 37 207 -40 minecraft:diorite
execute if score #zs room matches 2 run fill 36 201 -21 37 202 -21 minecraft:calcite
execute if score #zs room matches 2 run fill 21 210 -21 23 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 209 -21 25 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 27 204 -21 32 204 -21 minecraft:diorite
execute if score #zs room matches 2 run fill 35 209 -21 36 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -40 38 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -21 38 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -39 38 210 -22 minecraft:air
execute if score #zs room matches 2 run fill 25 201 -39 27 201 -39 minecraft:podzol
execute if score #zs room matches 2 run fill 34 201 -39 34 201 -39 minecraft:podzol
execute if score #zs room matches 2 run fill 26 201 -38 27 201 -36 minecraft:podzol
execute if score #zs room matches 2 run fill 33 201 -38 33 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 28 201 -36 28 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 27 201 -35 27 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 29 201 -35 32 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 28 201 -39 33 201 -39 minecraft:dirt
execute if score #zs room matches 2 run fill 28 202 -39 33 202 -39 minecraft:podzol
execute if score #zs room matches 2 run fill 28 201 -38 32 201 -37 minecraft:dirt
execute if score #zs room matches 2 run fill 28 202 -38 32 202 -37 minecraft:podzol
execute if score #zs room matches 2 run fill 29 201 -36 32 201 -36 minecraft:dirt
execute if score #zs room matches 2 run fill 29 202 -36 32 202 -36 minecraft:podzol
execute if score #zs room matches 2 positioned 35 201 -35 run function rlk:room/prop/fo_pipe_z
execute if score #zs room matches 2 positioned 32 201 -22 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 2 positioned 31 201 -25 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 2 positioned 38 201 -37 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 22 201 -23 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 32 201 -26 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 26 201 -25 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 26 201 -29 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 35 201 -28 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 24 201 -22 run function rlk:room/prop/p_grass
return 3
