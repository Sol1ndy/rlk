# 구역 건설 (normal28_4, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -60 -21 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -60 -40 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -60 -21 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -41 -21 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -59 -21 208 -42 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -59 -21 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 -60 -1 200 -41 minecraft:podzol
execute if score #zs room matches 2 run fill -20 201 -60 -1 209 -60 minecraft:stone
execute if score #zs room matches 2 run fill -20 201 -59 -1 208 -41 minecraft:air
execute if score #zs room matches 2 run fill -20 209 -59 -1 209 -41 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill -19 201 -21 -2 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill -19 201 -40 -2 208 -22 minecraft:air
execute if score #zs room matches 4 run fill -19 209 -40 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 0 200 -60 19 200 -41 minecraft:podzol
execute if score #zs room matches 4 run fill 19 201 -60 19 209 -41 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 -60 18 209 -60 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 -41 18 209 -41 minecraft:stone
execute if score #zs room matches 5 run fill 0 201 -59 18 208 -42 minecraft:air
execute if score #zs room matches 5 run fill 0 209 -59 18 209 -42 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -12 200 -24 -8 200 -23 minecraft:packed_mud
execute if score #zs room matches 5 run fill 9 200 -48 10 200 -45 minecraft:packed_mud
execute if score #zs room matches 5 run fill -18 200 -50 -14 200 -49 minecraft:gravel
execute if score #zs room matches 5 run fill 6 200 -50 8 200 -49 minecraft:gravel
execute if score #zs room matches 5 run fill 6 200 -52 7 200 -49 minecraft:gravel
execute if score #zs room matches 5 run fill -34 200 -58 -30 200 -57 minecraft:packed_mud
execute if score #zs room matches 5 run fill -18 200 -37 -17 200 -34 minecraft:packed_mud
execute if score #zs room matches 5 run fill -12 200 -25 -9 200 -24 minecraft:packed_mud
execute if score #zs room matches 5 run fill -20 200 -55 -17 200 -52 minecraft:packed_mud
execute if score #zs room matches 5 run fill -25 200 -58 -22 200 -57 minecraft:moss_block
execute if score #zs room matches 5 run fill -15 200 -25 -12 200 -23 minecraft:packed_mud
execute if score #zs room matches 5 run fill 1 200 -48 2 200 -46 minecraft:gravel
execute if score #zs room matches 5 run fill -40 201 -54 -40 210 -54 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -40 209 -56 -40 210 -53 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 201 -47 -40 210 -47 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -40 207 -57 -40 209 -53 minecraft:tuff
execute if score #zs room matches 5 run fill -40 210 -46 -40 210 -45 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -36 205 -60 -34 208 -60 minecraft:andesite
execute if score #zs room matches 5 run fill -37 201 -60 -32 202 -60 minecraft:andesite
execute if score #zs room matches 5 run fill -28 201 -60 -28 210 -60 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -34 209 -60 -34 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -33 209 -60 -28 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -37 206 -41 -32 209 -41 minecraft:calcite
execute if score #zs room matches 5 run fill -24 201 -41 -24 203 -41 minecraft:moss_block
execute if score #zs room matches 5 run fill -38 204 -41 -35 207 -41 minecraft:moss_block
execute if score #zs room matches 5 run fill -19 203 -60 -18 203 -60 minecraft:calcite
execute if score #zs room matches 5 run fill -12 201 -60 -12 210 -60 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -17 209 -60 -16 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -14 204 -60 -10 206 -60 minecraft:calcite
execute if score #zs room matches 5 run fill -12 210 -60 -11 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 207 -28 -20 209 -23 minecraft:tuff
execute if score #zs room matches 5 run fill -20 209 -34 -20 210 -33 minecraft:cobblestone
execute if score #zs room matches 5 run fill -20 210 -31 -20 210 -29 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 201 -39 -20 201 -35 minecraft:andesite
execute if score #zs room matches 5 run fill -20 201 -34 -20 210 -34 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -1 208 -31 -1 209 -28 minecraft:tuff
execute if score #zs room matches 5 run fill -1 209 -27 -1 209 -26 minecraft:calcite
execute if score #zs room matches 5 run fill -1 202 -26 -1 205 -24 minecraft:tuff
execute if score #zs room matches 5 run fill -20 209 -21 -17 210 -21 minecraft:calcite
execute if score #zs room matches 5 run fill -14 201 -21 -14 203 -21 minecraft:tuff
execute if score #zs room matches 5 run fill -11 210 -21 -8 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -14 209 -21 -12 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 201 -51 19 201 -48 minecraft:moss_block
execute if score #zs room matches 5 run fill 19 203 -55 19 205 -54 minecraft:moss_block
execute if score #zs room matches 5 run fill 19 201 -45 19 210 -45 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 19 205 -46 19 207 -46 minecraft:andesite
execute if score #zs room matches 5 run fill 19 210 -50 19 210 -49 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 1 209 -60 2 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 6 202 -60 6 202 -60 minecraft:andesite
execute if score #zs room matches 5 run fill 18 209 -60 18 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 11 207 -41 14 210 -41 minecraft:cobblestone
execute if score #zs room matches 5 run fill 13 209 -41 17 209 -41 minecraft:andesite
execute if score #zs room matches 5 run fill 2 210 -41 5 210 -41 minecraft:moss_block
execute if score #zs room matches 5 run fill 5 203 -41 8 206 -41 minecraft:cobblestone
execute if score #zs room matches 5 run fill 14 201 -41 17 201 -41 minecraft:calcite
execute if score #zs room matches 5 run fill -40 210 -60 -40 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -60 -21 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -41 -21 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -59 -21 210 -42 minecraft:air
execute if score #zs room matches 5 run fill -20 210 -60 -1 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -59 -1 210 -41 minecraft:air
execute if score #zs room matches 5 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -40 -2 210 -22 minecraft:air
execute if score #zs room matches 5 run fill 19 210 -60 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 -60 18 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 -41 18 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 -59 18 210 -42 minecraft:air
execute if score #zs room matches 5 run fill 3 201 -59 3 201 -55 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 -59 11 201 -55 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -58 2 201 -58 minecraft:podzol
execute if score #zs room matches 5 run fill -3 201 -57 -3 201 -56 minecraft:podzol
execute if score #zs room matches 5 run fill -6 201 -56 -4 201 -56 minecraft:podzol
execute if score #zs room matches 5 run fill -2 201 -56 0 201 -56 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -56 4 201 -55 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -56 10 201 -55 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 -55 -5 201 -55 minecraft:podzol
execute if score #zs room matches 5 run fill -1 201 -55 1 201 -55 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 -55 9 201 -55 minecraft:podzol
execute if score #zs room matches 5 run fill -5 201 -54 -5 201 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 0 201 -54 1 201 -54 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -53 1 201 -50 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -52 -32 201 -52 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -52 2 201 -52 minecraft:podzol
execute if score #zs room matches 5 run fill -2 201 -50 0 201 -50 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -49 -20 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill -3 201 -49 -3 201 -47 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -48 -24 201 -48 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -48 -19 201 -48 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 -48 -4 201 -48 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -47 -26 201 -47 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 -47 -18 201 -47 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -46 -27 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 -45 -29 201 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 -45 -3 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -44 -28 201 -42 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -44 -17 201 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -6 201 -44 -5 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -43 -27 201 -42 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 -43 -18 201 -41 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -42 -19 201 -40 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 -42 -7 201 -40 minecraft:podzol
execute if score #zs room matches 5 run fill -20 201 -41 -20 201 -41 minecraft:podzol
execute if score #zs room matches 5 run fill -2 201 -41 -1 201 -41 minecraft:podzol
execute if score #zs room matches 5 run fill -2 201 -40 -2 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -29 -14 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -28 -13 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -27 -16 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -26 -17 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -59 10 201 -57 minecraft:dirt
execute if score #zs room matches 5 run fill 4 202 -59 10 202 -57 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 -56 9 201 -56 minecraft:dirt
execute if score #zs room matches 5 run fill 5 202 -56 9 202 -56 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 -55 -2 201 -51 minecraft:dirt
execute if score #zs room matches 5 run fill -4 202 -55 -2 202 -51 minecraft:podzol
execute if score #zs room matches 5 run fill -1 201 -54 -1 201 -51 minecraft:dirt
execute if score #zs room matches 5 run fill -1 202 -54 -1 202 -51 minecraft:podzol
execute if score #zs room matches 5 run fill 0 201 -53 0 201 -51 minecraft:dirt
execute if score #zs room matches 5 run fill 0 202 -53 0 202 -51 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -51 -33 201 -51 minecraft:dirt
execute if score #zs room matches 5 run fill -33 202 -51 -33 202 -51 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 -50 -3 201 -50 minecraft:dirt
execute if score #zs room matches 5 run fill -4 202 -50 -3 202 -50 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 -49 -4 201 -49 minecraft:dirt
execute if score #zs room matches 5 run fill -4 202 -49 -4 202 -49 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 -48 -20 201 -48 minecraft:dirt
execute if score #zs room matches 5 run fill -23 202 -48 -20 202 -48 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 -47 -22 201 -47 minecraft:dirt
execute if score #zs room matches 5 run fill -25 202 -47 -22 202 -47 minecraft:podzol
execute if score #zs room matches 5 run fill -20 201 -47 -19 201 -47 minecraft:dirt
execute if score #zs room matches 5 run fill -20 202 -47 -19 202 -47 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -46 -23 201 -46 minecraft:dirt
execute if score #zs room matches 5 run fill -26 202 -46 -23 202 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -46 -18 201 -46 minecraft:dirt
execute if score #zs room matches 5 run fill -19 202 -46 -18 202 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -45 -24 201 -42 minecraft:dirt
execute if score #zs room matches 5 run fill -26 202 -45 -24 202 -42 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 -45 -18 201 -44 minecraft:dirt
execute if score #zs room matches 5 run fill -18 202 -45 -18 202 -44 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -44 -27 201 -44 minecraft:dirt
execute if score #zs room matches 5 run fill -27 202 -44 -27 202 -44 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 -44 -23 201 -42 minecraft:dirt
execute if score #zs room matches 5 run fill -23 202 -44 -23 202 -42 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -44 -19 201 -43 minecraft:dirt
execute if score #zs room matches 5 run fill -19 202 -44 -19 202 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 -43 -22 201 -42 minecraft:dirt
execute if score #zs room matches 5 run fill -22 202 -43 -22 202 -42 minecraft:podzol
execute if score #zs room matches 5 run fill -20 201 -43 -20 201 -42 minecraft:dirt
execute if score #zs room matches 5 run fill -20 202 -43 -20 202 -42 minecraft:podzol
execute if score #zs room matches 5 run fill -21 201 -42 -21 201 -42 minecraft:dirt
execute if score #zs room matches 5 run fill -21 202 -42 -21 202 -42 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -28 -16 201 -28 minecraft:dirt
execute if score #zs room matches 5 run fill -19 202 -28 -16 202 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -27 -17 201 -27 minecraft:dirt
execute if score #zs room matches 5 run fill -19 202 -27 -17 202 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -26 -18 201 -25 minecraft:dirt
execute if score #zs room matches 5 run fill -19 202 -26 -18 202 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 -24 -18 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -18 202 -24 -18 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -51 -32 201 -51 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -32 202 -51 -32 202 -51 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -51 -34 201 -51 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -34 202 -51 -34 202 -51 minecraft:podzol
execute if score #zs room matches 5 run fill -21 201 -47 -21 202 -43 minecraft:dirt
execute if score #zs room matches 5 run fill -21 203 -47 -21 203 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 -46 -22 202 -44 minecraft:dirt
execute if score #zs room matches 5 run fill -22 203 -46 -22 203 -44 minecraft:podzol
execute if score #zs room matches 5 run fill -20 201 -46 -20 202 -44 minecraft:dirt
execute if score #zs room matches 5 run fill -20 203 -46 -20 203 -44 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 -45 -23 202 -45 minecraft:dirt
execute if score #zs room matches 5 run fill -23 203 -45 -23 203 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -45 -19 202 -45 minecraft:dirt
execute if score #zs room matches 5 run fill -19 203 -45 -19 203 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -24 -19 202 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -19 203 -24 -19 203 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -50 -34 202 -47 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -35 203 -50 -34 203 -47 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -50 -30 202 -49 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -30 203 -50 -30 203 -49 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -46 -31 202 -45 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -33 203 -46 -31 203 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -50 -31 202 -47 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -33 203 -50 -31 203 -47 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -48 -30 202 -45 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -30 203 -48 -30 203 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -46 -34 202 -45 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -35 203 -46 -34 203 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -3 201 -59 -1 205 -59 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -3 206 -59 -1 206 -59 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -29 -10 205 -28 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -11 206 -29 -10 206 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 -49 17 206 -47 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 17 207 -49 17 207 -47 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 -49 18 206 -47 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 18 207 -49 18 207 -47 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -56 -32 207 -55 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -33 208 -56 -32 208 -55 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -46 -16 207 -45 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -17 208 -46 -16 208 -45 minecraft:podzol
execute if score #zs room matches 5 run fill 4 186 -53 9 199 -41 minecraft:stone
execute if score #zs room matches 5 run fill -1 186 -48 5 199 -43 minecraft:stone
execute if score #zs room matches 6 run fill 5 186 -52 8 186 -42 minecraft:dirt
execute if score #zs room matches 7 run fill 5 187 -52 8 188 -42 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill 5 189 -52 8 201 -42 minecraft:air
execute if score #zs room matches 9 run fill 0 186 -47 4 186 -44 minecraft:dirt
execute if score #zs room matches 9 run fill 0 187 -47 4 188 -44 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill 0 189 -47 4 201 -44 minecraft:air
execute if score #zs room matches 9 positioned -22 201 -54 run function rlk:room/prop/i_house_c_r2
execute if score #zs room matches 9 positioned -16 201 -34 run function rlk:room/prop/i_shop_r1
execute if score #zs room matches 9 positioned -9 201 -44 run function rlk:room/prop/i_rock
execute if score #zs room matches 9 positioned 14 201 -51 run function rlk:room/prop/i_wall_z
execute if score #zs room matches 9 positioned 11 201 -45 run function rlk:room/prop/i_rock
execute if score #zs room matches 9 positioned -10 201 -41 run function rlk:room/prop/i_torii_z
execute if score #zs room matches 9 positioned -1 203 -51 run function rlk:room/prop/i_pillar
execute if score #zs room matches 9 positioned 18 201 -56 run function rlk:room/prop/i_wall_z
execute if score #zs room matches 9 positioned -4 203 -52 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned -1 202 -56 run function rlk:room/prop/i_rock
execute if score #zs room matches 9 positioned -17 202 -26 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned 9 201 -48 run function rlk:room/prop/i_pillar
execute if score #zs room matches 9 positioned -19 201 -50 run function rlk:room/prop/i_torii_x
execute if score #zs room matches 9 positioned 10 201 -53 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 9 positioned -37 201 -59 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 9 positioned -23 203 -42 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 9 positioned 2 201 -51 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned -14 201 -40 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 9 positioned -15 201 -48 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned -10 201 -57 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -12 201 -27 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned -2 201 -45 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -9 201 -30 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -19 201 -50 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -18 202 -43 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -3 202 -42 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned -32 204 -47 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -26 202 -49 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned 6 201 -47 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -7 201 -35 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -7 201 -34 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -1 201 -57 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 13 201 -54 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned 8 203 -56 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -19 204 -45 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -36 201 -50 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned -13 201 -31 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -32 204 -50 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -2 201 -24 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 3 201 -45 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -20 201 -53 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -7 201 -23 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 11 202 -55 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -13 201 -40 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -7 201 -33 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 18 201 -42 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned 12 201 -58 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -23 201 -50 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -4 203 -51 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned -33 201 -44 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -16 201 -35 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned 8 201 -43 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 run setblock -33 209 -55 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -32 209 -56 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -17 209 -46 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -16 209 -46 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -16 209 -45 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -11 207 -29 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -10 207 -29 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -3 207 -59 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -2 207 -59 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -1 207 -59 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 17 208 -48 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 18 208 -47 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -35 204 -50 minecraft:dark_oak_fence[south=true] keep
execute if score #zs room matches 9 run setblock -35 204 -49 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 9 run setblock -35 204 -48 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 9 run setblock -35 204 -47 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 9 run setblock -35 204 -46 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 9 run setblock -35 204 -45 minecraft:dark_oak_fence[east=true,north=true] keep
execute if score #zs room matches 9 run setblock -34 204 -45 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 9 run setblock -33 204 -45 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 9 run setblock -32 204 -45 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 9 run setblock -31 204 -50 minecraft:dark_oak_fence[east=true] keep
execute if score #zs room matches 9 run setblock -31 204 -45 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 9 run setblock -30 204 -50 minecraft:dark_oak_fence[west=true,south=true] keep
execute if score #zs room matches 9 run setblock -30 204 -49 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 9 run setblock -30 204 -48 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 9 run setblock -30 204 -47 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 9 run setblock -30 204 -46 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 9 run setblock -30 204 -45 minecraft:dark_oak_fence[west=true,north=true] keep
execute if score #zs room matches 10 positioned -11 201 -35 run function rlk:room/prop/i_sakura_big
execute if score #zs room matches 10 positioned -13 201 -33 run function rlk:room/prop/i_sakura
execute if score #zs room matches 10 positioned -14 201 -56 run function rlk:room/prop/i_sakura_big
return 10
