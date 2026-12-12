# 구역 건설 (normal11_2, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -20 -60 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -20 -41 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -1 -41 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -19 -41 208 -2 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -19 -41 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -20 -22 209 -20 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -19 -22 208 -1 minecraft:air
execute if score #zs room matches 2 run fill -40 209 -19 -22 209 -1 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill -40 201 0 -40 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -39 201 19 -21 209 19 minecraft:stone
execute if score #zs room matches 4 run fill -39 201 0 -21 208 18 minecraft:air
execute if score #zs room matches 4 run fill -39 209 0 -21 209 18 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 5 run fill -20 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 5 run fill -20 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 5 run fill -20 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -16 200 2 -14 200 3 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -29 200 -10 -27 200 -7 minecraft:gravel
execute if score #zs room matches 5 run fill -37 200 -2 -35 200 1 minecraft:moss_block
execute if score #zs room matches 5 run fill -15 200 1 -13 200 3 minecraft:packed_mud
execute if score #zs room matches 5 run fill -35 200 2 -34 200 4 minecraft:moss_block
execute if score #zs room matches 5 run fill -11 200 1 -7 200 3 minecraft:gravel
execute if score #zs room matches 5 run fill -35 200 0 -31 200 1 minecraft:packed_mud
execute if score #zs room matches 5 run fill -32 200 -6 -28 200 -3 minecraft:moss_block
execute if score #zs room matches 5 run fill -37 200 6 -35 200 9 minecraft:gravel
execute if score #zs room matches 5 run fill -26 200 -4 -23 200 -3 minecraft:moss_block
execute if score #zs room matches 5 run fill -60 201 -6 -60 201 -5 minecraft:andesite
execute if score #zs room matches 5 run fill -60 209 -17 -60 210 -17 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 201 -15 -60 210 -15 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -57 205 -20 -52 205 -20 minecraft:cobblestone
execute if score #zs room matches 5 run fill -60 202 -20 -57 203 -20 minecraft:tuff
execute if score #zs room matches 5 run fill -49 201 -20 -49 210 -20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -48 203 -20 -43 204 -20 minecraft:calcite
execute if score #zs room matches 5 run fill -60 201 -20 -60 210 -20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -50 209 -20 -47 210 -20 minecraft:cobblestone
execute if score #zs room matches 5 run fill -50 210 -1 -49 210 -1 minecraft:calcite
execute if score #zs room matches 5 run fill -53 204 -1 -48 207 -1 minecraft:calcite
execute if score #zs room matches 5 run fill -56 209 -1 -53 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -59 201 -1 -59 210 -1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -21 205 -8 -21 207 -8 minecraft:tuff
execute if score #zs room matches 5 run fill -21 202 -16 -21 203 -15 minecraft:moss_block
execute if score #zs room matches 5 run fill -21 204 -13 -21 205 -10 minecraft:calcite
execute if score #zs room matches 5 run fill -21 209 -15 -21 210 -14 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 205 -4 -21 205 -2 minecraft:tuff
execute if score #zs room matches 5 run fill -21 210 -10 -21 210 -7 minecraft:calcite
execute if score #zs room matches 5 run fill -32 210 -20 -28 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -37 209 -20 -35 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -28 201 -20 -28 210 -20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -32 208 -20 -30 210 -20 minecraft:cobblestone
execute if score #zs room matches 5 run fill -40 202 6 -40 202 9 minecraft:andesite
execute if score #zs room matches 5 run fill -40 201 2 -40 210 2 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -40 201 7 -40 202 9 minecraft:calcite
execute if score #zs room matches 5 run fill -32 210 19 -28 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -36 208 19 -36 210 19 minecraft:moss_block
execute if score #zs room matches 5 run fill -35 210 19 -31 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 206 14 -1 208 19 minecraft:tuff
execute if score #zs room matches 6 run fill -1 208 10 -1 208 13 minecraft:tuff
execute if score #zs room matches 6 run fill -1 210 13 -1 210 14 minecraft:andesite
execute if score #zs room matches 6 run fill -1 205 2 -1 207 2 minecraft:moss_block
execute if score #zs room matches 6 run fill -4 207 0 -3 210 0 minecraft:andesite
execute if score #zs room matches 6 run fill -15 204 0 -10 207 0 minecraft:andesite
execute if score #zs room matches 6 run fill -9 201 0 -9 210 0 minecraft:stripped_dark_oak_log
execute if score #zs room matches 6 run fill -5 202 0 -1 205 0 minecraft:tuff
execute if score #zs room matches 6 run fill -10 205 0 -10 205 0 minecraft:cobblestone
execute if score #zs room matches 6 run fill -14 202 19 -14 204 19 minecraft:cobblestone
execute if score #zs room matches 6 run fill -5 210 19 -4 210 19 minecraft:calcite
execute if score #zs room matches 6 run fill -18 206 19 -16 208 19 minecraft:andesite
execute if score #zs room matches 6 run fill -11 207 19 -7 209 19 minecraft:cobblestone
execute if score #zs room matches 6 run fill -8 210 19 -6 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 6 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -59 210 -20 -41 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -59 210 -1 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -59 210 -19 -41 210 -2 minecraft:air
execute if score #zs room matches 6 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -40 210 -20 -22 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -40 210 -19 -22 210 -1 minecraft:air
execute if score #zs room matches 6 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -39 210 19 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -39 210 0 -21 210 18 minecraft:air
execute if score #zs room matches 6 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -20 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -20 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -20 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 6 run fill -37 201 -19 -37 201 -14 minecraft:podzol
execute if score #zs room matches 6 run fill -45 201 -17 -44 201 -14 minecraft:podzol
execute if score #zs room matches 6 run fill -46 201 -16 -46 201 -14 minecraft:podzol
execute if score #zs room matches 6 run fill -43 201 -16 -43 201 -14 minecraft:podzol
execute if score #zs room matches 6 run fill -47 201 -14 -47 201 -14 minecraft:podzol
execute if score #zs room matches 6 run fill -42 201 -14 -41 201 -14 minecraft:podzol
execute if score #zs room matches 6 run fill -48 201 -13 -48 201 -11 minecraft:podzol
execute if score #zs room matches 6 run fill -40 201 -13 -40 201 -10 minecraft:podzol
execute if score #zs room matches 6 run fill -36 201 -13 -36 201 -13 minecraft:podzol
execute if score #zs room matches 6 run fill -35 201 -12 -35 201 -12 minecraft:podzol
execute if score #zs room matches 6 run fill -39 201 -10 -38 201 -10 minecraft:podzol
execute if score #zs room matches 6 run fill -48 201 -8 -48 201 -6 minecraft:podzol
execute if score #zs room matches 6 run fill -49 201 -7 -49 201 -7 minecraft:podzol
execute if score #zs room matches 6 run fill -47 201 -5 -41 201 -5 minecraft:podzol
execute if score #zs room matches 6 run fill -49 201 -4 -48 201 -3 minecraft:podzol
execute if score #zs room matches 6 run fill -42 201 -4 -41 201 -3 minecraft:podzol
execute if score #zs room matches 6 run fill -48 201 -2 -46 201 -2 minecraft:podzol
execute if score #zs room matches 6 run fill -44 201 -2 -42 201 -2 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 1 -25 201 5 minecraft:podzol
execute if score #zs room matches 6 run fill -20 201 1 -17 201 1 minecraft:podzol
execute if score #zs room matches 6 run fill -29 201 2 -28 201 6 minecraft:podzol
execute if score #zs room matches 6 run fill -24 201 2 -23 201 12 minecraft:podzol
execute if score #zs room matches 6 run fill -21 201 2 -20 201 2 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 2 -17 201 5 minecraft:podzol
execute if score #zs room matches 6 run fill -30 201 3 -30 201 11 minecraft:podzol
execute if score #zs room matches 6 run fill -22 201 3 -22 201 4 minecraft:podzol
execute if score #zs room matches 6 run fill -31 201 4 -31 201 10 minecraft:podzol
execute if score #zs room matches 6 run fill -32 201 6 -32 201 8 minecraft:podzol
execute if score #zs room matches 6 run fill -26 201 6 -25 201 6 minecraft:podzol
execute if score #zs room matches 6 run fill -16 201 6 -13 201 6 minecraft:podzol
execute if score #zs room matches 6 run fill -29 201 7 -29 201 12 minecraft:podzol
execute if score #zs room matches 6 run fill -25 201 7 -25 201 12 minecraft:podzol
execute if score #zs room matches 6 run fill -13 201 7 -13 201 8 minecraft:podzol
execute if score #zs room matches 6 run fill -28 201 8 -28 201 12 minecraft:podzol
execute if score #zs room matches 6 run fill -26 201 8 -26 201 12 minecraft:podzol
execute if score #zs room matches 6 run fill -22 201 8 -22 201 12 minecraft:podzol
execute if score #zs room matches 6 run fill -14 201 8 -14 201 9 minecraft:podzol
execute if score #zs room matches 6 run fill -4 201 8 -2 201 9 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 9 -27 201 12 minecraft:podzol
execute if score #zs room matches 6 run fill -5 201 9 -5 201 12 minecraft:podzol
execute if score #zs room matches 6 run fill -21 201 10 -20 201 12 minecraft:podzol
execute if score #zs room matches 6 run fill -16 201 10 -15 201 10 minecraft:podzol
execute if score #zs room matches 6 run fill -6 201 10 -6 201 12 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 11 -16 201 11 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 12 -19 201 12 minecraft:podzol
execute if score #zs room matches 6 run fill -4 201 12 -2 201 12 minecraft:podzol
execute if score #zs room matches 6 run fill -42 201 -19 -38 201 -17 minecraft:dirt
execute if score #zs room matches 6 run fill -42 202 -19 -38 202 -17 minecraft:podzol
execute if score #zs room matches 6 run fill -43 201 -17 -43 201 -17 minecraft:dirt
execute if score #zs room matches 6 run fill -43 202 -17 -43 202 -17 minecraft:podzol
execute if score #zs room matches 6 run fill -42 201 -16 -41 201 -15 minecraft:dirt
execute if score #zs room matches 6 run fill -42 202 -16 -41 202 -15 minecraft:podzol
execute if score #zs room matches 6 run fill -38 201 -16 -38 201 -14 minecraft:dirt
execute if score #zs room matches 6 run fill -38 202 -16 -38 202 -14 minecraft:podzol
execute if score #zs room matches 6 run fill -40 201 -14 -40 201 -14 minecraft:dirt
execute if score #zs room matches 6 run fill -40 202 -14 -40 202 -14 minecraft:podzol
execute if score #zs room matches 6 run fill -39 201 -13 -39 201 -11 minecraft:dirt
execute if score #zs room matches 6 run fill -39 202 -13 -39 202 -11 minecraft:podzol
execute if score #zs room matches 6 run fill -37 201 -13 -37 201 -12 minecraft:dirt
execute if score #zs room matches 6 run fill -37 202 -13 -37 202 -12 minecraft:podzol
execute if score #zs room matches 6 run fill -49 201 -12 -49 201 -12 minecraft:dirt
execute if score #zs room matches 6 run fill -49 202 -12 -49 202 -12 minecraft:podzol
execute if score #zs room matches 6 run fill -36 201 -12 -36 201 -12 minecraft:dirt
execute if score #zs room matches 6 run fill -36 202 -12 -36 202 -12 minecraft:podzol
execute if score #zs room matches 6 run fill -38 201 -11 -38 201 -11 minecraft:dirt
execute if score #zs room matches 6 run fill -38 202 -11 -38 202 -11 minecraft:podzol
execute if score #zs room matches 6 run fill -48 201 -5 -48 201 -5 minecraft:dirt
execute if score #zs room matches 6 run fill -48 202 -5 -48 202 -5 minecraft:podzol
execute if score #zs room matches 6 run fill -47 201 -4 -43 201 -3 minecraft:dirt
execute if score #zs room matches 6 run fill -47 202 -4 -43 202 -3 minecraft:podzol
execute if score #zs room matches 6 run fill -45 201 -2 -45 201 -2 minecraft:dirt
execute if score #zs room matches 6 run fill -45 202 -2 -45 202 -2 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 2 -18 201 3 minecraft:dirt
execute if score #zs room matches 6 run fill -19 202 2 -18 202 3 minecraft:podzol
execute if score #zs room matches 6 run fill -21 201 3 -20 201 3 minecraft:dirt
execute if score #zs room matches 6 run fill -21 202 3 -20 202 3 minecraft:podzol
execute if score #zs room matches 6 run fill -21 201 4 -21 201 9 minecraft:dirt
execute if score #zs room matches 6 run fill -21 202 4 -21 202 9 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 4 -18 201 5 minecraft:dirt
execute if score #zs room matches 6 run fill -18 202 4 -18 202 5 minecraft:podzol
execute if score #zs room matches 6 run fill -22 201 5 -22 201 7 minecraft:dirt
execute if score #zs room matches 6 run fill -22 202 5 -22 202 7 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 6 -17 201 6 minecraft:dirt
execute if score #zs room matches 6 run fill -17 202 6 -17 202 6 minecraft:podzol
execute if score #zs room matches 6 run fill -16 201 7 -14 201 7 minecraft:dirt
execute if score #zs room matches 6 run fill -16 202 7 -14 202 7 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 8 -15 201 9 minecraft:dirt
execute if score #zs room matches 6 run fill -15 202 8 -15 202 9 minecraft:podzol
execute if score #zs room matches 6 run fill -20 201 9 -16 201 9 minecraft:dirt
execute if score #zs room matches 6 run fill -20 202 9 -16 202 9 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 10 -17 201 10 minecraft:dirt
execute if score #zs room matches 6 run fill -19 202 10 -17 202 10 minecraft:podzol
execute if score #zs room matches 6 run fill -4 201 10 -2 201 11 minecraft:dirt
execute if score #zs room matches 6 run fill -4 202 10 -2 202 11 minecraft:podzol
execute if score #zs room matches 6 run fill -49 201 -13 -49 201 -13 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -49 202 -13 -49 202 -13 minecraft:podzol
execute if score #zs room matches 6 run fill -49 201 -11 -49 201 -11 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -49 202 -11 -49 202 -11 minecraft:podzol
execute if score #zs room matches 6 run fill -40 201 -16 -39 202 -15 minecraft:dirt
execute if score #zs room matches 6 run fill -40 203 -16 -39 203 -15 minecraft:podzol
execute if score #zs room matches 6 run fill -39 201 -14 -39 202 -14 minecraft:dirt
execute if score #zs room matches 6 run fill -39 203 -14 -39 203 -14 minecraft:podzol
execute if score #zs room matches 6 run fill -38 201 -13 -38 202 -12 minecraft:dirt
execute if score #zs room matches 6 run fill -38 203 -13 -38 203 -12 minecraft:podzol
execute if score #zs room matches 6 run fill -20 201 4 -19 202 8 minecraft:dirt
execute if score #zs room matches 6 run fill -20 203 4 -19 203 8 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 6 -18 202 8 minecraft:dirt
execute if score #zs room matches 6 run fill -18 203 6 -18 203 8 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 7 -17 202 8 minecraft:dirt
execute if score #zs room matches 6 run fill -17 203 7 -17 203 8 minecraft:podzol
execute if score #zs room matches 6 run fill -16 201 8 -16 202 8 minecraft:dirt
execute if score #zs room matches 6 run fill -16 203 8 -16 203 8 minecraft:podzol
execute if score #zs room matches 6 run fill -51 201 -15 -50 202 -13 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -51 203 -15 -50 203 -13 minecraft:podzol
execute if score #zs room matches 6 run fill -54 201 -12 -52 202 -9 minecraft:mossy_stone_bricks
execute if score #zs room matches 7 run fill -54 203 -12 -52 203 -9 minecraft:podzol
execute if score #zs room matches 7 run fill -57 201 -10 -55 202 -9 minecraft:mossy_stone_bricks
execute if score #zs room matches 7 run fill -57 203 -10 -55 203 -9 minecraft:podzol
execute if score #zs room matches 7 run fill -51 201 -10 -50 202 -9 minecraft:mossy_stone_bricks
execute if score #zs room matches 7 run fill -51 203 -10 -50 203 -9 minecraft:podzol
execute if score #zs room matches 7 run fill -57 201 -15 -52 202 -13 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -57 203 -15 -52 203 -13 minecraft:podzol
execute if score #zs room matches 7 run fill -57 201 -12 -55 202 -11 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -57 203 -12 -55 203 -11 minecraft:podzol
execute if score #zs room matches 7 run fill -51 201 -12 -50 202 -11 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -51 203 -12 -50 203 -11 minecraft:podzol
execute if score #zs room matches 7 run fill -38 201 -6 -37 206 -5 minecraft:mossy_stone_bricks
execute if score #zs room matches 7 run fill -38 207 -6 -37 207 -5 minecraft:podzol
execute if score #zs room matches 7 run fill -28 201 7 -28 206 7 minecraft:mossy_stone_bricks
execute if score #zs room matches 7 run fill -28 207 7 -28 207 7 minecraft:podzol
execute if score #zs room matches 7 run fill -27 201 6 -27 206 8 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -27 207 6 -27 207 8 minecraft:podzol
execute if score #zs room matches 7 run fill -26 201 7 -26 206 7 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -26 207 7 -26 207 7 minecraft:podzol
execute if score #zs room matches 7 run fill -48 201 -19 -46 207 -19 minecraft:mossy_stone_bricks
execute if score #zs room matches 7 run fill -48 208 -19 -46 208 -19 minecraft:podzol
execute if score #zs room matches 7 run fill -45 201 -18 -43 207 -18 minecraft:mossy_stone_bricks
execute if score #zs room matches 7 run fill -45 208 -18 -43 208 -18 minecraft:podzol
execute if score #zs room matches 7 run fill -9 201 8 -7 207 8 minecraft:mossy_stone_bricks
execute if score #zs room matches 7 run fill -9 208 8 -7 208 8 minecraft:podzol
execute if score #zs room matches 7 run fill -12 201 9 -12 207 10 minecraft:mossy_stone_bricks
execute if score #zs room matches 7 run fill -12 208 9 -12 208 10 minecraft:podzol
execute if score #zs room matches 7 run fill -8 201 9 -8 207 9 minecraft:mossy_stone_bricks
execute if score #zs room matches 7 run fill -8 208 9 -8 208 9 minecraft:podzol
execute if score #zs room matches 7 run fill -13 201 10 -13 207 10 minecraft:mossy_stone_bricks
execute if score #zs room matches 7 run fill -13 208 10 -13 208 10 minecraft:podzol
execute if score #zs room matches 7 run fill -45 201 -19 -43 207 -19 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -45 208 -19 -43 208 -19 minecraft:podzol
execute if score #zs room matches 7 run fill -48 201 -18 -46 207 -18 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -48 208 -18 -46 208 -18 minecraft:podzol
execute if score #zs room matches 7 run fill -37 201 -11 -36 207 -10 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -37 208 -11 -36 208 -10 minecraft:podzol
execute if score #zs room matches 7 run fill -50 201 -6 -49 207 -5 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -50 208 -6 -49 208 -5 minecraft:podzol
execute if score #zs room matches 7 run fill -8 201 7 -8 207 7 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -8 208 7 -8 208 7 minecraft:podzol
execute if score #zs room matches 7 run fill -13 201 9 -13 207 9 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -13 208 9 -13 208 9 minecraft:podzol
execute if score #zs room matches 7 positioned -36 201 3 run function rlk:room/prop/i_shop_r1
execute if score #zs room matches 7 positioned -34 201 9 run function rlk:room/prop/i_lantern
execute if score #zs room matches 7 positioned -36 201 -15 run function rlk:room/prop/i_lantern
execute if score #zs room matches 7 positioned -27 201 -3 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 7 positioned -29 202 10 run function rlk:room/prop/i_lantern
execute if score #zs room matches 7 positioned -46 202 -5 run function rlk:room/prop/i_pillar
execute if score #zs room matches 7 positioned -4 201 13 run function rlk:room/prop/i_lantern
execute if score #zs room matches 7 positioned -56 201 -6 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 7 positioned -35 201 -4 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 7 positioned -42 202 -5 run function rlk:room/prop/i_rock
execute if score #zs room matches 7 positioned -25 201 -12 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 7 positioned -34 201 18 run function rlk:room/prop/i_lantern
execute if score #zs room matches 7 positioned -32 201 2 run function rlk:room/prop/i_pillar
execute if score #zs room matches 7 positioned -44 201 -9 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 7 positioned -29 201 0 run function rlk:room/prop/i_pillar
execute if score #zs room matches 7 positioned -31 201 -3 run function rlk:room/prop/i_rock
execute if score #zs room matches 7 positioned -57 201 -8 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 7 positioned -55 204 -12 run function rlk:room/prop/i_lantern
execute if score #zs room matches 7 positioned -2 203 10 run function rlk:room/prop/i_lantern
execute if score #zs room matches 7 positioned -24 201 0 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 7 positioned -8 201 16 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -54 204 -13 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -25 201 -8 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -36 201 5 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -24 201 13 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -34 201 8 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned -28 201 -15 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -34 201 -7 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -13 202 6 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -47 201 -15 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -51 204 -12 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -33 201 16 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -20 203 3 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -47 201 -9 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -45 203 -4 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -2 201 14 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -29 201 16 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -37 201 -7 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -21 203 8 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned -53 204 -13 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -2 202 8 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -22 201 18 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -20 202 10 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -29 201 15 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -46 202 -16 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -36 203 -12 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -35 201 16 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -25 201 -14 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -32 201 -9 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -50 201 -4 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -7 201 14 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 run setblock -49 209 -5 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -48 209 -19 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -48 209 -18 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -47 209 -19 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -46 209 -18 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -44 209 -19 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -38 208 -5 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -37 209 -10 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -37 208 -6 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -37 208 -5 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -36 209 -11 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -36 209 -10 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -27 208 7 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -27 208 8 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -13 209 9 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -12 209 9 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -12 209 10 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -8 209 7 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -8 209 8 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -7 209 8 minecraft:short_grass keep
return 8
