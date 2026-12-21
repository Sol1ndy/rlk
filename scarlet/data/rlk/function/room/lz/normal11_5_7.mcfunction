# 구역 건설 (normal11_5, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -60 19 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -60 0 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -60 19 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -60 18 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -59 18 208 -41 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -59 18 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 -40 0 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 -40 19 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -40 18 208 -21 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -40 18 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 1 201 -20 18 208 -2 minecraft:air
execute if score #zs room matches 4 run fill 1 209 -20 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 1 200 -43 5 200 -42 minecraft:moss_block
execute if score #zs room matches 4 run fill 13 200 -53 15 200 -50 minecraft:gravel
execute if score #zs room matches 4 run fill 11 200 -52 14 200 -49 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 2 200 -16 6 200 -13 minecraft:moss_block
execute if score #zs room matches 4 run fill 5 200 -43 8 200 -41 minecraft:calcite
execute if score #zs room matches 4 run fill 12 200 -36 14 200 -34 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 0 209 -52 0 210 -47 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 210 -59 0 210 -57 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 209 -51 0 210 -49 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 201 -45 0 203 -45 minecraft:calcite
execute if score #zs room matches 4 run fill 0 204 -60 0 207 -55 minecraft:diorite
execute if score #zs room matches 4 run fill 0 201 -54 0 203 -49 minecraft:diorite
execute if score #zs room matches 4 run fill 19 209 -46 19 210 -42 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 206 -46 19 208 -44 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 210 -55 19 210 -53 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 3 201 -60 3 202 -60 minecraft:prismarine
execute if score #zs room matches 4 run fill 10 205 -60 14 208 -60 minecraft:diorite
execute if score #zs room matches 4 run fill 7 210 -60 9 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 5 201 -60 6 203 -60 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill 13 210 -60 17 210 -60 minecraft:calcite
execute if score #zs room matches 4 run fill 6 208 -60 11 210 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 210 -33 0 210 -29 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 209 -28 0 210 -24 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 207 -22 0 208 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 208 -27 0 208 -26 minecraft:calcite
execute if score #zs room matches 4 run fill 0 207 -25 0 208 -24 minecraft:prismarine
execute if score #zs room matches 4 run fill 0 209 -30 0 210 -27 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 210 -39 19 210 -37 minecraft:prismarine
execute if score #zs room matches 4 run fill 19 210 -32 19 210 -27 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 203 -31 19 206 -26 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 206 -26 19 207 -22 minecraft:diorite
execute if score #zs room matches 4 run fill 19 205 -39 19 205 -34 minecraft:prismarine
execute if score #zs room matches 4 run fill 19 208 -34 19 210 -31 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 206 -18 0 207 -17 minecraft:diorite
execute if score #zs room matches 4 run fill 0 208 -17 0 210 -13 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill 19 209 -10 19 210 -5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 201 -13 19 202 -8 minecraft:diorite
execute if score #zs room matches 4 run fill 19 209 -16 19 210 -15 minecraft:diorite
execute if score #zs room matches 4 run fill 19 205 -6 19 206 -3 minecraft:calcite
execute if score #zs room matches 4 run fill 15 210 -1 15 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 2 210 -1 5 210 -1 minecraft:calcite
execute if score #zs room matches 4 run fill 2 208 -1 4 208 -1 minecraft:prismarine
execute if score #zs room matches 4 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 -60 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -60 18 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -59 18 210 -41 minecraft:air
execute if score #zs room matches 4 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -40 18 210 -21 minecraft:air
execute if score #zs room matches 4 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -20 18 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 17 201 -59 18 201 -51 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 -31 3 201 -30 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -30 5 201 -29 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -28 5 201 -26 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -25 8 201 -25 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -24 9 201 -24 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -23 9 201 -20 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 -20 4 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -20 8 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -19 7 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -9 9 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -9 12 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -8 7 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 -8 13 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -7 6 201 -3 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -7 11 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 -7 14 201 -3 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 -29 3 201 -27 minecraft:dirt
execute if score #zs room matches 4 run fill 1 202 -29 3 202 -27 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -28 4 201 -27 minecraft:dirt
execute if score #zs room matches 4 run fill 4 202 -28 4 202 -27 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 -26 2 201 -21 minecraft:dirt
execute if score #zs room matches 4 run fill 1 202 -26 2 202 -21 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -25 5 201 -20 minecraft:dirt
execute if score #zs room matches 4 run fill 5 202 -25 5 202 -20 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -24 4 201 -21 minecraft:dirt
execute if score #zs room matches 4 run fill 3 202 -24 4 202 -21 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -24 7 201 -20 minecraft:dirt
execute if score #zs room matches 4 run fill 6 202 -24 7 202 -20 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -23 8 201 -21 minecraft:dirt
execute if score #zs room matches 4 run fill 8 202 -23 8 202 -21 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 -10 18 205 -5 minecraft:calcite
execute if score #zs room matches 4 run fill 18 206 -10 18 206 -5 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 -8 17 205 -5 minecraft:calcite
execute if score #zs room matches 4 run fill 16 206 -8 17 206 -5 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 -10 17 205 -9 minecraft:diorite
execute if score #zs room matches 4 run fill 16 206 -10 17 206 -9 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -8 11 206 -8 minecraft:calcite
execute if score #zs room matches 4 run fill 10 207 -8 11 207 -8 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -9 11 206 -9 minecraft:diorite
execute if score #zs room matches 4 run fill 10 207 -9 11 207 -9 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -26 4 207 -25 minecraft:diorite
execute if score #zs room matches 4 run fill 3 208 -26 4 208 -25 minecraft:podzol
execute if score #zs room matches 4 run fill 2 186 -60 6 199 -52 minecraft:stone
execute if score #zs room matches 4 run fill 11 186 -60 15 199 -55 minecraft:stone
execute if score #zs room matches 4 run fill 11 186 -53 15 199 -49 minecraft:stone
execute if score #zs room matches 5 run fill 2 186 -50 6 199 -40 minecraft:stone
execute if score #zs room matches 6 run fill 11 186 -47 15 199 -40 minecraft:stone
execute if score #zs room matches 7 run fill 3 186 -59 5 186 -53 minecraft:clay
execute if score #zs room matches 8 run fill 3 187 -59 5 188 -53 minecraft:water
execute if score #zs room matches 8 run fill 3 189 -59 5 201 -53 minecraft:air
execute if score #zs room matches 8 run fill 12 186 -59 14 186 -56 minecraft:clay
execute if score #zs room matches 8 run fill 12 187 -59 14 188 -56 minecraft:water
execute if score #zs room matches 8 run fill 12 189 -59 14 201 -56 minecraft:air
execute if score #zs room matches 8 run fill 12 186 -52 14 186 -50 minecraft:clay
execute if score #zs room matches 8 run fill 12 187 -52 14 188 -50 minecraft:water
execute if score #zs room matches 8 run fill 12 189 -52 14 201 -50 minecraft:air
execute if score #zs room matches 8 run fill 3 186 -49 5 186 -41 minecraft:clay
execute if score #zs room matches 8 run fill 3 187 -49 5 188 -41 minecraft:water
execute if score #zs room matches 8 run fill 3 189 -49 5 201 -41 minecraft:air
execute if score #zs room matches 9 run fill 12 186 -46 14 186 -41 minecraft:clay
execute if score #zs room matches 9 run fill 12 187 -46 14 188 -41 minecraft:water
execute if score #zs room matches 9 run fill 12 189 -46 14 201 -41 minecraft:air
execute if score #zs room matches 9 run fill 8 199 -54 9 199 -41 minecraft:clay
execute if score #zs room matches 9 run fill 8 200 -54 9 200 -41 minecraft:water
execute if score #zs room matches 9 run fill 1 199 -38 13 199 -37 minecraft:clay
execute if score #zs room matches 9 run fill 1 200 -38 13 200 -37 minecraft:water
execute if score #zs room matches 9 run fill 14 199 -37 15 199 -36 minecraft:clay
execute if score #zs room matches 9 run fill 14 200 -37 15 200 -36 minecraft:water
execute if score #zs room matches 9 run fill 18 199 -37 18 199 -36 minecraft:clay
execute if score #zs room matches 9 run fill 18 200 -37 18 200 -36 minecraft:water
execute if score #zs room matches 9 run fill 1 199 -36 6 199 -35 minecraft:clay
execute if score #zs room matches 9 run fill 1 200 -36 6 200 -35 minecraft:water
execute if score #zs room matches 9 run fill 1 199 -34 5 199 -32 minecraft:clay
execute if score #zs room matches 9 run fill 1 200 -34 5 200 -32 minecraft:water
execute if score #zs room matches 9 run fill 4 199 -31 5 199 -31 minecraft:clay
execute if score #zs room matches 9 run fill 4 200 -31 5 200 -31 minecraft:water
execute if score #zs room matches 9 run fill 7 199 -18 9 199 -14 minecraft:clay
execute if score #zs room matches 9 run fill 7 200 -18 9 200 -14 minecraft:water
execute if score #zs room matches 9 run fill 6 199 -17 6 199 -13 minecraft:clay
execute if score #zs room matches 9 run fill 6 200 -17 6 200 -13 minecraft:water
execute if score #zs room matches 9 run fill 10 199 -17 10 199 -15 minecraft:clay
execute if score #zs room matches 9 run fill 10 200 -17 10 200 -15 minecraft:water
execute if score #zs room matches 9 run fill 11 199 -16 11 199 -15 minecraft:clay
execute if score #zs room matches 9 run fill 11 200 -16 11 200 -15 minecraft:water
execute if score #zs room matches 9 run fill 12 199 -15 13 199 -14 minecraft:clay
execute if score #zs room matches 9 run fill 12 200 -15 13 200 -14 minecraft:water
execute if score #zs room matches 9 run fill 14 199 -14 18 199 -13 minecraft:clay
execute if score #zs room matches 9 run fill 14 200 -14 18 200 -13 minecraft:water
execute if score #zs room matches 9 run fill 16 200 -37 17 200 -36 minecraft:spruce_planks
execute if score #zs room matches 9 run fill 8 200 -40 9 200 -40 minecraft:sand
execute if score #zs room matches 9 run fill 7 200 -36 7 200 -35 minecraft:sand
execute if score #zs room matches 9 run fill 10 200 -19 10 200 -18 minecraft:sand
execute if score #zs room matches 9 run fill 6 200 -18 6 200 -18 minecraft:sand
execute if score #zs room matches 9 run fill 10 200 -14 11 200 -14 minecraft:sand
execute if score #zs room matches 9 run fill 8 200 -13 8 200 -13 minecraft:sand
execute if score #zs room matches 9 run fill 10 200 -13 10 200 -13 minecraft:sand
execute if score #zs room matches 9 run setblock 2 200 -37 minecraft:seagrass
execute if score #zs room matches 9 run setblock 2 200 -34 minecraft:seagrass
execute if score #zs room matches 9 run setblock 4 200 -38 minecraft:seagrass
execute if score #zs room matches 9 run setblock 4 200 -37 minecraft:seagrass
execute if score #zs room matches 9 run setblock 4 200 -33 minecraft:seagrass
execute if score #zs room matches 9 run setblock 4 200 -32 minecraft:seagrass
execute if score #zs room matches 9 run setblock 5 200 -35 minecraft:seagrass
execute if score #zs room matches 9 run setblock 5 200 -33 minecraft:seagrass
execute if score #zs room matches 9 run setblock 6 200 -13 minecraft:seagrass
execute if score #zs room matches 9 run setblock 7 200 -16 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 9 run setblock 8 200 -52 minecraft:seagrass
execute if score #zs room matches 9 run setblock 8 200 -44 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 9 run setblock 8 200 -41 minecraft:seagrass
execute if score #zs room matches 9 run setblock 9 200 -43 minecraft:seagrass
execute if score #zs room matches 9 run setblock 9 200 -37 minecraft:seagrass
execute if score #zs room matches 9 run setblock 11 200 -38 minecraft:seagrass
execute if score #zs room matches 9 run setblock 12 200 -38 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 9 run setblock 15 200 -14 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 9 positioned 13 201 -24 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 9 positioned 16 201 -25 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 9 positioned 15 201 -41 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned 3 201 -50 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned 18 202 -57 run function rlk:room/prop/fo_ruin_z
execute if score #zs room matches 9 positioned 14 201 -22 run function rlk:room/prop/fo_ruin_z
execute if score #zs room matches 9 positioned 8 201 -59 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 9 positioned 17 201 -43 run function rlk:room/prop/fo_rock
execute if score #zs room matches 9 positioned 10 202 -5 run function rlk:room/prop/fo_crates
execute if score #zs room matches 9 positioned 1 201 -52 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 9 positioned 15 201 -53 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 9 positioned 6 201 -9 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 9 positioned 9 201 -11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 18 201 -39 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 5 201 -12 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 18 202 -56 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 5 201 -9 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 7 201 -48 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 10 201 -28 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned 10 201 -23 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 5 201 -2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 4 201 -4 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 12 201 -34 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 7 201 -48 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 9 202 -8 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned 18 201 -21 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 16 201 -16 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 12 201 -57 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 18 201 -34 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 16 201 -45 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 5 201 -42 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 11 202 -3 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 14 202 -6 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 17 201 -45 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 17 202 -59 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 2 201 -54 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 run setblock 3 209 -26 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 3 209 -25 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 4 209 -26 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 4 209 -25 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 10 208 -9 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 11 208 -8 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 16 207 -10 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 16 207 -9 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 17 207 -6 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 17 207 -5 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 18 207 -10 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 18 207 -9 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 18 207 -8 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 18 207 -7 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 18 207 -6 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 18 207 -5 minecraft:short_grass keep
return 10
