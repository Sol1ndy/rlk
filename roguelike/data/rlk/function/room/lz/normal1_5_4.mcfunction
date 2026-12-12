# 구역 건설 (normal1_5, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -40 -41 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -40 -60 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -40 -41 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -39 -41 208 -21 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -39 -41 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 -20 -41 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill -60 201 -20 -60 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -41 201 -20 -41 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -20 -42 208 -1 minecraft:air
execute if score #zs room matches 2 run fill -59 209 -20 -42 209 -1 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -60 200 0 -41 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill -60 201 0 -60 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -41 201 0 -41 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -59 201 19 -42 209 19 minecraft:stone
execute if score #zs room matches 4 run fill -59 201 0 -42 208 18 minecraft:air
execute if score #zs room matches 4 run fill -59 209 0 -42 209 18 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 4 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 -40 -22 209 -40 minecraft:stone
execute if score #zs room matches 5 run fill -40 201 -21 -22 209 -21 minecraft:stone
execute if score #zs room matches 5 run fill -40 201 -39 -22 208 -22 minecraft:air
execute if score #zs room matches 5 run fill -40 209 -39 -22 209 -22 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -39 200 -27 -37 200 -25 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -33 200 -27 -32 200 -24 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -50 200 -34 -49 200 -32 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -50 200 -27 -49 200 -25 minecraft:moss_block
execute if score #zs room matches 5 run fill -45 200 -23 -43 200 -20 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -54 200 -17 -52 200 -14 minecraft:gravel
execute if score #zs room matches 5 run fill -47 200 -31 -43 200 -28 minecraft:gravel
execute if score #zs room matches 5 run fill -28 200 -38 -25 200 -35 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -51 200 15 -47 200 16 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -47 200 -22 -46 200 -19 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -29 200 -25 -28 200 -23 minecraft:gravel
execute if score #zs room matches 5 run fill -57 200 -13 -55 200 -10 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -60 208 -32 -60 209 -31 minecraft:moss_block
execute if score #zs room matches 5 run fill -60 205 -37 -60 208 -35 minecraft:moss_block
execute if score #zs room matches 5 run fill -60 203 -25 -60 205 -24 minecraft:andesite
execute if score #zs room matches 5 run fill -60 201 -40 -60 203 -37 minecraft:moss_block
execute if score #zs room matches 5 run fill -51 206 -40 -49 207 -40 minecraft:andesite
execute if score #zs room matches 5 run fill -52 210 -40 -49 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 209 -40 -60 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -47 210 -40 -47 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -58 204 -40 -56 206 -40 minecraft:andesite
execute if score #zs room matches 5 run fill -60 210 -13 -60 210 -9 minecraft:tuff
execute if score #zs room matches 5 run fill -60 203 -12 -60 204 -11 minecraft:tuff
execute if score #zs room matches 5 run fill -60 208 -6 -60 208 -5 minecraft:cobblestone
execute if score #zs room matches 5 run fill -41 209 -9 -41 210 -6 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -41 210 -4 -41 210 -3 minecraft:calcite
execute if score #zs room matches 5 run fill -41 209 -7 -41 210 -7 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 209 11 -60 210 12 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 201 7 -60 201 12 minecraft:cobblestone
execute if score #zs room matches 5 run fill -41 201 12 -41 210 12 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -41 207 4 -41 209 4 minecraft:calcite
execute if score #zs room matches 5 run fill -41 204 11 -41 205 15 minecraft:andesite
execute if score #zs room matches 5 run fill -41 204 18 -41 207 18 minecraft:cobblestone
execute if score #zs room matches 5 run fill -52 204 19 -48 206 19 minecraft:andesite
execute if score #zs room matches 5 run fill -53 210 19 -53 210 19 minecraft:tuff
execute if score #zs room matches 5 run fill -55 210 19 -51 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -48 209 19 -48 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -52 206 19 -48 208 19 minecraft:calcite
execute if score #zs room matches 6 run fill -50 203 19 -49 205 19 minecraft:tuff
execute if score #zs room matches 6 run fill -21 206 -30 -21 207 -29 minecraft:tuff
execute if score #zs room matches 6 run fill -21 201 -31 -21 210 -31 minecraft:stripped_dark_oak_log
execute if score #zs room matches 6 run fill -21 201 -27 -21 201 -27 minecraft:cobblestone
execute if score #zs room matches 6 run fill -37 208 -40 -32 208 -40 minecraft:tuff
execute if score #zs room matches 6 run fill -35 207 -40 -35 207 -40 minecraft:andesite
execute if score #zs room matches 6 run fill -24 210 -21 -23 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 6 run fill -37 205 -21 -37 207 -21 minecraft:andesite
execute if score #zs room matches 6 run fill -26 210 -21 -24 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 6 run fill -24 207 -21 -24 209 -21 minecraft:moss_block
execute if score #zs room matches 6 run fill -27 209 -21 -22 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 6 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -59 210 -40 -41 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -59 210 -39 -41 210 -21 minecraft:air
execute if score #zs room matches 6 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -41 210 -20 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -59 210 -20 -42 210 -1 minecraft:air
execute if score #zs room matches 6 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -41 210 0 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -59 210 19 -42 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -59 210 0 -42 210 18 minecraft:air
execute if score #zs room matches 6 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -40 210 -40 -22 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -40 210 -21 -22 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -40 210 -39 -22 210 -22 minecraft:air
execute if score #zs room matches 6 run fill -42 201 -39 -41 201 -38 minecraft:podzol
execute if score #zs room matches 6 run fill -53 201 -38 -49 201 -38 minecraft:podzol
execute if score #zs room matches 6 run fill -43 201 -38 -43 201 -34 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 -38 -31 201 -38 minecraft:podzol
execute if score #zs room matches 6 run fill -54 201 -37 -53 201 -37 minecraft:podzol
execute if score #zs room matches 6 run fill -49 201 -37 -48 201 -37 minecraft:podzol
execute if score #zs room matches 6 run fill -42 201 -37 -42 201 -36 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 -37 -32 201 -34 minecraft:podzol
execute if score #zs room matches 6 run fill -54 201 -36 -54 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -48 201 -36 -48 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -44 201 -36 -44 201 -34 minecraft:podzol
execute if score #zs room matches 6 run fill -53 201 -35 -49 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -40 201 -35 -34 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -42 201 -34 -41 201 -31 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 -33 -33 201 -32 minecraft:podzol
execute if score #zs room matches 6 run fill -41 201 -30 -41 201 -30 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 -28 -58 201 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -57 201 -26 -55 201 -26 minecraft:podzol
execute if score #zs room matches 6 run fill -54 201 -25 -52 201 -25 minecraft:podzol
execute if score #zs room matches 6 run fill -52 201 -24 -51 201 -23 minecraft:podzol
execute if score #zs room matches 6 run fill -51 201 -22 -51 201 -20 minecraft:podzol
execute if score #zs room matches 6 run fill -52 201 -21 -52 201 -19 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 -20 -53 201 -20 minecraft:podzol
execute if score #zs room matches 6 run fill -52 201 -9 -50 201 -4 minecraft:podzol
execute if score #zs room matches 6 run fill -53 201 -8 -53 201 -6 minecraft:podzol
execute if score #zs room matches 6 run fill -49 201 -8 -49 201 -2 minecraft:podzol
execute if score #zs room matches 6 run fill -47 201 -8 -47 201 -2 minecraft:podzol
execute if score #zs room matches 6 run fill -57 201 -7 -54 201 -7 minecraft:podzol
execute if score #zs room matches 6 run fill -48 201 -7 -48 201 -3 minecraft:podzol
execute if score #zs room matches 6 run fill -46 201 -7 -46 201 -2 minecraft:podzol
execute if score #zs room matches 6 run fill -58 201 -6 -56 201 -6 minecraft:podzol
execute if score #zs room matches 6 run fill -54 201 -6 -54 201 -6 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 -5 -58 201 -4 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 -3 -59 201 -2 minecraft:podzol
execute if score #zs room matches 6 run fill -51 201 -3 -50 201 -2 minecraft:podzol
execute if score #zs room matches 6 run fill -45 201 -3 -45 201 -1 minecraft:podzol
execute if score #zs room matches 6 run fill -58 201 -2 -58 201 -2 minecraft:podzol
execute if score #zs room matches 6 run fill -52 201 -2 -52 201 1 minecraft:podzol
execute if score #zs room matches 6 run fill -44 201 -2 -44 201 1 minecraft:podzol
execute if score #zs room matches 6 run fill -51 201 -1 -51 201 -1 minecraft:podzol
execute if score #zs room matches 6 run fill -43 201 -1 -43 201 5 minecraft:podzol
execute if score #zs room matches 6 run fill -56 201 0 -56 201 1 minecraft:podzol
execute if score #zs room matches 6 run fill -54 201 0 -53 201 3 minecraft:podzol
execute if score #zs room matches 6 run fill -55 201 1 -55 201 1 minecraft:podzol
execute if score #zs room matches 6 run fill -42 201 1 -42 201 3 minecraft:podzol
execute if score #zs room matches 6 run fill -52 201 3 -52 201 6 minecraft:podzol
execute if score #zs room matches 6 run fill -44 201 3 -44 201 6 minecraft:podzol
execute if score #zs room matches 6 run fill -53 201 4 -53 201 5 minecraft:podzol
execute if score #zs room matches 6 run fill -51 201 5 -51 201 7 minecraft:podzol
execute if score #zs room matches 6 run fill -45 201 5 -45 201 7 minecraft:podzol
execute if score #zs room matches 6 run fill -50 201 6 -49 201 7 minecraft:podzol
execute if score #zs room matches 6 run fill -47 201 6 -46 201 7 minecraft:podzol
execute if score #zs room matches 6 run fill -48 201 7 -48 201 8 minecraft:podzol
execute if score #zs room matches 6 run fill -49 201 8 -49 201 8 minecraft:podzol
execute if score #zs room matches 6 run fill -47 201 8 -47 201 8 minecraft:podzol
execute if score #zs room matches 6 run fill -40 201 -39 -35 201 -36 minecraft:dirt
execute if score #zs room matches 6 run fill -40 202 -39 -35 202 -36 minecraft:podzol
execute if score #zs room matches 6 run fill -34 201 -38 -34 201 -36 minecraft:dirt
execute if score #zs room matches 6 run fill -34 202 -38 -34 202 -36 minecraft:podzol
execute if score #zs room matches 6 run fill -52 201 -37 -50 201 -36 minecraft:dirt
execute if score #zs room matches 6 run fill -52 202 -37 -50 202 -36 minecraft:podzol
execute if score #zs room matches 6 run fill -41 201 -37 -41 201 -35 minecraft:dirt
execute if score #zs room matches 6 run fill -41 202 -37 -41 202 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -53 201 -36 -53 201 -36 minecraft:dirt
execute if score #zs room matches 6 run fill -53 202 -36 -53 202 -36 minecraft:podzol
execute if score #zs room matches 6 run fill -49 201 -36 -49 201 -36 minecraft:dirt
execute if score #zs room matches 6 run fill -49 202 -36 -49 202 -36 minecraft:podzol
execute if score #zs room matches 6 run fill -42 201 -35 -42 201 -35 minecraft:dirt
execute if score #zs room matches 6 run fill -42 202 -35 -42 202 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 -26 -58 201 -26 minecraft:dirt
execute if score #zs room matches 6 run fill -59 202 -26 -58 202 -26 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 -25 -59 201 -25 minecraft:dirt
execute if score #zs room matches 6 run fill -59 202 -25 -59 202 -25 minecraft:podzol
execute if score #zs room matches 6 run fill -57 201 -25 -55 201 -25 minecraft:dirt
execute if score #zs room matches 6 run fill -57 202 -25 -55 202 -25 minecraft:podzol
execute if score #zs room matches 6 run fill -54 201 -24 -53 201 -24 minecraft:dirt
execute if score #zs room matches 6 run fill -54 202 -24 -53 202 -24 minecraft:podzol
execute if score #zs room matches 6 run fill -53 201 -23 -53 201 -21 minecraft:dirt
execute if score #zs room matches 6 run fill -53 202 -23 -53 202 -21 minecraft:podzol
execute if score #zs room matches 6 run fill -52 201 -22 -52 201 -22 minecraft:dirt
execute if score #zs room matches 6 run fill -52 202 -22 -52 202 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 -21 -54 201 -21 minecraft:dirt
execute if score #zs room matches 6 run fill -59 202 -21 -54 202 -21 minecraft:podzol
execute if score #zs room matches 6 run fill -55 201 -6 -55 201 0 minecraft:dirt
execute if score #zs room matches 6 run fill -55 202 -6 -55 202 0 minecraft:podzol
execute if score #zs room matches 6 run fill -57 201 -5 -56 201 -2 minecraft:dirt
execute if score #zs room matches 6 run fill -57 202 -5 -56 202 -2 minecraft:podzol
execute if score #zs room matches 6 run fill -54 201 -5 -53 201 -1 minecraft:dirt
execute if score #zs room matches 6 run fill -54 202 -5 -53 202 -1 minecraft:podzol
execute if score #zs room matches 6 run fill -58 201 -3 -58 201 -3 minecraft:dirt
execute if score #zs room matches 6 run fill -58 202 -3 -58 202 -3 minecraft:podzol
execute if score #zs room matches 6 run fill -52 201 -3 -52 201 -3 minecraft:dirt
execute if score #zs room matches 6 run fill -52 202 -3 -52 202 -3 minecraft:podzol
execute if score #zs room matches 6 run fill -48 201 -2 -48 201 6 minecraft:dirt
execute if score #zs room matches 6 run fill -48 202 -2 -48 202 6 minecraft:podzol
execute if score #zs room matches 6 run fill -56 201 -1 -56 201 -1 minecraft:dirt
execute if score #zs room matches 6 run fill -56 202 -1 -56 202 -1 minecraft:podzol
execute if score #zs room matches 6 run fill -50 201 -1 -49 201 5 minecraft:dirt
execute if score #zs room matches 6 run fill -50 202 -1 -49 202 5 minecraft:podzol
execute if score #zs room matches 6 run fill -47 201 -1 -46 201 5 minecraft:dirt
execute if score #zs room matches 6 run fill -47 202 -1 -46 202 5 minecraft:podzol
execute if score #zs room matches 6 run fill -51 201 0 -51 201 4 minecraft:dirt
execute if score #zs room matches 6 run fill -51 202 0 -51 202 4 minecraft:podzol
execute if score #zs room matches 6 run fill -45 201 0 -45 201 4 minecraft:dirt
execute if score #zs room matches 6 run fill -45 202 0 -45 202 4 minecraft:podzol
execute if score #zs room matches 6 run fill -52 201 2 -52 201 2 minecraft:dirt
execute if score #zs room matches 6 run fill -52 202 2 -52 202 2 minecraft:podzol
execute if score #zs room matches 6 run fill -44 201 2 -44 201 2 minecraft:dirt
execute if score #zs room matches 6 run fill -44 202 2 -44 202 2 minecraft:podzol
execute if score #zs room matches 6 run fill -58 201 -25 -58 202 -22 minecraft:dirt
execute if score #zs room matches 6 run fill -58 203 -25 -58 203 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 -24 -59 202 -22 minecraft:dirt
execute if score #zs room matches 6 run fill -59 203 -24 -59 203 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -57 201 -24 -55 202 -22 minecraft:dirt
execute if score #zs room matches 6 run fill -57 203 -24 -55 203 -22 minecraft:podzol
execute if score #zs room matches 7 run fill -54 201 -23 -54 202 -22 minecraft:dirt
execute if score #zs room matches 7 run fill -54 203 -23 -54 203 -22 minecraft:podzol
execute if score #zs room matches 7 run fill -45 201 -37 -45 206 -37 minecraft:mossy_stone_bricks
execute if score #zs room matches 7 run fill -45 207 -37 -45 207 -37 minecraft:podzol
execute if score #zs room matches 7 run fill -32 201 -30 -31 206 -29 minecraft:mossy_stone_bricks
execute if score #zs room matches 7 run fill -32 207 -30 -31 207 -29 minecraft:podzol
execute if score #zs room matches 7 run fill -46 201 -37 -46 206 -36 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -46 207 -37 -46 207 -36 minecraft:podzol
execute if score #zs room matches 7 run fill -45 201 -36 -45 206 -36 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -45 207 -36 -45 207 -36 minecraft:podzol
execute if score #zs room matches 7 run fill -56 201 -37 -55 207 -37 minecraft:mossy_stone_bricks
execute if score #zs room matches 7 run fill -56 208 -37 -55 208 -37 minecraft:podzol
execute if score #zs room matches 7 run fill -49 201 -9 -49 207 -9 minecraft:mossy_stone_bricks
execute if score #zs room matches 7 run fill -49 208 -9 -49 208 -9 minecraft:podzol
execute if score #zs room matches 7 run fill -59 201 0 -58 207 1 minecraft:mossy_stone_bricks
execute if score #zs room matches 7 run fill -59 208 0 -58 208 1 minecraft:podzol
execute if score #zs room matches 7 run fill -54 201 6 -54 207 7 minecraft:mossy_stone_bricks
execute if score #zs room matches 7 run fill -54 208 6 -54 208 7 minecraft:podzol
execute if score #zs room matches 7 run fill -34 201 -39 -29 207 -39 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -34 208 -39 -29 208 -39 minecraft:podzol
execute if score #zs room matches 7 run fill -57 201 -36 -55 207 -36 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -57 208 -36 -55 208 -36 minecraft:podzol
execute if score #zs room matches 7 run fill -57 201 -35 -56 207 -35 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -57 208 -35 -56 208 -35 minecraft:podzol
execute if score #zs room matches 7 run fill -29 201 -32 -28 207 -31 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -29 208 -32 -28 208 -31 minecraft:podzol
execute if score #zs room matches 7 run fill -48 201 -10 -48 207 -8 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -48 208 -10 -48 208 -8 minecraft:podzol
execute if score #zs room matches 7 run fill -47 201 -9 -47 207 -9 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -47 208 -9 -47 208 -9 minecraft:podzol
execute if score #zs room matches 7 run fill -59 201 -1 -57 207 -1 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -59 208 -1 -57 208 -1 minecraft:podzol
execute if score #zs room matches 7 run fill -57 201 0 -57 207 3 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -57 208 0 -57 208 3 minecraft:podzol
execute if score #zs room matches 7 run fill -59 201 2 -58 207 3 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -59 208 2 -58 208 3 minecraft:podzol
execute if score #zs room matches 7 run fill -55 201 6 -55 207 7 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -55 208 6 -55 208 7 minecraft:podzol
execute if score #zs room matches 7 positioned -48 201 13 run function rlk:room/prop/i_house_c
execute if score #zs room matches 7 positioned -43 201 -21 run function rlk:room/prop/i_lantern
execute if score #zs room matches 7 positioned -51 201 -12 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 7 positioned -54 203 -21 run function rlk:room/prop/i_pillar
execute if score #zs room matches 7 positioned -40 203 -37 run function rlk:room/prop/i_lantern
execute if score #zs room matches 7 positioned -45 202 5 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 7 positioned -45 201 -19 run function rlk:room/prop/i_torii_z
execute if score #zs room matches 7 positioned -38 201 -22 run function rlk:room/prop/i_pillar
execute if score #zs room matches 7 positioned -57 201 14 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 7 positioned -38 201 -30 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 7 positioned -59 201 -7 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -57 201 7 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -48 203 -1 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -40 201 -24 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -35 201 -24 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -52 201 -14 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -42 202 -33 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned -45 203 0 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -59 202 -5 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -59 204 -23 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned -56 201 -14 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -37 202 -35 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -26 201 -39 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned -27 201 -34 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -37 203 -37 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned -33 201 -23 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -54 201 -30 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -25 201 -32 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned -56 201 2 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -48 201 16 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned -47 202 -5 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -55 202 -7 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -45 201 -10 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -57 201 -15 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -53 201 7 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -48 201 -34 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -22 201 -32 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -50 201 -21 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned -46 201 -12 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -50 201 -22 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -52 202 0 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -56 201 18 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -37 201 -26 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -51 201 9 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -59 201 -35 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -31 201 -34 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 run setblock -59 209 0 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -59 209 1 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -58 209 0 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -58 209 1 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -57 209 -36 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -57 209 -35 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -57 209 -1 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -57 209 1 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -57 209 3 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -56 209 -37 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -56 209 -36 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -56 209 -35 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -55 209 -37 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -55 209 -36 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -49 209 -9 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -48 209 -10 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -48 209 -9 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -48 209 -8 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -47 209 -9 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -46 208 -37 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -46 208 -36 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -45 208 -37 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -33 209 -39 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -32 209 -39 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -32 208 -29 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -31 209 -39 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -31 208 -30 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -31 208 -29 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -30 209 -39 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -29 209 -39 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -29 209 -32 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -28 209 -32 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 positioned -45 201 -26 run function rlk:room/prop/i_sakura_big
execute if score #zs room matches 8 positioned -53 201 12 run function rlk:room/prop/i_sakura_big
return 8
