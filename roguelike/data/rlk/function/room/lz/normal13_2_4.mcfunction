# 구역 건설 (normal13_2, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -60 19 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -60 0 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -60 19 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -41 19 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -59 19 208 -42 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -59 19 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -60 39 200 -41 minecraft:podzol
execute if score #zs room matches 2 run fill 39 201 -60 39 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 -60 38 209 -60 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 -59 38 208 -41 minecraft:air
execute if score #zs room matches 2 run fill 20 209 -59 38 209 -41 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill 20 201 -40 20 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 39 201 -40 39 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 21 201 -40 38 208 -21 minecraft:air
execute if score #zs room matches 3 run fill 21 209 -40 38 209 -21 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 4 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 39 201 -20 39 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 21 201 -1 38 209 -1 minecraft:stone
execute if score #zs room matches 5 run fill 21 201 -20 38 208 -2 minecraft:air
execute if score #zs room matches 5 run fill 21 209 -20 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 35 200 -8 38 200 -7 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 30 200 -19 34 200 -18 minecraft:moss_block
execute if score #zs room matches 5 run fill 24 200 -21 25 200 -18 minecraft:packed_mud
execute if score #zs room matches 5 run fill 0 202 -51 0 203 -51 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 209 -56 0 210 -54 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 205 -56 0 205 -52 minecraft:calcite
execute if score #zs room matches 5 run fill 0 201 -56 0 210 -56 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 0 205 -48 0 205 -45 minecraft:andesite
execute if score #zs room matches 5 run fill 0 202 -60 0 202 -57 minecraft:cobblestone
execute if score #zs room matches 5 run fill 3 201 -60 3 210 -60 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 1 210 -60 1 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 12 201 -60 12 210 -60 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 15 201 -41 15 210 -41 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 10 201 -41 10 210 -41 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 18 208 -41 19 210 -41 minecraft:andesite
execute if score #zs room matches 5 run fill 39 201 -43 39 202 -43 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 206 -46 39 209 -42 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 209 -58 39 210 -54 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 208 -52 39 209 -52 minecraft:calcite
execute if score #zs room matches 5 run fill 39 201 -56 39 210 -56 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 39 201 -49 39 210 -49 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 24 209 -60 28 210 -60 minecraft:tuff
execute if score #zs room matches 5 run fill 35 210 -60 37 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 201 -60 21 201 -60 minecraft:tuff
execute if score #zs room matches 5 run fill 23 207 -60 25 209 -60 minecraft:andesite
execute if score #zs room matches 5 run fill 25 201 -60 25 210 -60 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 20 201 -33 20 210 -33 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 20 203 -28 20 205 -23 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 210 -39 20 210 -34 minecraft:andesite
execute if score #zs room matches 5 run fill 39 207 -22 39 208 -22 minecraft:calcite
execute if score #zs room matches 5 run fill 39 210 -36 39 210 -33 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 209 -39 39 210 -34 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 201 -25 39 210 -25 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 39 205 -31 39 206 -30 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 209 -19 20 210 -16 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 204 -6 20 204 -2 minecraft:andesite
execute if score #zs room matches 5 run fill 20 201 -6 20 203 -3 minecraft:calcite
execute if score #zs room matches 5 run fill 20 209 -20 20 210 -19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 205 -8 39 206 -4 minecraft:andesite
execute if score #zs room matches 5 run fill 39 204 -6 39 206 -6 minecraft:andesite
execute if score #zs room matches 5 run fill 39 201 -17 39 203 -15 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 210 -20 39 210 -16 minecraft:andesite
execute if score #zs room matches 5 run fill 27 210 -1 31 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 27 210 -1 29 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 28 205 -1 33 206 -1 minecraft:tuff
execute if score #zs room matches 5 run fill 37 210 -1 39 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 27 202 -1 27 202 -1 minecraft:andesite
execute if score #zs room matches 5 run fill 23 208 -1 23 208 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -60 19 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -41 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -59 19 210 -42 minecraft:air
execute if score #zs room matches 5 run fill 39 210 -60 39 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -60 38 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -59 38 210 -41 minecraft:air
execute if score #zs room matches 5 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -40 38 210 -21 minecraft:air
execute if score #zs room matches 5 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -20 38 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 22 201 -52 22 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -50 6 201 -50 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -50 21 201 -50 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 -50 23 201 -48 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 -49 7 201 -47 minecraft:podzol
execute if score #zs room matches 6 run fill 15 201 -49 16 201 -48 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 -47 5 201 -47 minecraft:podzol
execute if score #zs room matches 6 run fill 16 201 -47 16 201 -46 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 -47 25 201 -43 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 -46 3 201 -42 minecraft:podzol
execute if score #zs room matches 6 run fill 17 201 -46 21 201 -46 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 -46 24 201 -44 minecraft:podzol
execute if score #zs room matches 6 run fill 18 201 -45 20 201 -45 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 -45 34 201 -45 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 -44 34 201 -43 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 -43 26 201 -42 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 -42 2 201 -42 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -42 27 201 -41 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -42 33 201 -41 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 -41 28 201 -41 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -41 32 201 -41 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 -40 31 201 -40 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 -30 35 201 -29 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 -28 23 201 -28 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 -28 35 201 -28 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 -27 29 201 -26 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 -26 25 201 -25 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 -25 26 201 -24 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 -25 29 201 -23 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 -23 28 201 -23 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 -13 31 201 -11 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 -12 28 201 -11 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 -10 26 201 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 -10 31 201 -10 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 -9 31 201 -6 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -5 35 201 -4 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 -4 25 201 -4 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 -3 23 201 -3 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 -3 34 201 -3 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 -2 24 201 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 -2 33 201 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 -49 3 201 -47 minecraft:dirt
execute if score #zs room matches 6 run fill 1 202 -49 3 202 -47 minecraft:podzol
execute if score #zs room matches 6 run fill 17 201 -49 21 201 -47 minecraft:dirt
execute if score #zs room matches 6 run fill 17 202 -49 21 202 -47 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 -46 2 201 -43 minecraft:dirt
execute if score #zs room matches 6 run fill 1 202 -46 2 202 -43 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 -44 33 201 -44 minecraft:dirt
execute if score #zs room matches 6 run fill 26 202 -44 33 202 -44 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -43 27 201 -43 minecraft:dirt
execute if score #zs room matches 6 run fill 27 202 -43 27 202 -43 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -43 33 201 -43 minecraft:dirt
execute if score #zs room matches 6 run fill 33 202 -43 33 202 -43 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 -42 28 201 -42 minecraft:dirt
execute if score #zs room matches 6 run fill 28 202 -42 28 202 -42 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -42 32 201 -42 minecraft:dirt
execute if score #zs room matches 6 run fill 32 202 -42 32 202 -42 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 -41 31 201 -41 minecraft:dirt
execute if score #zs room matches 6 run fill 29 202 -41 31 202 -41 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -10 29 201 -10 minecraft:dirt
execute if score #zs room matches 6 run fill 27 202 -10 29 202 -10 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -9 27 201 -7 minecraft:dirt
execute if score #zs room matches 6 run fill 27 202 -9 27 202 -7 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 -9 30 201 -9 minecraft:dirt
execute if score #zs room matches 6 run fill 29 202 -9 30 202 -9 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 -8 30 201 -6 minecraft:dirt
execute if score #zs room matches 6 run fill 30 202 -8 30 202 -6 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 -5 31 201 -4 minecraft:dirt
execute if score #zs room matches 6 run fill 31 202 -5 31 202 -4 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 -4 26 201 -4 minecraft:dirt
execute if score #zs room matches 6 run fill 26 202 -4 26 202 -4 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 -4 30 201 -3 minecraft:dirt
execute if score #zs room matches 6 run fill 30 202 -4 30 202 -3 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 -3 25 201 -3 minecraft:dirt
execute if score #zs room matches 6 run fill 24 202 -3 25 202 -3 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 -3 29 201 -2 minecraft:dirt
execute if score #zs room matches 6 run fill 29 202 -3 29 202 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 -2 28 201 -2 minecraft:dirt
execute if score #zs room matches 6 run fill 25 202 -2 28 202 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 -43 32 202 -43 minecraft:dirt
execute if score #zs room matches 6 run fill 28 203 -43 32 203 -43 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 -42 31 202 -42 minecraft:dirt
execute if score #zs room matches 6 run fill 29 203 -42 31 203 -42 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 -9 28 202 -8 minecraft:dirt
execute if score #zs room matches 6 run fill 28 203 -9 28 203 -8 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 -8 29 202 -8 minecraft:dirt
execute if score #zs room matches 6 run fill 29 203 -8 29 203 -8 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 -5 30 202 -5 minecraft:dirt
execute if score #zs room matches 6 run fill 29 203 -5 30 203 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -4 29 202 -4 minecraft:dirt
execute if score #zs room matches 6 run fill 27 203 -4 29 203 -4 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 -3 28 202 -3 minecraft:dirt
execute if score #zs room matches 6 run fill 26 203 -3 28 203 -3 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 -26 23 206 -26 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 23 207 -26 23 207 -26 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 -28 25 206 -27 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 24 207 -28 25 207 -27 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 -27 23 206 -27 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 23 207 -27 23 207 -27 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 -26 24 206 -26 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 24 207 -26 24 207 -26 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 -48 5 207 -48 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 4 208 -48 5 208 -48 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -25 28 207 -24 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 27 208 -25 28 208 -24 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 -16 29 207 -15 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 28 208 -16 29 208 -15 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -15 27 207 -15 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 27 208 -15 27 208 -15 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 -7 29 207 -7 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 28 208 -7 29 208 -7 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 -49 5 207 -49 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 4 208 -49 5 208 -49 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -14 28 207 -14 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 27 208 -14 28 208 -14 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -6 29 207 -6 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 27 208 -6 29 208 -6 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -5 28 207 -5 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 27 208 -5 28 208 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 0 186 -57 5 199 -52 minecraft:stone
execute if score #zs room matches 7 run fill 7 186 -57 14 199 -52 minecraft:stone
execute if score #zs room matches 7 run fill 16 186 -57 20 199 -52 minecraft:stone
execute if score #zs room matches 8 run fill 20 186 -36 24 199 -32 minecraft:stone
execute if score #zs room matches 8 run fill 26 186 -36 32 199 -32 minecraft:stone
execute if score #zs room matches 8 run fill 34 186 -36 39 199 -32 minecraft:stone
execute if score #zs room matches 9 run fill 31 186 -26 39 199 -21 minecraft:stone
execute if score #zs room matches 9 run fill 1 186 -56 4 186 -53 minecraft:dirt
execute if score #zs room matches 9 run fill 1 187 -56 4 188 -53 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill 1 189 -56 4 201 -53 minecraft:air
execute if score #zs room matches 10 run fill 8 186 -56 13 186 -53 minecraft:dirt
execute if score #zs room matches 10 run fill 8 187 -56 13 188 -53 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 10 run fill 8 189 -56 13 201 -53 minecraft:air
execute if score #zs room matches 10 run fill 17 186 -56 19 186 -53 minecraft:dirt
execute if score #zs room matches 10 run fill 17 187 -56 19 188 -53 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 10 run fill 17 189 -56 19 201 -53 minecraft:air
execute if score #zs room matches 10 run fill 21 186 -35 23 186 -33 minecraft:dirt
execute if score #zs room matches 10 run fill 21 187 -35 23 188 -33 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 10 run fill 21 189 -35 23 201 -33 minecraft:air
execute if score #zs room matches 10 run fill 27 186 -35 31 186 -33 minecraft:dirt
execute if score #zs room matches 10 run fill 27 187 -35 31 188 -33 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 10 run fill 27 189 -35 31 201 -33 minecraft:air
execute if score #zs room matches 10 run fill 35 186 -35 38 186 -33 minecraft:dirt
execute if score #zs room matches 10 run fill 35 187 -35 38 188 -33 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 10 run fill 35 189 -35 38 201 -33 minecraft:air
execute if score #zs room matches 11 run fill 32 186 -25 38 186 -22 minecraft:dirt
execute if score #zs room matches 11 run fill 32 187 -25 38 188 -22 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 11 run fill 32 189 -25 38 201 -22 minecraft:air
execute if score #zs room matches 11 positioned 34 201 -6 run function rlk:room/prop/i_house_b_r3
execute if score #zs room matches 11 positioned 23 201 -22 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 11 positioned 11 201 -49 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 11 positioned 27 201 -20 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 11 positioned 20 201 -43 run function rlk:room/prop/i_pillar
execute if score #zs room matches 11 positioned 36 201 -36 run function rlk:room/prop/i_pillar
execute if score #zs room matches 11 positioned 19 201 -57 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 11 positioned 29 202 -40 run function rlk:room/prop/i_pillar
execute if score #zs room matches 11 positioned 29 203 -44 run function rlk:room/prop/i_pillar
execute if score #zs room matches 11 positioned 27 201 -59 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 11 positioned 35 201 -39 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 11 positioned 14 201 -53 run function rlk:room/prop/i_pillar
execute if score #zs room matches 11 positioned 4 201 -59 run function rlk:room/prop/i_lantern
execute if score #zs room matches 11 positioned 23 201 -43 run function rlk:room/prop/i_rock
execute if score #zs room matches 11 positioned 36 201 -17 run function rlk:room/prop/i_pillar
execute if score #zs room matches 11 positioned 9 201 -59 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 11 positioned 10 201 -47 run function rlk:room/prop/i_torii_x
execute if score #zs room matches 11 positioned 33 201 -38 run function rlk:room/prop/i_lantern
execute if score #zs room matches 11 positioned 29 202 -30 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 11 positioned 22 202 -47 run function rlk:room/prop/i_pillar
execute if score #zs room matches 11 positioned 32 201 -33 run function rlk:room/prop/i_lantern
execute if score #zs room matches 11 positioned 22 201 -10 run function rlk:room/prop/i_flower
execute if score #zs room matches 11 positioned 31 202 -2 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned 24 201 -53 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned 21 201 -41 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned 7 201 -46 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned 24 201 -15 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned 33 201 -18 run function rlk:room/prop/i_flower
execute if score #zs room matches 11 positioned 37 201 -54 run function rlk:room/prop/i_grass
execute if score #zs room matches 11 positioned 26 201 -52 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned 38 201 -6 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned 28 201 -13 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned 33 201 -7 run function rlk:room/prop/i_flower
execute if score #zs room matches 11 positioned 28 201 -59 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned 38 201 -59 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned 21 201 -52 run function rlk:room/prop/i_grass
execute if score #zs room matches 11 positioned 31 202 -8 run function rlk:room/prop/i_grass
execute if score #zs room matches 11 positioned 22 201 -26 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned 37 201 -7 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned 26 201 -23 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned 13 201 -43 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned 27 201 -57 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned 8 201 -51 run function rlk:room/prop/i_grass
execute if score #zs room matches 11 positioned 28 201 -35 run function rlk:room/prop/i_flower
execute if score #zs room matches 11 positioned 27 202 -28 run function rlk:room/prop/i_flower
execute if score #zs room matches 11 positioned 34 201 -41 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned 19 202 -45 run function rlk:room/prop/i_grass
execute if score #zs room matches 11 positioned 7 201 -54 run function rlk:room/prop/i_flower
execute if score #zs room matches 11 positioned 35 201 -31 run function rlk:room/prop/i_flower
execute if score #zs room matches 11 positioned 32 201 -7 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned 2 201 -54 run function rlk:room/prop/i_flower
execute if score #zs room matches 11 positioned 33 201 -23 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned 38 201 -12 run function rlk:room/prop/i_flower
execute if score #zs room matches 11 positioned 21 201 -37 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 run setblock 5 209 -49 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock 23 208 -27 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock 23 208 -26 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock 24 208 -26 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock 25 208 -28 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock 27 209 -25 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock 27 209 -24 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock 27 209 -15 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock 27 209 -14 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock 28 209 -25 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock 28 209 -24 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock 28 209 -16 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock 28 209 -15 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock 28 209 -14 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock 28 209 -5 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock 29 209 -16 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock 29 209 -15 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock 29 209 -6 minecraft:cherry_leaves[persistent=true] keep
return 12
