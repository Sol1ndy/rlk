# 구역 건설 (normal9_3, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -60 39 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -60 20 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 -60 39 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -60 38 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -59 38 208 -41 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -59 38 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 -40 20 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 39 201 -40 39 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -40 38 208 -21 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -40 38 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 39 201 -20 39 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 21 201 -1 38 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 21 201 -20 38 208 -2 minecraft:air
execute if score #zs room matches 3 run fill 21 209 -20 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 29 200 -53 30 200 -52 minecraft:calcite
execute if score #zs room matches 4 run fill 27 200 -53 31 200 -51 minecraft:calcite
execute if score #zs room matches 4 run fill 27 200 -38 30 200 -35 minecraft:calcite
execute if score #zs room matches 4 run fill 21 200 -38 23 200 -37 minecraft:moss_block
execute if score #zs room matches 4 run fill 32 200 -53 34 200 -50 minecraft:calcite
execute if score #zs room matches 4 run fill 32 200 -13 33 200 -11 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 31 200 -54 34 200 -53 minecraft:gravel
execute if score #zs room matches 4 run fill 22 200 -45 25 200 -43 minecraft:moss_block
execute if score #zs room matches 4 run fill 28 200 -50 31 200 -48 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 205 -53 20 208 -49 minecraft:calcite
execute if score #zs room matches 4 run fill 20 209 -46 20 210 -44 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 208 -47 20 209 -44 minecraft:calcite
execute if score #zs room matches 4 run fill 20 204 -57 20 207 -55 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill 20 210 -48 20 210 -48 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 204 -51 20 207 -49 minecraft:calcite
execute if score #zs room matches 4 run fill 39 204 -49 39 206 -45 minecraft:calcite
execute if score #zs room matches 4 run fill 39 210 -49 39 210 -49 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 209 -55 39 210 -52 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 209 -53 39 210 -50 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 209 -59 39 210 -56 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 24 203 -60 25 205 -60 minecraft:diorite
execute if score #zs room matches 4 run fill 23 210 -60 27 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 34 210 -60 38 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 31 204 -60 34 206 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill 27 209 -60 30 209 -60 minecraft:diorite
execute if score #zs room matches 4 run fill 20 207 -33 20 207 -30 minecraft:prismarine
execute if score #zs room matches 4 run fill 20 201 -38 20 203 -38 minecraft:diorite
execute if score #zs room matches 4 run fill 20 207 -33 20 209 -28 minecraft:calcite
execute if score #zs room matches 4 run fill 20 209 -28 20 210 -23 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 205 -34 20 205 -31 minecraft:calcite
execute if score #zs room matches 4 run fill 20 206 -38 20 209 -36 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 209 -25 39 210 -24 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 207 -40 39 210 -38 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill 39 210 -28 39 210 -24 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 210 -14 20 210 -10 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 201 -16 20 202 -13 minecraft:calcite
execute if score #zs room matches 4 run fill 20 210 -9 20 210 -7 minecraft:calcite
execute if score #zs room matches 4 run fill 20 209 -14 20 210 -11 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 201 -20 20 202 -20 minecraft:diorite
execute if score #zs room matches 4 run fill 39 210 -11 39 210 -6 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 210 -9 39 210 -7 minecraft:calcite
execute if score #zs room matches 4 run fill 39 209 -18 39 210 -15 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 204 -8 39 205 -3 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 204 -14 39 205 -10 minecraft:diorite
execute if score #zs room matches 4 run fill 31 205 -1 35 206 -1 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill 32 204 -1 37 205 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 210 -1 23 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 210 -60 20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 39 210 -60 39 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -60 38 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -59 38 210 -41 minecraft:air
execute if score #zs room matches 4 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -40 38 210 -21 minecraft:air
execute if score #zs room matches 4 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -20 38 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 28 201 -46 29 201 -41 minecraft:podzol
execute if score #zs room matches 4 run fill 27 201 -45 27 201 -41 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 -44 26 201 -42 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 -28 25 201 -20 minecraft:podzol
execute if score #zs room matches 4 run fill 35 201 -28 35 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 -26 24 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 36 201 -26 36 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 -25 34 201 -25 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 -22 26 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 34 201 -22 34 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 37 201 -22 38 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 38 201 -21 38 201 -16 minecraft:podzol
execute if score #zs room matches 4 run fill 27 201 -20 28 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 32 201 -20 32 201 -16 minecraft:podzol
execute if score #zs room matches 4 run fill 29 201 -19 31 201 -18 minecraft:podzol
execute if score #zs room matches 4 run fill 28 201 -18 28 201 -18 minecraft:podzol
execute if score #zs room matches 4 run fill 33 201 -16 37 201 -16 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 -24 34 201 -23 minecraft:dirt
execute if score #zs room matches 4 run fill 26 202 -24 34 202 -23 minecraft:podzol
execute if score #zs room matches 4 run fill 27 201 -22 33 201 -21 minecraft:dirt
execute if score #zs room matches 4 run fill 27 202 -22 33 202 -21 minecraft:podzol
execute if score #zs room matches 4 run fill 34 201 -21 37 201 -17 minecraft:dirt
execute if score #zs room matches 4 run fill 34 202 -21 37 202 -17 minecraft:podzol
execute if score #zs room matches 4 run fill 29 201 -20 31 201 -20 minecraft:dirt
execute if score #zs room matches 4 run fill 29 202 -20 31 202 -20 minecraft:podzol
execute if score #zs room matches 4 run fill 33 201 -20 33 201 -17 minecraft:dirt
execute if score #zs room matches 4 run fill 33 202 -20 33 202 -17 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 -54 25 205 -52 minecraft:calcite
execute if score #zs room matches 4 run fill 25 206 -54 25 206 -52 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 -53 24 205 -53 minecraft:calcite
execute if score #zs room matches 4 run fill 24 206 -53 24 206 -53 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 -53 26 205 -53 minecraft:calcite
execute if score #zs room matches 4 run fill 26 206 -53 26 206 -53 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 -52 22 205 -49 minecraft:calcite
execute if score #zs room matches 4 run fill 21 206 -52 22 206 -49 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 -48 22 205 -47 minecraft:diorite
execute if score #zs room matches 4 run fill 21 206 -48 22 206 -47 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 -29 24 206 -28 minecraft:calcite
execute if score #zs room matches 4 run fill 24 207 -29 24 207 -28 minecraft:podzol
execute if score #zs room matches 4 run fill 23 201 -28 23 206 -28 minecraft:calcite
execute if score #zs room matches 4 run fill 23 207 -28 23 207 -28 minecraft:podzol
execute if score #zs room matches 4 run fill 27 201 -11 28 206 -11 minecraft:calcite
execute if score #zs room matches 4 run fill 27 207 -11 28 207 -11 minecraft:podzol
execute if score #zs room matches 4 run fill 23 201 -29 23 206 -29 minecraft:diorite
execute if score #zs room matches 4 run fill 23 207 -29 23 207 -29 minecraft:podzol
execute if score #zs room matches 4 run fill 27 201 -10 28 206 -10 minecraft:diorite
execute if score #zs room matches 4 run fill 27 207 -10 28 207 -10 minecraft:podzol
execute if score #zs room matches 4 run fill 31 186 -60 37 199 -54 minecraft:stone
execute if score #zs room matches 4 run fill 31 186 -53 37 199 -46 minecraft:stone
execute if score #zs room matches 5 run fill 31 186 -44 37 199 -40 minecraft:stone
execute if score #zs room matches 6 run fill 20 186 -39 26 199 -35 minecraft:stone
execute if score #zs room matches 7 run fill 28 186 -39 39 199 -35 minecraft:stone
execute if score #zs room matches 7 run fill 32 186 -59 36 186 -55 minecraft:clay
execute if score #zs room matches 7 run fill 32 187 -59 36 188 -55 minecraft:water
execute if score #zs room matches 8 run fill 32 189 -59 36 201 -55 minecraft:air
execute if score #zs room matches 8 run fill 32 186 -52 36 186 -47 minecraft:clay
execute if score #zs room matches 8 run fill 32 187 -52 36 188 -47 minecraft:water
execute if score #zs room matches 8 run fill 32 189 -52 36 201 -47 minecraft:air
execute if score #zs room matches 8 run fill 32 186 -43 36 186 -41 minecraft:clay
execute if score #zs room matches 8 run fill 32 187 -43 36 188 -41 minecraft:water
execute if score #zs room matches 8 run fill 32 189 -43 36 201 -41 minecraft:air
execute if score #zs room matches 8 run fill 21 186 -38 25 186 -36 minecraft:clay
execute if score #zs room matches 8 run fill 21 187 -38 25 188 -36 minecraft:water
execute if score #zs room matches 8 run fill 21 189 -38 25 201 -36 minecraft:air
execute if score #zs room matches 9 run fill 29 186 -38 38 186 -36 minecraft:clay
execute if score #zs room matches 9 run fill 29 187 -38 38 188 -36 minecraft:water
execute if score #zs room matches 9 run fill 29 189 -38 38 201 -36 minecraft:air
execute if score #zs room matches 9 run fill 35 199 -33 38 199 -29 minecraft:clay
execute if score #zs room matches 9 run fill 35 200 -33 38 200 -29 minecraft:water
execute if score #zs room matches 9 run fill 36 199 -28 38 199 -28 minecraft:clay
execute if score #zs room matches 9 run fill 36 200 -28 38 200 -28 minecraft:water
execute if score #zs room matches 9 run fill 29 199 -16 31 199 -15 minecraft:clay
execute if score #zs room matches 9 run fill 29 200 -16 31 200 -15 minecraft:water
execute if score #zs room matches 9 run fill 34 199 -15 38 199 -7 minecraft:clay
execute if score #zs room matches 9 run fill 34 200 -15 38 200 -7 minecraft:water
execute if score #zs room matches 9 run fill 26 199 -14 26 199 -13 minecraft:clay
execute if score #zs room matches 9 run fill 26 200 -14 26 200 -13 minecraft:water
execute if score #zs room matches 9 run fill 33 199 -10 33 199 -7 minecraft:clay
execute if score #zs room matches 9 run fill 33 200 -10 33 200 -7 minecraft:water
execute if score #zs room matches 9 run fill 32 199 -9 32 199 -7 minecraft:clay
execute if score #zs room matches 9 run fill 32 200 -9 32 200 -7 minecraft:water
execute if score #zs room matches 9 run fill 36 199 -6 38 199 -4 minecraft:clay
execute if score #zs room matches 9 run fill 36 200 -6 38 200 -4 minecraft:water
execute if score #zs room matches 9 run fill 28 200 -15 28 200 -14 minecraft:spruce_planks
execute if score #zs room matches 9 run fill 27 200 -14 27 200 -13 minecraft:spruce_planks
execute if score #zs room matches 9 run fill 36 200 -27 38 200 -27 minecraft:sand
execute if score #zs room matches 9 run fill 33 200 -15 33 200 -11 minecraft:sand
execute if score #zs room matches 9 run fill 31 200 -10 32 200 -10 minecraft:sand
execute if score #zs room matches 9 run fill 31 200 -9 31 200 -7 minecraft:sand
execute if score #zs room matches 9 run fill 36 200 -3 38 200 -3 minecraft:sand
execute if score #zs room matches 9 run setblock 32 200 -7 minecraft:seagrass
execute if score #zs room matches 9 run setblock 34 200 -13 minecraft:seagrass
execute if score #zs room matches 9 run setblock 34 200 -10 minecraft:seagrass
execute if score #zs room matches 9 run setblock 34 200 -9 minecraft:seagrass
execute if score #zs room matches 9 run setblock 34 200 -8 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 9 run setblock 35 200 -31 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 9 run setblock 35 200 -30 minecraft:seagrass
execute if score #zs room matches 9 run setblock 35 200 -15 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 9 run setblock 35 200 -14 minecraft:seagrass
execute if score #zs room matches 9 run setblock 35 200 -10 minecraft:seagrass
execute if score #zs room matches 9 run setblock 35 200 -7 minecraft:seagrass
execute if score #zs room matches 9 run setblock 36 200 -30 minecraft:seagrass
execute if score #zs room matches 9 run setblock 36 200 -28 minecraft:seagrass
execute if score #zs room matches 9 run setblock 36 200 -13 minecraft:seagrass
execute if score #zs room matches 9 run setblock 36 200 -12 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 9 run setblock 36 200 -10 minecraft:seagrass
execute if score #zs room matches 9 run setblock 37 200 -14 minecraft:seagrass
execute if score #zs room matches 9 run setblock 38 200 -28 minecraft:seagrass
execute if score #zs room matches 9 run setblock 38 200 -14 minecraft:seagrass
execute if score #zs room matches 9 run setblock 38 200 -11 minecraft:seagrass
execute if score #zs room matches 9 run setblock 38 200 -5 minecraft:seagrass
execute if score #zs room matches 9 positioned 37 201 -39 run function rlk:room/prop/fo_crates
execute if score #zs room matches 9 positioned 31 202 -25 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 9 positioned 21 201 -41 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned 31 201 -44 run function rlk:room/prop/fo_pipe_x
execute if score #zs room matches 9 positioned 27 201 -49 run function rlk:room/prop/fo_rock
execute if score #zs room matches 9 positioned 33 203 -18 run function rlk:room/prop/fo_crates
execute if score #zs room matches 9 positioned 36 201 -46 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 9 positioned 30 201 -53 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 9 positioned 24 201 -35 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 9 positioned 25 202 -21 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned 25 201 -46 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned 26 201 -39 run function rlk:room/prop/fo_crates
execute if score #zs room matches 9 positioned 26 201 -26 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 32 201 -39 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 26 201 -26 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 30 202 -25 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned 27 201 -27 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned 21 201 -31 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 31 201 -38 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 28 201 -27 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned 28 201 -50 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 26 201 -12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 34 201 -46 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 38 201 -45 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 37 201 -26 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 34 201 -59 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 31 201 -57 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 28 201 -59 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned 23 201 -10 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 24 202 -22 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 36 203 -19 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 37 201 -47 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 37 201 -25 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 32 201 -45 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 29 202 -46 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 23 201 -54 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 run setblock 21 207 -52 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 21 207 -50 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 21 207 -48 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 24 208 -29 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 25 207 -54 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 25 207 -52 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 26 207 -53 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 27 208 -10 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 28 208 -11 minecraft:birch_leaves[persistent=true] keep
return 10
