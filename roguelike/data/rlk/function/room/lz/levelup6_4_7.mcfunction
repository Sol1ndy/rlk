# 구역 건설 (levelup6_4, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -60 39 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -60 20 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -60 39 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -59 39 208 -41 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -59 39 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 -40 20 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 39 201 -40 39 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -21 38 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -40 38 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -40 38 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -60 59 200 -41 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 -60 59 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -60 58 209 -60 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -41 58 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -59 58 208 -42 minecraft:air
execute if score #zs room matches 4 run fill 40 209 -59 58 209 -42 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 33 200 -25 34 200 -24 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 50 200 -58 54 200 -56 minecraft:calcite
execute if score #zs room matches 4 run fill 24 200 -52 25 200 -51 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 48 200 -59 52 200 -56 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 46 200 -48 50 200 -47 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 20 202 -45 20 205 -41 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill 20 209 -53 20 210 -51 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 34 210 -60 38 210 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill 32 209 -60 36 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 38 205 -60 38 208 -60 minecraft:calcite
execute if score #zs room matches 4 run fill 20 208 -36 20 210 -34 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 202 -40 20 204 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 208 -29 20 209 -26 minecraft:calcite
execute if score #zs room matches 4 run fill 20 201 -33 20 202 -30 minecraft:prismarine
execute if score #zs room matches 4 run fill 20 206 -40 20 208 -37 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 210 -35 39 210 -31 minecraft:diorite
execute if score #zs room matches 4 run fill 39 209 -39 39 210 -37 minecraft:calcite
execute if score #zs room matches 4 run fill 39 209 -24 39 210 -23 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 30 210 -21 35 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 35 206 -21 39 209 -21 minecraft:calcite
execute if score #zs room matches 4 run fill 20 201 -21 20 204 -21 minecraft:prismarine
execute if score #zs room matches 4 run fill 29 210 -21 34 210 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill 59 209 -54 59 210 -52 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 210 -50 59 210 -50 minecraft:calcite
execute if score #zs room matches 4 run fill 59 201 -52 59 204 -50 minecraft:moss_block
execute if score #zs room matches 4 run fill 45 201 -60 48 203 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill 46 203 -60 49 203 -60 minecraft:calcite
execute if score #zs room matches 4 run fill 52 202 -60 57 205 -60 minecraft:diorite
execute if score #zs room matches 4 run fill 49 208 -41 50 209 -41 minecraft:moss_block
execute if score #zs room matches 4 run fill 42 201 -41 47 204 -41 minecraft:diorite
execute if score #zs room matches 4 run fill 47 209 -41 49 210 -41 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 52 210 -41 52 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 51 205 -41 52 205 -41 minecraft:calcite
execute if score #zs room matches 4 run fill 20 210 -60 20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -60 39 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -59 39 210 -41 minecraft:air
execute if score #zs room matches 4 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -21 38 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -40 38 210 -22 minecraft:air
execute if score #zs room matches 4 run fill 59 210 -60 59 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -60 58 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -41 58 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -59 58 210 -42 minecraft:air
execute if score #zs room matches 4 run fill 23 201 -59 29 201 -57 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 -56 28 201 -56 minecraft:podzol
execute if score #zs room matches 4 run fill 36 201 -51 36 201 -51 minecraft:podzol
execute if score #zs room matches 4 run fill 51 201 -51 58 201 -51 minecraft:podzol
execute if score #zs room matches 4 run fill 35 201 -50 35 201 -46 minecraft:podzol
execute if score #zs room matches 4 run fill 37 201 -50 39 201 -50 minecraft:podzol
execute if score #zs room matches 4 run fill 51 201 -50 51 201 -50 minecraft:podzol
execute if score #zs room matches 4 run fill 54 201 -50 58 201 -47 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 -49 39 201 -49 minecraft:podzol
execute if score #zs room matches 4 run fill 40 201 -48 40 201 -47 minecraft:podzol
execute if score #zs room matches 4 run fill 52 201 -48 53 201 -48 minecraft:podzol
execute if score #zs room matches 4 run fill 53 201 -47 53 201 -47 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 -46 41 201 -46 minecraft:podzol
execute if score #zs room matches 4 run fill 56 201 -46 58 201 -46 minecraft:podzol
execute if score #zs room matches 4 run fill 32 201 -45 34 201 -45 minecraft:podzol
execute if score #zs room matches 4 run fill 40 201 -45 40 201 -43 minecraft:podzol
execute if score #zs room matches 4 run fill 56 201 -45 56 201 -42 minecraft:podzol
execute if score #zs room matches 4 run fill 32 201 -44 32 201 -43 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 -43 27 201 -42 minecraft:podzol
execute if score #zs room matches 4 run fill 33 201 -43 37 201 -43 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 -43 39 201 -42 minecraft:podzol
execute if score #zs room matches 4 run fill 23 201 -42 24 201 -41 minecraft:podzol
execute if score #zs room matches 4 run fill 28 201 -42 29 201 -41 minecraft:podzol
execute if score #zs room matches 4 run fill 38 201 -42 38 201 -42 minecraft:podzol
execute if score #zs room matches 4 run fill 22 201 -41 22 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 30 201 -41 30 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 23 201 -40 23 201 -40 minecraft:podzol
execute if score #zs room matches 4 run fill 29 201 -40 29 201 -40 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 -39 21 201 -37 minecraft:podzol
execute if score #zs room matches 4 run fill 23 201 -36 23 201 -34 minecraft:podzol
execute if score #zs room matches 4 run fill 29 201 -36 29 201 -34 minecraft:podzol
execute if score #zs room matches 4 run fill 28 201 -35 28 201 -34 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 -34 27 201 -34 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 -33 27 201 -33 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 -28 23 201 -27 minecraft:podzol
execute if score #zs room matches 4 run fill 23 201 -26 23 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 36 201 -50 36 201 -46 minecraft:dirt
execute if score #zs room matches 4 run fill 36 202 -50 36 202 -46 minecraft:podzol
execute if score #zs room matches 4 run fill 37 201 -49 38 201 -49 minecraft:dirt
execute if score #zs room matches 4 run fill 37 202 -49 38 202 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -48 39 201 -48 minecraft:dirt
execute if score #zs room matches 5 run fill 38 202 -48 39 202 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 39 201 -47 39 201 -44 minecraft:dirt
execute if score #zs room matches 5 run fill 39 202 -47 39 202 -44 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 -46 40 201 -46 minecraft:dirt
execute if score #zs room matches 5 run fill 40 202 -46 40 202 -46 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -45 35 201 -44 minecraft:dirt
execute if score #zs room matches 5 run fill 35 202 -45 35 202 -44 minecraft:podzol
execute if score #zs room matches 5 run fill 57 201 -45 58 201 -42 minecraft:dirt
execute if score #zs room matches 5 run fill 57 202 -45 58 202 -42 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -44 34 201 -44 minecraft:dirt
execute if score #zs room matches 5 run fill 33 202 -44 34 202 -44 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -44 38 201 -44 minecraft:dirt
execute if score #zs room matches 5 run fill 36 202 -44 38 202 -44 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -43 38 201 -43 minecraft:dirt
execute if score #zs room matches 5 run fill 38 202 -43 38 202 -43 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 -41 27 201 -38 minecraft:dirt
execute if score #zs room matches 5 run fill 25 202 -41 27 202 -38 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 -40 24 201 -37 minecraft:dirt
execute if score #zs room matches 5 run fill 24 202 -40 24 202 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -40 28 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill 28 202 -40 28 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 -39 23 201 -37 minecraft:dirt
execute if score #zs room matches 5 run fill 23 202 -39 23 202 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -39 29 201 -37 minecraft:dirt
execute if score #zs room matches 5 run fill 29 202 -39 29 202 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -37 27 201 -35 minecraft:dirt
execute if score #zs room matches 5 run fill 27 202 -37 27 202 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 -35 26 201 -35 minecraft:dirt
execute if score #zs room matches 5 run fill 26 202 -35 26 202 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -26 22 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill 21 202 -26 22 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 -48 37 202 -45 minecraft:dirt
execute if score #zs room matches 5 run fill 37 203 -48 37 203 -45 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -47 38 202 -45 minecraft:dirt
execute if score #zs room matches 5 run fill 38 203 -47 38 203 -45 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -45 36 202 -45 minecraft:dirt
execute if score #zs room matches 5 run fill 36 203 -45 36 203 -45 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -57 33 206 -56 minecraft:calcite
execute if score #zs room matches 5 run fill 33 207 -57 33 207 -56 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -56 32 206 -56 minecraft:calcite
execute if score #zs room matches 5 run fill 32 207 -56 32 207 -56 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -57 32 206 -57 minecraft:diorite
execute if score #zs room matches 5 run fill 32 207 -57 32 207 -57 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 -37 26 207 -36 minecraft:calcite
execute if score #zs room matches 5 run fill 25 208 -37 26 208 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 -36 24 207 -35 minecraft:calcite
execute if score #zs room matches 5 run fill 24 208 -36 24 208 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 -35 25 207 -35 minecraft:calcite
execute if score #zs room matches 5 run fill 25 208 -35 25 208 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 -32 25 207 -31 minecraft:calcite
execute if score #zs room matches 5 run fill 24 208 -32 25 208 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 -30 24 207 -30 minecraft:calcite
execute if score #zs room matches 5 run fill 24 208 -30 24 208 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 -50 53 207 -49 minecraft:diorite
execute if score #zs room matches 5 run fill 52 208 -50 53 208 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 -31 23 207 -30 minecraft:diorite
execute if score #zs room matches 5 run fill 23 208 -31 23 208 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 39 186 -57 48 199 -53 minecraft:stone
execute if score #zs room matches 5 run fill 50 186 -57 59 199 -53 minecraft:stone
execute if score #zs room matches 6 run fill 41 186 -54 46 199 -50 minecraft:stone
execute if score #zs room matches 6 run fill 32 186 -41 36 199 -34 minecraft:stone
execute if score #zs room matches 7 run fill 32 186 -32 36 199 -21 minecraft:stone
execute if score #zs room matches 8 run fill 40 186 -56 47 186 -54 minecraft:clay
execute if score #zs room matches 8 run fill 40 187 -56 47 188 -54 minecraft:water
execute if score #zs room matches 8 run fill 40 189 -56 47 201 -54 minecraft:air
execute if score #zs room matches 8 run fill 51 186 -56 58 186 -54 minecraft:clay
execute if score #zs room matches 8 run fill 51 187 -56 58 188 -54 minecraft:water
execute if score #zs room matches 8 run fill 51 189 -56 58 201 -54 minecraft:air
execute if score #zs room matches 8 run fill 42 186 -53 45 186 -51 minecraft:clay
execute if score #zs room matches 8 run fill 42 187 -53 45 188 -51 minecraft:water
execute if score #zs room matches 8 run fill 42 189 -53 45 201 -51 minecraft:air
execute if score #zs room matches 8 run fill 33 186 -40 35 186 -35 minecraft:clay
execute if score #zs room matches 8 run fill 33 187 -40 35 188 -35 minecraft:water
execute if score #zs room matches 8 run fill 33 189 -40 35 201 -35 minecraft:air
execute if score #zs room matches 9 run fill 33 186 -31 35 186 -22 minecraft:clay
execute if score #zs room matches 9 run fill 33 187 -31 35 188 -22 minecraft:water
execute if score #zs room matches 9 run fill 33 189 -31 35 201 -22 minecraft:air
execute if score #zs room matches 9 run fill 45 199 -59 54 199 -59 minecraft:clay
execute if score #zs room matches 9 run fill 45 200 -59 54 200 -59 minecraft:water
execute if score #zs room matches 9 run fill 48 199 -49 49 199 -47 minecraft:clay
execute if score #zs room matches 9 run fill 48 200 -49 49 200 -47 minecraft:water
execute if score #zs room matches 9 run fill 45 199 -48 47 199 -47 minecraft:clay
execute if score #zs room matches 9 run fill 45 200 -48 47 200 -47 minecraft:water
execute if score #zs room matches 9 run fill 26 199 -45 31 199 -44 minecraft:clay
execute if score #zs room matches 9 run fill 26 200 -45 31 200 -44 minecraft:water
execute if score #zs room matches 9 run fill 23 199 -44 25 199 -44 minecraft:clay
execute if score #zs room matches 9 run fill 23 200 -44 25 200 -44 minecraft:water
execute if score #zs room matches 9 run fill 23 199 -43 24 199 -43 minecraft:clay
execute if score #zs room matches 9 run fill 23 200 -43 24 200 -43 minecraft:water
execute if score #zs room matches 9 run fill 28 199 -43 31 199 -43 minecraft:clay
execute if score #zs room matches 9 run fill 28 200 -43 31 200 -43 minecraft:water
execute if score #zs room matches 9 run fill 24 199 -27 30 199 -22 minecraft:clay
execute if score #zs room matches 9 run fill 24 200 -27 30 200 -22 minecraft:water
execute if score #zs room matches 9 run fill 44 200 -59 44 200 -59 minecraft:sand
execute if score #zs room matches 9 run fill 55 200 -59 55 200 -59 minecraft:sand
execute if score #zs room matches 9 run fill 48 200 -50 48 200 -50 minecraft:sand
execute if score #zs room matches 9 run fill 50 200 -50 50 200 -49 minecraft:sand
execute if score #zs room matches 9 run fill 44 200 -48 44 200 -47 minecraft:sand
execute if score #zs room matches 9 run fill 22 200 -44 22 200 -42 minecraft:sand
execute if score #zs room matches 9 run fill 30 200 -42 30 200 -42 minecraft:sand
execute if score #zs room matches 9 run fill 24 200 -28 30 200 -28 minecraft:sand
execute if score #zs room matches 9 run setblock 27 200 -25 minecraft:seagrass
execute if score #zs room matches 9 run setblock 27 200 -23 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 9 run setblock 29 200 -45 minecraft:seagrass
execute if score #zs room matches 9 run setblock 30 200 -22 minecraft:seagrass
execute if score #zs room matches 9 run setblock 45 200 -59 minecraft:seagrass
execute if score #zs room matches 9 run setblock 47 200 -48 minecraft:seagrass
execute if score #zs room matches 9 run setblock 48 200 -48 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 9 run setblock 49 200 -47 minecraft:seagrass
execute if score #zs room matches 9 positioned 31 201 -30 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 9 positioned 33 201 -32 run function rlk:room/prop/fo_ruin_x
execute if score #zs room matches 9 positioned 40 201 -51 run function rlk:room/prop/fo_crates
execute if score #zs room matches 9 positioned 23 202 -57 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 9 positioned 36 201 -57 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 9 positioned 38 201 -38 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned 28 202 -59 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 9 positioned 21 203 -26 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 9 positioned 37 201 -59 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 9 positioned 29 201 -33 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 9 positioned 26 203 -41 run function rlk:room/prop/fo_rock
execute if score #zs room matches 9 positioned 30 201 -55 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 9 positioned 56 202 -45 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned 40 201 -59 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 9 positioned 50 201 -49 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned 41 201 -43 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 45 201 -51 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 54 201 -42 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 57 201 -56 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 35 203 -45 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 22 202 -41 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 21 202 -27 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned 31 201 -55 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 38 201 -56 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 26 202 -58 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 45 201 -54 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned 32 201 -38 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 36 201 -22 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 56 202 -47 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 43 201 -52 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 30 202 -40 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 25 201 -47 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 50 201 -49 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 47 201 -46 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 26 202 -59 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 22 202 -35 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 49 201 -55 run function rlk:room/prop/fo_white
execute if score #zs room matches 9 positioned 26 202 -42 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 52 201 -57 run function rlk:room/prop/fo_flower
execute if score #zs room matches 9 positioned 21 201 -43 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 run setblock 23 209 -31 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 23 209 -30 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 24 209 -35 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 24 209 -32 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 25 209 -37 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 25 209 -36 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 25 209 -32 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 25 209 -31 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 26 209 -37 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 32 208 -56 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 52 209 -50 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 52 209 -49 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 53 209 -49 minecraft:short_grass keep
return 10
