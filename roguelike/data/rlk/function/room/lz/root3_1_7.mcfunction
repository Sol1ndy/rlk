# 구역 건설 (root3_1, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -1 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -19 -1 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -1 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 3 run fill 0 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -8 200 -6 -4 200 -3 minecraft:calcite
execute if score #zs room matches 3 run fill -8 200 -16 -4 200 -14 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -7 200 -13 -4 200 -10 minecraft:calcite
execute if score #zs room matches 3 run fill 12 200 -5 13 200 -3 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -20 207 -3 -20 208 -2 minecraft:dark_prismarine
execute if score #zs room matches 3 run fill -20 209 -17 -20 210 -15 minecraft:prismarine
execute if score #zs room matches 3 run fill -20 202 -7 -20 205 -7 minecraft:diorite
execute if score #zs room matches 3 run fill -20 206 -13 -20 208 -13 minecraft:calcite
execute if score #zs room matches 3 run fill -20 209 -20 -20 210 -16 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -6 205 -20 -3 208 -20 minecraft:calcite
execute if score #zs room matches 3 run fill -19 204 -20 -19 204 -20 minecraft:moss_block
execute if score #zs room matches 3 run fill -17 203 -20 -15 204 -20 minecraft:moss_block
execute if score #zs room matches 3 run fill -13 202 -20 -8 202 -20 minecraft:calcite
execute if score #zs room matches 3 run fill -9 204 -20 -9 204 -20 minecraft:prismarine
execute if score #zs room matches 3 run fill -20 205 -20 -18 207 -20 minecraft:calcite
execute if score #zs room matches 3 run fill -13 205 -1 -12 207 -1 minecraft:calcite
execute if score #zs room matches 3 run fill -15 206 -1 -12 207 -1 minecraft:moss_block
execute if score #zs room matches 3 run fill -18 202 -1 -14 204 -1 minecraft:calcite
execute if score #zs room matches 3 run fill -20 205 -1 -18 205 -1 minecraft:calcite
execute if score #zs room matches 3 run fill 19 206 -8 19 208 -5 minecraft:calcite
execute if score #zs room matches 3 run fill 19 209 -7 19 210 -6 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 204 -3 19 205 -2 minecraft:calcite
execute if score #zs room matches 3 run fill 19 209 -14 19 210 -14 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 209 -18 19 210 -18 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 16 209 -20 16 210 -20 minecraft:moss_block
execute if score #zs room matches 3 run fill 6 209 -20 8 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 10 209 -20 12 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 3 208 -1 6 210 -1 minecraft:calcite
execute if score #zs room matches 4 run fill 0 206 -1 2 208 -1 minecraft:diorite
execute if score #zs room matches 4 run fill 7 206 -1 7 207 -1 minecraft:diorite
execute if score #zs room matches 4 run fill 11 209 -1 14 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -20 -1 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -1 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -19 -1 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 4 run fill -19 201 -19 -9 201 -17 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 -19 -1 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -19 9 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 -19 18 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -18 8 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 -18 18 201 -17 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 -17 17 201 -17 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -16 -18 201 -14 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -16 -9 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 0 201 -16 3 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 -16 13 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -15 12 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -14 -15 201 -12 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -14 5 201 -13 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -13 -18 201 -13 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -19 16 201 -18 minecraft:dirt
execute if score #zs room matches 4 run fill 10 202 -19 16 202 -18 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -18 9 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill 9 202 -18 9 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 -18 17 201 -18 minecraft:dirt
execute if score #zs room matches 4 run fill 17 202 -18 17 202 -18 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -17 13 201 -17 minecraft:dirt
execute if score #zs room matches 4 run fill 10 202 -17 13 202 -17 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -16 12 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill 10 202 -16 12 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill 0 201 -19 2 206 -17 minecraft:calcite
execute if score #zs room matches 4 run fill 0 207 -19 2 207 -17 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -18 3 206 -17 minecraft:calcite
execute if score #zs room matches 4 run fill 3 207 -18 3 207 -17 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -19 3 206 -19 minecraft:diorite
execute if score #zs room matches 4 run fill 3 207 -19 3 207 -19 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -16 -16 207 -15 minecraft:calcite
execute if score #zs room matches 4 run fill -17 208 -16 -16 208 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -19 199 -11 -15 199 -2 minecraft:clay
execute if score #zs room matches 4 run fill -19 200 -11 -15 200 -2 minecraft:water
execute if score #zs room matches 4 run fill -6 199 -11 -6 199 -6 minecraft:clay
execute if score #zs room matches 4 run fill -6 200 -11 -6 200 -6 minecraft:water
execute if score #zs room matches 4 run fill 5 199 -9 5 199 -4 minecraft:clay
execute if score #zs room matches 4 run fill 5 200 -9 5 200 -4 minecraft:water
execute if score #zs room matches 4 run fill -14 199 -6 -14 199 -4 minecraft:clay
execute if score #zs room matches 4 run fill -14 200 -6 -14 200 -4 minecraft:water
execute if score #zs room matches 4 run fill -7 199 -6 -7 199 -6 minecraft:clay
execute if score #zs room matches 4 run fill -7 200 -6 -7 200 -6 minecraft:water
execute if score #zs room matches 4 run fill 1 199 -5 4 199 -4 minecraft:clay
execute if score #zs room matches 4 run fill 1 200 -5 4 200 -4 minecraft:water
execute if score #zs room matches 4 run fill -19 200 -12 -18 200 -12 minecraft:sand
execute if score #zs room matches 4 run fill -5 200 -10 -5 200 -7 minecraft:sand
execute if score #zs room matches 4 run fill 5 200 -10 5 200 -10 minecraft:sand
execute if score #zs room matches 4 run fill -8 200 -5 -8 200 -5 minecraft:sand
execute if score #zs room matches 4 run fill -6 200 -5 -6 200 -5 minecraft:sand
execute if score #zs room matches 4 run fill 0 200 -5 0 200 -3 minecraft:sand
execute if score #zs room matches 4 run fill 6 200 -5 6 200 -5 minecraft:sand
execute if score #zs room matches 4 run fill 1 200 -3 1 200 -3 minecraft:sand
execute if score #zs room matches 4 run fill 3 200 -3 3 200 -3 minecraft:sand
execute if score #zs room matches 4 run setblock -19 200 -5 minecraft:seagrass
execute if score #zs room matches 4 run setblock -17 200 -9 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 4 run setblock -17 200 -2 minecraft:seagrass
execute if score #zs room matches 4 run setblock -16 200 -2 minecraft:seagrass
execute if score #zs room matches 4 run setblock -6 200 -11 minecraft:seagrass
execute if score #zs room matches 4 run setblock -6 200 -9 minecraft:seagrass
execute if score #zs room matches 4 positioned 5 202 -14 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 4 positioned 8 201 -6 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 4 positioned 10 203 -19 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 4 positioned 12 201 -6 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 4 positioned 8 201 -5 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 8 202 -15 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -10 201 -8 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 2 201 -13 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -3 201 -11 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -2 201 -16 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 6 202 -18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -3 201 -5 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 9 203 -16 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 2 201 -13 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -8 201 -3 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -19 202 -15 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -8 201 -5 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -14 201 -3 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 13 201 -9 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -5 201 -12 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 run setblock -17 209 -16 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -17 209 -15 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -16 209 -16 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 0 208 -19 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 0 208 -18 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 1 208 -19 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 2 208 -19 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 2 208 -18 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 2 208 -17 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 3 208 -19 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 3 208 -18 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 3 208 -17 minecraft:birch_leaves[persistent=true] keep
return 5
