# 구역 건설 (levelup7_1, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -19 18 208 -1 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -19 18 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 0 18 208 18 minecraft:air
execute if score #zs room matches 3 run fill 1 209 0 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 4 200 1 5 200 3 minecraft:moss_block
execute if score #zs room matches 3 run fill 9 200 -3 12 200 -2 minecraft:moss_block
execute if score #zs room matches 3 run fill 8 200 9 11 200 10 minecraft:calcite
execute if score #zs room matches 3 run fill 7 200 10 8 200 13 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 7 200 -4 8 200 -2 minecraft:calcite
execute if score #zs room matches 3 run fill 0 210 -16 0 210 -12 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 209 -10 0 210 -5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 209 -14 0 210 -11 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 202 -16 0 204 -11 minecraft:diorite
execute if score #zs room matches 3 run fill 19 210 -16 19 210 -13 minecraft:diorite
execute if score #zs room matches 3 run fill 19 209 -11 19 210 -6 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 210 -12 19 210 -8 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 210 -11 19 210 -6 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 202 -8 19 202 -6 minecraft:prismarine
execute if score #zs room matches 3 run fill 11 202 -20 16 205 -20 minecraft:calcite
execute if score #zs room matches 3 run fill 11 209 -20 15 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 13 205 -20 18 205 -20 minecraft:diorite
execute if score #zs room matches 3 run fill 0 210 13 0 210 16 minecraft:calcite
execute if score #zs room matches 3 run fill 0 209 7 0 210 12 minecraft:calcite
execute if score #zs room matches 3 run fill 0 205 13 0 208 14 minecraft:moss_block
execute if score #zs room matches 3 run fill 0 205 2 0 207 6 minecraft:moss_block
execute if score #zs room matches 3 run fill 0 202 15 0 205 16 minecraft:diorite
execute if score #zs room matches 3 run fill 19 205 1 19 206 1 minecraft:diorite
execute if score #zs room matches 3 run fill 19 208 13 19 210 13 minecraft:calcite
execute if score #zs room matches 3 run fill 19 205 7 19 207 12 minecraft:prismarine
execute if score #zs room matches 3 run fill 19 210 10 19 210 12 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 209 1 19 210 2 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 204 12 19 204 14 minecraft:moss_block
execute if score #zs room matches 3 run fill 6 210 19 10 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 11 209 19 12 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 6 209 19 11 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 -19 18 210 -1 minecraft:air
execute if score #zs room matches 3 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 0 18 210 18 minecraft:air
execute if score #zs room matches 4 run fill 5 201 -19 6 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -18 7 201 -16 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -15 6 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -14 5 201 -13 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -13 3 201 -12 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 -12 2 201 -11 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -12 4 201 -12 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 3 17 201 11 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 4 18 201 11 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 5 14 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 6 14 201 11 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 -19 4 201 -15 minecraft:dirt
execute if score #zs room matches 4 run fill 1 202 -19 4 202 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -18 5 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill 5 202 -18 5 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 -14 3 201 -14 minecraft:dirt
execute if score #zs room matches 4 run fill 1 202 -14 3 202 -14 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 -13 2 201 -13 minecraft:dirt
execute if score #zs room matches 4 run fill 1 202 -13 2 202 -13 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -8 4 206 -7 minecraft:calcite
execute if score #zs room matches 4 run fill 3 207 -8 4 207 -7 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 -3 2 207 1 minecraft:calcite
execute if score #zs room matches 4 run fill 1 208 -3 2 208 1 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 4 3 207 7 minecraft:calcite
execute if score #zs room matches 4 run fill 1 208 4 3 208 7 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 8 3 207 9 minecraft:calcite
execute if score #zs room matches 4 run fill 3 208 8 3 208 9 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 8 2 207 9 minecraft:diorite
execute if score #zs room matches 4 run fill 1 208 8 2 208 9 minecraft:podzol
execute if score #zs room matches 4 run fill 8 199 -19 18 199 -18 minecraft:clay
execute if score #zs room matches 4 run fill 8 200 -19 18 200 -18 minecraft:water
execute if score #zs room matches 4 run fill 8 199 -17 11 199 -16 minecraft:clay
execute if score #zs room matches 4 run fill 8 200 -17 11 200 -16 minecraft:water
execute if score #zs room matches 4 run fill 14 199 -17 18 199 -17 minecraft:clay
execute if score #zs room matches 4 run fill 14 200 -17 18 200 -17 minecraft:water
execute if score #zs room matches 4 run fill 14 199 -16 15 199 -13 minecraft:clay
execute if score #zs room matches 4 run fill 14 200 -16 15 200 -13 minecraft:water
execute if score #zs room matches 4 run fill 18 199 -16 18 199 -15 minecraft:clay
execute if score #zs room matches 4 run fill 18 200 -16 18 200 -15 minecraft:water
execute if score #zs room matches 4 run fill 13 199 -15 13 199 -15 minecraft:clay
execute if score #zs room matches 4 run fill 13 200 -15 13 200 -15 minecraft:water
execute if score #zs room matches 4 run fill 15 199 0 18 199 2 minecraft:clay
execute if score #zs room matches 4 run fill 15 200 0 18 200 2 minecraft:water
execute if score #zs room matches 4 run fill 12 200 -17 13 200 -16 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 16 200 -16 17 200 -15 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 7 200 -19 7 200 -19 minecraft:sand
execute if score #zs room matches 4 run fill 7 200 -15 12 200 -15 minecraft:sand
execute if score #zs room matches 4 run fill 16 200 -14 16 200 -12 minecraft:sand
execute if score #zs room matches 4 run fill 14 200 -12 14 200 -12 minecraft:sand
execute if score #zs room matches 4 run fill 15 200 -1 18 200 -1 minecraft:sand
execute if score #zs room matches 4 run fill 18 200 3 18 200 3 minecraft:sand
execute if score #zs room matches 4 run setblock 8 200 -18 minecraft:seagrass
execute if score #zs room matches 4 run setblock 9 200 -19 minecraft:seagrass
execute if score #zs room matches 4 run setblock 10 200 -19 minecraft:seagrass
execute if score #zs room matches 4 run setblock 13 200 -19 minecraft:seagrass
execute if score #zs room matches 4 run setblock 15 200 -18 minecraft:seagrass
execute if score #zs room matches 4 run setblock 15 200 -16 minecraft:seagrass
execute if score #zs room matches 4 run setblock 16 200 -19 minecraft:seagrass
execute if score #zs room matches 4 run setblock 16 200 0 minecraft:seagrass
execute if score #zs room matches 4 run setblock 16 200 1 minecraft:seagrass
execute if score #zs room matches 4 run setblock 16 200 2 minecraft:seagrass
execute if score #zs room matches 4 run setblock 17 200 -18 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 4 run setblock 18 200 1 minecraft:seagrass
execute if score #zs room matches 4 positioned 10 201 -5 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 4 positioned 15 202 11 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 4 positioned 18 201 -8 run function rlk:room/prop/fo_ruin_z
execute if score #zs room matches 4 positioned 8 201 -6 run function rlk:room/prop/fo_tree_c
execute if score #zs room matches 4 positioned 10 201 5 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 16 201 -16 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 3 201 -11 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 11 201 3 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 8 201 0 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 9 201 -7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 2 201 17 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned 1 201 15 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned 17 201 18 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 7 201 -10 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned 4 201 4 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned 9 201 -13 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned 17 201 -10 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned 9 201 13 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 7 201 -6 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 run setblock 1 209 -3 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 1 209 0 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 1 209 1 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 1 209 4 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 1 209 5 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 1 209 6 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 1 209 7 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 1 209 8 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 1 209 9 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 2 209 -3 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 2 209 -2 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 2 209 0 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 2 209 1 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 2 209 4 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 2 209 6 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 2 209 7 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 2 209 9 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 3 208 -7 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 3 209 4 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 3 209 5 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 3 209 7 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 4 208 -8 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 4 208 -7 minecraft:birch_leaves[persistent=true] keep
return 5
