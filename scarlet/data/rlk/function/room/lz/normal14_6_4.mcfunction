# 구역 건설 (normal14_6, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -40 -41 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -40 -60 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -40 -41 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -21 -41 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -39 -41 208 -22 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -39 -41 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 -40 -21 209 -40 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -39 -21 208 -21 minecraft:air
execute if score #zs room matches 2 run fill -40 209 -39 -21 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill -40 201 -20 -40 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -39 201 -1 -22 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill -39 201 -20 -22 208 -2 minecraft:air
execute if score #zs room matches 4 run fill -39 209 -20 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -40 -2 209 -40 minecraft:stone
execute if score #zs room matches 5 run fill -20 201 -21 -2 209 -21 minecraft:stone
execute if score #zs room matches 5 run fill -20 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 5 run fill -20 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -22 200 -32 -21 200 -31 minecraft:packed_mud
execute if score #zs room matches 5 run fill -32 200 -36 -30 200 -34 minecraft:gravel
execute if score #zs room matches 5 run fill -51 200 -38 -50 200 -35 minecraft:gravel
execute if score #zs room matches 5 run fill -52 200 -29 -49 200 -26 minecraft:packed_mud
execute if score #zs room matches 5 run fill -32 200 -24 -30 200 -23 minecraft:gravel
execute if score #zs room matches 5 run fill -34 200 -8 -31 200 -7 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -36 200 -9 -35 200 -8 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -26 200 -21 -25 200 -20 minecraft:moss_block
execute if score #zs room matches 5 run fill -60 210 -34 -60 210 -32 minecraft:andesite
execute if score #zs room matches 5 run fill -60 201 -26 -60 210 -26 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -60 202 -31 -60 202 -29 minecraft:moss_block
execute if score #zs room matches 5 run fill -60 210 -27 -60 210 -26 minecraft:cobblestone
execute if score #zs room matches 5 run fill -60 207 -37 -60 207 -33 minecraft:andesite
execute if score #zs room matches 5 run fill -41 209 -40 -41 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -53 210 -40 -51 210 -40 minecraft:andesite
execute if score #zs room matches 5 run fill -43 210 -40 -41 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -47 203 -40 -43 206 -40 minecraft:tuff
execute if score #zs room matches 5 run fill -51 210 -21 -51 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -52 208 -21 -52 210 -21 minecraft:tuff
execute if score #zs room matches 5 run fill -49 204 -21 -48 205 -21 minecraft:tuff
execute if score #zs room matches 5 run fill -52 203 -21 -52 205 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill -47 209 -21 -43 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -48 201 -21 -43 201 -21 minecraft:cobblestone
execute if score #zs room matches 5 run fill -37 201 -40 -35 203 -40 minecraft:tuff
execute if score #zs room matches 5 run fill -31 209 -40 -27 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -35 210 -40 -32 210 -40 minecraft:calcite
execute if score #zs room matches 5 run fill -37 207 -40 -33 209 -40 minecraft:cobblestone
execute if score #zs room matches 5 run fill -29 201 -40 -29 201 -40 minecraft:cobblestone
execute if score #zs room matches 5 run fill -40 210 -14 -40 210 -12 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 209 -19 -40 210 -17 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 208 -16 -21 210 -14 minecraft:moss_block
execute if score #zs room matches 5 run fill -21 209 -9 -21 210 -7 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 203 -6 -21 206 -3 minecraft:tuff
execute if score #zs room matches 5 run fill -21 201 -14 -21 210 -14 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -21 201 -8 -21 201 -3 minecraft:calcite
execute if score #zs room matches 5 run fill -40 209 -1 -35 210 -1 minecraft:andesite
execute if score #zs room matches 5 run fill -37 204 -1 -37 206 -1 minecraft:tuff
execute if score #zs room matches 5 run fill -35 210 -1 -30 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -33 209 -1 -32 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -34 210 -1 -30 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 201 -25 -1 201 -25 minecraft:cobblestone
execute if score #zs room matches 5 run fill -1 209 -38 -1 210 -36 minecraft:moss_block
execute if score #zs room matches 5 run fill -1 209 -36 -1 210 -31 minecraft:tuff
execute if score #zs room matches 5 run fill -1 201 -36 -1 201 -32 minecraft:cobblestone
execute if score #zs room matches 5 run fill -1 210 -26 -1 210 -21 minecraft:calcite
execute if score #zs room matches 5 run fill -1 201 -30 -1 210 -30 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -16 206 -40 -12 206 -40 minecraft:tuff
execute if score #zs room matches 5 run fill -10 209 -40 -7 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 6 run fill -14 201 -40 -9 201 -40 minecraft:calcite
execute if score #zs room matches 6 run fill -6 209 -40 -4 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 6 run fill -13 210 -21 -9 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 6 run fill -12 205 -21 -11 208 -21 minecraft:tuff
execute if score #zs room matches 6 run fill -7 201 -21 -6 203 -21 minecraft:cobblestone
execute if score #zs room matches 6 run fill -19 210 -21 -14 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 6 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -59 210 -40 -41 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -59 210 -21 -41 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -59 210 -39 -41 210 -22 minecraft:air
execute if score #zs room matches 6 run fill -40 210 -40 -21 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -40 210 -39 -21 210 -21 minecraft:air
execute if score #zs room matches 6 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -39 210 -20 -22 210 -2 minecraft:air
execute if score #zs room matches 6 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -20 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -20 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -20 210 -39 -2 210 -22 minecraft:air
execute if score #zs room matches 6 run fill -27 201 -39 -19 201 -38 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 -37 -26 201 -37 minecraft:podzol
execute if score #zs room matches 6 run fill -23 201 -37 -19 201 -34 minecraft:podzol
execute if score #zs room matches 6 run fill -44 201 -36 -42 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -26 201 -36 -26 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -46 201 -35 -45 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -41 201 -35 -40 201 -34 minecraft:podzol
execute if score #zs room matches 6 run fill -25 201 -35 -24 201 -34 minecraft:podzol
execute if score #zs room matches 6 run fill -10 201 -35 -9 201 -33 minecraft:podzol
execute if score #zs room matches 6 run fill -45 201 -34 -45 201 -34 minecraft:podzol
execute if score #zs room matches 6 run fill -8 201 -34 -7 201 -32 minecraft:podzol
execute if score #zs room matches 6 run fill -40 201 -33 -39 201 -31 minecraft:podzol
execute if score #zs room matches 6 run fill -22 201 -33 -21 201 -33 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 -32 -57 201 -32 minecraft:podzol
execute if score #zs room matches 6 run fill -47 201 -32 -47 201 -31 minecraft:podzol
execute if score #zs room matches 6 run fill -16 201 -32 -11 201 -32 minecraft:podzol
execute if score #zs room matches 6 run fill -57 201 -31 -56 201 -31 minecraft:podzol
execute if score #zs room matches 6 run fill -46 201 -31 -46 201 -29 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 -31 -16 201 -30 minecraft:podzol
execute if score #zs room matches 6 run fill -7 201 -31 -7 201 -24 minecraft:podzol
execute if score #zs room matches 6 run fill -55 201 -30 -55 201 -29 minecraft:podzol
execute if score #zs room matches 6 run fill -45 201 -30 -45 201 -29 minecraft:podzol
execute if score #zs room matches 6 run fill -41 201 -30 -40 201 -29 minecraft:podzol
execute if score #zs room matches 6 run fill -54 201 -29 -54 201 -26 minecraft:podzol
execute if score #zs room matches 6 run fill -44 201 -29 -42 201 -28 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 -29 -17 201 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -16 201 -28 -16 201 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 -26 -14 201 -24 minecraft:podzol
execute if score #zs room matches 6 run fill -8 201 -26 -8 201 -24 minecraft:podzol
execute if score #zs room matches 6 run fill -40 201 -25 -36 201 -25 minecraft:podzol
execute if score #zs room matches 6 run fill -13 201 -25 -13 201 -23 minecraft:podzol
execute if score #zs room matches 6 run fill -9 201 -25 -9 201 -23 minecraft:podzol
execute if score #zs room matches 6 run fill -50 201 -24 -50 201 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -42 201 -24 -40 201 -24 minecraft:podzol
execute if score #zs room matches 6 run fill -36 201 -24 -34 201 -24 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 -24 -10 201 -23 minecraft:podzol
execute if score #zs room matches 6 run fill -43 201 -23 -42 201 -23 minecraft:podzol
execute if score #zs room matches 6 run fill -34 201 -23 -33 201 -23 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 -22 -58 201 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -43 201 -22 -43 201 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 -22 -33 201 -21 minecraft:podzol
execute if score #zs room matches 6 run fill -32 201 -21 -32 201 -17 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 -17 -33 201 -15 minecraft:podzol
execute if score #zs room matches 6 run fill -34 201 -15 -34 201 -15 minecraft:podzol
execute if score #zs room matches 6 run fill -39 201 -13 -36 201 -13 minecraft:podzol
execute if score #zs room matches 6 run fill -29 201 -13 -27 201 -13 minecraft:podzol
execute if score #zs room matches 6 run fill -44 201 -34 -42 201 -30 minecraft:dirt
execute if score #zs room matches 6 run fill -44 202 -34 -42 202 -30 minecraft:podzol
execute if score #zs room matches 6 run fill -41 201 -33 -41 201 -31 minecraft:dirt
execute if score #zs room matches 6 run fill -41 202 -33 -41 202 -31 minecraft:podzol
execute if score #zs room matches 6 run fill -45 201 -32 -45 201 -31 minecraft:dirt
execute if score #zs room matches 6 run fill -45 202 -32 -45 202 -31 minecraft:podzol
execute if score #zs room matches 6 run fill -10 201 -32 -9 201 -26 minecraft:dirt
execute if score #zs room matches 6 run fill -10 202 -32 -9 202 -26 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 -31 -58 201 -30 minecraft:dirt
execute if score #zs room matches 6 run fill -59 202 -31 -58 202 -30 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 -31 -11 201 -30 minecraft:dirt
execute if score #zs room matches 6 run fill -15 202 -31 -11 202 -30 minecraft:podzol
execute if score #zs room matches 6 run fill -8 201 -31 -8 201 -27 minecraft:dirt
execute if score #zs room matches 6 run fill -8 202 -31 -8 202 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -57 201 -30 -56 201 -30 minecraft:dirt
execute if score #zs room matches 6 run fill -57 202 -30 -56 202 -30 minecraft:podzol
execute if score #zs room matches 6 run fill -56 201 -29 -56 201 -26 minecraft:dirt
execute if score #zs room matches 6 run fill -56 202 -29 -56 202 -26 minecraft:podzol
execute if score #zs room matches 6 run fill -16 201 -29 -13 201 -29 minecraft:dirt
execute if score #zs room matches 6 run fill -16 202 -29 -13 202 -29 minecraft:podzol
execute if score #zs room matches 6 run fill -55 201 -28 -55 201 -26 minecraft:dirt
execute if score #zs room matches 6 run fill -55 202 -28 -55 202 -26 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 -28 -13 201 -27 minecraft:dirt
execute if score #zs room matches 6 run fill -15 202 -28 -13 202 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 -27 -11 201 -25 minecraft:dirt
execute if score #zs room matches 6 run fill -12 202 -27 -11 202 -25 minecraft:podzol
execute if score #zs room matches 6 run fill -13 201 -26 -13 201 -26 minecraft:dirt
execute if score #zs room matches 6 run fill -13 202 -26 -13 202 -26 minecraft:podzol
execute if score #zs room matches 6 run fill -10 201 -25 -10 201 -25 minecraft:dirt
execute if score #zs room matches 6 run fill -10 202 -25 -10 202 -25 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 -24 -58 201 -23 minecraft:dirt
execute if score #zs room matches 6 run fill -59 202 -24 -58 202 -23 minecraft:podzol
execute if score #zs room matches 6 run fill -39 201 -24 -37 201 -23 minecraft:dirt
execute if score #zs room matches 6 run fill -39 202 -24 -37 202 -23 minecraft:podzol
execute if score #zs room matches 6 run fill -51 201 -23 -51 201 -22 minecraft:dirt
execute if score #zs room matches 6 run fill -51 202 -23 -51 202 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -41 201 -23 -40 201 -22 minecraft:dirt
execute if score #zs room matches 6 run fill -41 202 -23 -40 202 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -36 201 -23 -35 201 -22 minecraft:dirt
execute if score #zs room matches 6 run fill -36 202 -23 -35 202 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -42 201 -22 -42 201 -22 minecraft:dirt
execute if score #zs room matches 6 run fill -42 202 -22 -42 202 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -34 201 -22 -34 201 -16 minecraft:dirt
execute if score #zs room matches 6 run fill -34 202 -22 -34 202 -16 minecraft:podzol
execute if score #zs room matches 6 run fill -35 201 -21 -35 201 -21 minecraft:dirt
execute if score #zs room matches 6 run fill -35 202 -21 -35 202 -21 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 -20 -33 201 -18 minecraft:dirt
execute if score #zs room matches 6 run fill -33 202 -20 -33 202 -18 minecraft:podzol
execute if score #zs room matches 6 run fill -35 201 -17 -35 201 -16 minecraft:dirt
execute if score #zs room matches 6 run fill -35 202 -17 -35 202 -16 minecraft:podzol
execute if score #zs room matches 6 run fill -36 201 -16 -36 201 -15 minecraft:dirt
execute if score #zs room matches 6 run fill -36 202 -16 -36 202 -15 minecraft:podzol
execute if score #zs room matches 6 run fill -39 201 -15 -37 201 -14 minecraft:dirt
execute if score #zs room matches 6 run fill -39 202 -15 -37 202 -14 minecraft:podzol
execute if score #zs room matches 6 run fill -28 201 -12 -28 201 -12 minecraft:dirt
execute if score #zs room matches 6 run fill -28 202 -12 -28 202 -12 minecraft:podzol
execute if score #zs room matches 6 run fill -51 201 -24 -51 201 -24 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -51 202 -24 -51 202 -24 minecraft:podzol
execute if score #zs room matches 6 run fill -29 201 -12 -29 201 -12 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -29 202 -12 -29 202 -12 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 -12 -27 201 -12 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -27 202 -12 -27 202 -12 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 -29 -57 202 -26 minecraft:dirt
execute if score #zs room matches 6 run fill -59 203 -29 -57 203 -26 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 -25 -58 202 -25 minecraft:dirt
execute if score #zs room matches 6 run fill -59 203 -25 -58 203 -25 minecraft:podzol
execute if score #zs room matches 6 run fill -39 201 -22 -37 202 -16 minecraft:dirt
execute if score #zs room matches 6 run fill -39 203 -22 -37 203 -16 minecraft:podzol
execute if score #zs room matches 6 run fill -40 201 -21 -40 202 -21 minecraft:dirt
execute if score #zs room matches 6 run fill -40 203 -21 -40 203 -21 minecraft:podzol
execute if score #zs room matches 7 run fill -36 201 -21 -36 202 -17 minecraft:dirt
execute if score #zs room matches 7 run fill -36 203 -21 -36 203 -17 minecraft:podzol
execute if score #zs room matches 7 run fill -35 201 -20 -35 202 -18 minecraft:dirt
execute if score #zs room matches 7 run fill -35 203 -20 -35 203 -18 minecraft:podzol
execute if score #zs room matches 7 run fill -28 201 -11 -28 202 -11 minecraft:dirt
execute if score #zs room matches 7 run fill -28 203 -11 -28 203 -11 minecraft:podzol
execute if score #zs room matches 7 run fill -57 201 -25 -52 202 -25 minecraft:mossy_stone_bricks
execute if score #zs room matches 7 run fill -57 203 -25 -52 203 -25 minecraft:podzol
execute if score #zs room matches 7 run fill -57 201 -24 -55 202 -23 minecraft:mossy_stone_bricks
execute if score #zs room matches 7 run fill -57 203 -24 -55 203 -23 minecraft:podzol
execute if score #zs room matches 7 run fill -54 201 -24 -52 202 -22 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -54 203 -24 -52 203 -22 minecraft:podzol
execute if score #zs room matches 7 run fill -57 201 -22 -55 202 -22 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -57 203 -22 -55 203 -22 minecraft:podzol
execute if score #zs room matches 7 run fill -29 201 -11 -29 202 -11 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -29 203 -11 -29 203 -11 minecraft:podzol
execute if score #zs room matches 7 run fill -27 201 -11 -27 202 -11 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -27 203 -11 -27 203 -11 minecraft:podzol
execute if score #zs room matches 7 run fill -27 201 -6 -25 203 -5 minecraft:mossy_stone_bricks
execute if score #zs room matches 7 run fill -27 204 -6 -25 204 -5 minecraft:podzol
execute if score #zs room matches 7 run fill -29 201 -10 -25 203 -7 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -29 204 -10 -25 204 -7 minecraft:podzol
execute if score #zs room matches 7 run fill -29 201 -6 -28 203 -5 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -29 204 -6 -28 204 -5 minecraft:podzol
execute if score #zs room matches 7 run fill -17 201 -26 -16 206 -25 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -17 207 -26 -16 207 -25 minecraft:podzol
execute if score #zs room matches 7 run fill -25 201 -36 -25 207 -36 minecraft:mossy_stone_bricks
execute if score #zs room matches 7 run fill -25 208 -36 -25 208 -36 minecraft:podzol
execute if score #zs room matches 7 run fill -25 201 -37 -24 207 -37 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -25 208 -37 -24 208 -37 minecraft:podzol
execute if score #zs room matches 7 run fill -24 201 -36 -24 207 -36 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -24 208 -36 -24 208 -36 minecraft:podzol
execute if score #zs room matches 7 run fill -46 201 -34 -46 207 -32 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -46 208 -34 -46 208 -32 minecraft:podzol
execute if score #zs room matches 7 run fill -47 201 -33 -47 207 -33 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -47 208 -33 -47 208 -33 minecraft:podzol
execute if score #zs room matches 7 run fill -45 201 -33 -45 207 -33 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -45 208 -33 -45 208 -33 minecraft:podzol
execute if score #zs room matches 7 run fill -12 201 -29 -11 207 -28 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -12 208 -29 -11 208 -28 minecraft:podzol
execute if score #zs room matches 7 run fill -35 201 -15 -35 207 -13 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -35 208 -15 -35 208 -13 minecraft:podzol
execute if score #zs room matches 7 run fill -36 201 -14 -36 207 -14 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -36 208 -14 -36 208 -14 minecraft:podzol
execute if score #zs room matches 7 run fill -34 201 -14 -34 207 -14 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -34 208 -14 -34 208 -14 minecraft:podzol
execute if score #zs room matches 7 positioned -34 201 -6 run function rlk:room/prop/i_house_c_r1
execute if score #zs room matches 7 positioned -56 203 -26 run function rlk:room/prop/i_lantern
execute if score #zs room matches 7 positioned -36 204 -20 run function rlk:room/prop/i_lantern
execute if score #zs room matches 7 positioned -26 201 -15 run function rlk:room/prop/i_pillar
execute if score #zs room matches 7 positioned -2 201 -24 run function rlk:room/prop/i_lantern
execute if score #zs room matches 7 positioned -50 201 -27 run function rlk:room/prop/i_pillar
execute if score #zs room matches 7 positioned -46 201 -25 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 7 positioned -21 201 -23 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 7 positioned -46 201 -28 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 7 positioned -16 201 -35 run function rlk:room/prop/i_rock
execute if score #zs room matches 7 positioned -45 202 -29 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -41 201 -36 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -14 201 -35 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -9 203 -28 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -44 201 -25 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -41 202 -35 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -33 201 -37 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -29 201 -20 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned -7 202 -30 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -5 201 -22 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -50 201 -36 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -8 201 -39 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -25 201 -30 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -22 202 -36 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned -43 203 -30 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned -13 203 -31 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned -24 201 -5 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -29 201 -38 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -41 201 -39 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -34 201 -30 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -27 201 -22 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -26 201 -16 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -25 201 -4 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -39 201 -3 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -59 201 -35 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -42 201 -27 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -21 201 -31 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -57 203 -30 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -29 201 -31 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned -29 201 -34 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned -20 201 -25 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned -24 201 -5 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -58 201 -37 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned -34 201 -38 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 run setblock -46 209 -32 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -45 209 -33 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -36 209 -14 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -35 209 -14 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -35 209 -13 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -34 209 -14 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -25 209 -37 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -25 209 -36 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -24 209 -37 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -17 208 -25 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -16 208 -26 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -16 208 -25 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -12 209 -29 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -11 209 -29 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -11 209 -28 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -57 204 -22 minecraft:dark_oak_fence[] keep
execute if score #zs room matches 7 run setblock -54 204 -25 minecraft:dark_oak_fence[east=true] keep
execute if score #zs room matches 7 run setblock -53 204 -25 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock -52 204 -25 minecraft:dark_oak_fence[west=true] keep
execute if score #zs room matches 7 run setblock -29 205 -9 minecraft:dark_oak_fence[south=true] keep
execute if score #zs room matches 7 run setblock -29 205 -8 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 7 run setblock -29 205 -7 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 7 run setblock -29 205 -6 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 7 run setblock -29 205 -5 minecraft:dark_oak_fence[east=true,north=true] keep
execute if score #zs room matches 7 run setblock -28 205 -5 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock -27 205 -5 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock -26 205 -10 minecraft:dark_oak_fence[east=true] keep
execute if score #zs room matches 7 run setblock -26 205 -5 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock -25 205 -10 minecraft:dark_oak_fence[west=true,south=true] keep
execute if score #zs room matches 7 run setblock -25 205 -9 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 7 run setblock -25 205 -8 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 7 run setblock -25 205 -7 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 7 run setblock -25 205 -6 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 7 run setblock -25 205 -5 minecraft:dark_oak_fence[west=true,north=true] keep
execute if score #zs room matches 8 positioned -27 201 -23 run function rlk:room/prop/i_sakura_big
return 8
