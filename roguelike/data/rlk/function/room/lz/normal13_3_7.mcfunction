# 구역 건설 (normal13_3, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -40 19 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -40 18 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -21 18 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -39 18 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -39 18 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 1 200 -33 4 200 -30 minecraft:gravel
execute if score #zs room matches 2 run fill 12 200 -32 13 200 -31 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 6 200 -23 10 200 -22 minecraft:gravel
execute if score #zs room matches 2 run fill 2 200 -30 4 200 -28 minecraft:calcite
execute if score #zs room matches 2 run fill 0 207 -32 0 210 -29 minecraft:calcite
execute if score #zs room matches 2 run fill 0 208 -26 0 209 -21 minecraft:prismarine
execute if score #zs room matches 2 run fill 0 210 -25 0 210 -24 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 -26 0 210 -24 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 -30 0 210 -26 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 204 -21 0 205 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 207 -27 19 207 -22 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 210 -37 19 210 -37 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 204 -24 19 207 -23 minecraft:prismarine
execute if score #zs room matches 2 run fill 19 201 -37 19 201 -33 minecraft:calcite
execute if score #zs room matches 2 run fill 19 210 -38 19 210 -35 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 210 -27 19 210 -27 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 15 202 -40 15 203 -40 minecraft:prismarine
execute if score #zs room matches 2 run fill 3 208 -40 7 209 -40 minecraft:calcite
execute if score #zs room matches 2 run fill 12 210 -40 16 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 1 210 -40 6 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 8 209 -40 11 210 -40 minecraft:diorite
execute if score #zs room matches 2 run fill 8 210 -21 11 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 11 210 -21 12 210 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill 9 210 -21 9 210 -21 minecraft:diorite
execute if score #zs room matches 2 run fill 4 207 -21 4 207 -21 minecraft:prismarine
execute if score #zs room matches 2 run fill 4 210 -21 7 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 6 209 -21 8 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -21 18 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -39 18 210 -22 minecraft:air
execute if score #zs room matches 2 run fill 15 201 -33 18 201 -32 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 -31 17 201 -31 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 -30 16 201 -30 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 -29 15 201 -27 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 -26 16 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 -22 18 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 -30 17 201 -22 minecraft:dirt
execute if score #zs room matches 2 run fill 17 202 -30 17 202 -22 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 -29 16 201 -27 minecraft:dirt
execute if score #zs room matches 2 run fill 16 202 -29 16 202 -27 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 -25 18 201 -23 minecraft:dirt
execute if score #zs room matches 2 run fill 18 202 -25 18 202 -23 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 -31 18 207 -29 minecraft:calcite
execute if score #zs room matches 2 run fill 18 208 -31 18 208 -29 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 -26 18 207 -26 minecraft:calcite
execute if score #zs room matches 2 run fill 18 208 -26 18 208 -26 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 -28 18 207 -27 minecraft:diorite
execute if score #zs room matches 2 run fill 18 208 -28 18 208 -27 minecraft:podzol
execute if score #zs room matches 2 positioned 4 201 -34 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 13 201 -30 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 1 201 -39 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 16 201 -36 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 12 201 -32 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 16 202 -33 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 12 201 -29 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 9 201 -27 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 2 201 -29 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 run setblock 18 209 -31 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 18 209 -30 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 18 209 -29 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 18 209 -27 minecraft:short_grass keep
execute if score #zs room matches 3 positioned 3 201 -24 run function rlk:room/prop/fo_tree_b
return 3
