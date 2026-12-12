# 구역 건설 (normal10_6, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -40 -41 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -40 -60 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -40 -41 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -21 -41 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -39 -41 208 -22 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -39 -41 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -60 -21 200 -41 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 -60 -40 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill -21 201 -60 -21 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -60 -22 209 -60 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -59 -22 208 -41 minecraft:air
execute if score #zs room matches 3 run fill -39 209 -59 -22 209 -41 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 -40 -22 208 -21 minecraft:air
execute if score #zs room matches 3 run fill -40 209 -40 -22 209 -21 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 4 run fill -40 201 -20 -40 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill -39 201 -1 -22 209 -1 minecraft:stone
execute if score #zs room matches 5 run fill -39 201 -20 -22 208 -2 minecraft:air
execute if score #zs room matches 5 run fill -39 209 -20 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -29 200 -51 -25 200 -48 minecraft:gravel
execute if score #zs room matches 5 run fill -45 200 -24 -42 200 -23 minecraft:moss_block
execute if score #zs room matches 5 run fill -35 200 -25 -33 200 -24 minecraft:gravel
execute if score #zs room matches 5 run fill -43 200 -25 -42 200 -22 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -60 209 -29 -60 210 -29 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 203 -35 -60 206 -30 minecraft:cobblestone
execute if score #zs room matches 5 run fill -60 201 -33 -60 210 -33 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -46 210 -40 -43 210 -40 minecraft:tuff
execute if score #zs room matches 5 run fill -52 210 -40 -52 210 -40 minecraft:moss_block
execute if score #zs room matches 5 run fill -60 210 -40 -59 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -46 201 -40 -46 210 -40 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -48 209 -21 -48 210 -21 minecraft:calcite
execute if score #zs room matches 5 run fill -55 209 -21 -55 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 206 -21 -55 207 -21 minecraft:calcite
execute if score #zs room matches 5 run fill -49 201 -21 -49 210 -21 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -40 209 -50 -40 210 -50 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 206 -59 -40 209 -56 minecraft:tuff
execute if score #zs room matches 5 run fill -40 209 -55 -40 209 -51 minecraft:calcite
execute if score #zs room matches 5 run fill -40 210 -42 -40 210 -42 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 201 -54 -40 210 -54 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -40 203 -51 -40 203 -49 minecraft:andesite
execute if score #zs room matches 5 run fill -21 202 -45 -21 204 -42 minecraft:tuff
execute if score #zs room matches 5 run fill -21 201 -43 -21 210 -43 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -21 205 -58 -21 206 -54 minecraft:andesite
execute if score #zs room matches 5 run fill -37 204 -60 -35 204 -60 minecraft:calcite
execute if score #zs room matches 5 run fill -26 210 -60 -23 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -22 204 -60 -22 207 -60 minecraft:tuff
execute if score #zs room matches 5 run fill -33 209 -60 -29 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -23 210 -60 -22 210 -60 minecraft:calcite
execute if score #zs room matches 5 run fill -21 206 -22 -21 206 -21 minecraft:cobblestone
execute if score #zs room matches 5 run fill -21 203 -27 -21 205 -25 minecraft:moss_block
execute if score #zs room matches 5 run fill -21 201 -25 -21 204 -21 minecraft:cobblestone
execute if score #zs room matches 5 run fill -40 206 -6 -40 206 -6 minecraft:cobblestone
execute if score #zs room matches 5 run fill -40 209 -14 -40 209 -14 minecraft:calcite
execute if score #zs room matches 5 run fill -40 209 -7 -40 210 -2 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 206 -8 -21 206 -7 minecraft:tuff
execute if score #zs room matches 5 run fill -21 210 -16 -21 210 -14 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 201 -14 -21 203 -13 minecraft:cobblestone
execute if score #zs room matches 5 run fill -35 201 -1 -35 210 -1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -35 210 -1 -30 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -27 208 -1 -22 210 -1 minecraft:andesite
execute if score #zs room matches 5 run fill -38 201 -1 -38 210 -1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -33 209 -1 -29 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -40 -41 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -21 -41 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -39 -41 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -40 210 -60 -40 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -21 210 -60 -21 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -60 -22 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -59 -22 210 -41 minecraft:air
execute if score #zs room matches 5 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -40 -22 210 -21 minecraft:air
execute if score #zs room matches 5 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -20 -22 210 -2 minecraft:air
execute if score #zs room matches 5 run fill -27 201 -59 -26 201 -58 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -58 -28 201 -56 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -57 -27 201 -56 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -56 -22 201 -56 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -47 -22 201 -47 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -46 -31 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -46 -27 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -45 -34 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -45 -29 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -44 -35 201 -44 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 -44 -28 201 -44 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -44 -26 201 -44 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -43 -36 201 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -43 -27 201 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 -43 -22 201 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -42 -37 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -42 -27 201 -38 minecraft:podzol
execute if score #zs room matches 6 run fill -39 201 -41 -38 201 -38 minecraft:podzol
execute if score #zs room matches 6 run fill -26 201 -41 -26 201 -39 minecraft:podzol
execute if score #zs room matches 6 run fill -40 201 -40 -40 201 -36 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 -39 -52 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -44 201 -39 -41 201 -38 minecraft:podzol
execute if score #zs room matches 6 run fill -51 201 -38 -51 201 -32 minecraft:podzol
execute if score #zs room matches 6 run fill -50 201 -37 -50 201 -33 minecraft:podzol
execute if score #zs room matches 6 run fill -42 201 -37 -41 201 -36 minecraft:podzol
execute if score #zs room matches 6 run fill -39 201 -37 -39 201 -37 minecraft:podzol
execute if score #zs room matches 6 run fill -36 201 -37 -36 201 -34 minecraft:podzol
execute if score #zs room matches 6 run fill -28 201 -37 -28 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -34 201 -35 -29 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -52 201 -34 -52 201 -31 minecraft:podzol
execute if score #zs room matches 6 run fill -35 201 -34 -35 201 -31 minecraft:podzol
execute if score #zs room matches 6 run fill -46 201 -31 -44 201 -31 minecraft:podzol
execute if score #zs room matches 6 run fill -40 201 -21 -38 201 -21 minecraft:podzol
execute if score #zs room matches 6 run fill -39 201 -20 -39 201 -13 minecraft:podzol
execute if score #zs room matches 6 run fill -30 201 -15 -30 201 -12 minecraft:podzol
execute if score #zs room matches 6 run fill -36 201 -12 -31 201 -12 minecraft:podzol
execute if score #zs room matches 6 run fill -36 201 -11 -36 201 -10 minecraft:podzol
execute if score #zs room matches 6 run fill -29 201 -11 -28 201 -11 minecraft:podzol
execute if score #zs room matches 6 run fill -28 201 -10 -28 201 -9 minecraft:podzol
execute if score #zs room matches 6 run fill -30 201 -9 -29 201 -9 minecraft:podzol
execute if score #zs room matches 6 run fill -31 201 -8 -31 201 -7 minecraft:podzol
execute if score #zs room matches 6 run fill -32 201 -7 -32 201 -7 minecraft:podzol
execute if score #zs room matches 6 run fill -25 201 -59 -22 201 -57 minecraft:dirt
execute if score #zs room matches 6 run fill -25 202 -59 -22 202 -57 minecraft:podzol
execute if score #zs room matches 6 run fill -26 201 -57 -26 201 -57 minecraft:dirt
execute if score #zs room matches 6 run fill -26 202 -57 -26 202 -57 minecraft:podzol
execute if score #zs room matches 6 run fill -26 201 -46 -22 201 -46 minecraft:dirt
execute if score #zs room matches 6 run fill -26 202 -46 -22 202 -46 minecraft:podzol
execute if score #zs room matches 6 run fill -26 201 -45 -25 201 -45 minecraft:dirt
execute if score #zs room matches 6 run fill -26 202 -45 -25 202 -45 minecraft:podzol
execute if score #zs room matches 6 run fill -34 201 -44 -30 201 -44 minecraft:dirt
execute if score #zs room matches 6 run fill -34 202 -44 -30 202 -44 minecraft:podzol
execute if score #zs room matches 6 run fill -25 201 -44 -22 201 -44 minecraft:dirt
execute if score #zs room matches 6 run fill -25 202 -44 -22 202 -44 minecraft:podzol
execute if score #zs room matches 6 run fill -35 201 -43 -34 201 -43 minecraft:dirt
execute if score #zs room matches 6 run fill -35 202 -43 -34 202 -43 minecraft:podzol
execute if score #zs room matches 6 run fill -30 201 -43 -29 201 -43 minecraft:dirt
execute if score #zs room matches 6 run fill -30 202 -43 -29 202 -43 minecraft:podzol
execute if score #zs room matches 6 run fill -36 201 -42 -35 201 -42 minecraft:dirt
execute if score #zs room matches 6 run fill -36 202 -42 -35 202 -42 minecraft:podzol
execute if score #zs room matches 6 run fill -29 201 -42 -28 201 -42 minecraft:dirt
execute if score #zs room matches 6 run fill -29 202 -42 -28 202 -42 minecraft:podzol
execute if score #zs room matches 6 run fill -36 201 -41 -36 201 -38 minecraft:dirt
execute if score #zs room matches 6 run fill -36 202 -41 -36 202 -38 minecraft:podzol
execute if score #zs room matches 6 run fill -28 201 -41 -28 201 -38 minecraft:dirt
execute if score #zs room matches 6 run fill -28 202 -41 -28 202 -38 minecraft:podzol
execute if score #zs room matches 6 run fill -35 201 -38 -35 201 -35 minecraft:dirt
execute if score #zs room matches 6 run fill -35 202 -38 -35 202 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -29 201 -38 -29 201 -36 minecraft:dirt
execute if score #zs room matches 6 run fill -29 202 -38 -29 202 -36 minecraft:podzol
execute if score #zs room matches 6 run fill -34 201 -37 -34 201 -36 minecraft:dirt
execute if score #zs room matches 6 run fill -34 202 -37 -34 202 -36 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 -36 -30 201 -36 minecraft:dirt
execute if score #zs room matches 6 run fill -33 202 -36 -30 202 -36 minecraft:podzol
execute if score #zs room matches 6 run fill -45 201 -32 -45 201 -32 minecraft:dirt
execute if score #zs room matches 6 run fill -45 202 -32 -45 202 -32 minecraft:podzol
execute if score #zs room matches 6 run fill -35 201 -11 -30 201 -11 minecraft:dirt
execute if score #zs room matches 6 run fill -35 202 -11 -30 202 -11 minecraft:podzol
execute if score #zs room matches 6 run fill -30 201 -10 -29 201 -10 minecraft:dirt
execute if score #zs room matches 6 run fill -30 202 -10 -29 202 -10 minecraft:podzol
execute if score #zs room matches 6 run fill -31 201 -9 -31 201 -9 minecraft:dirt
execute if score #zs room matches 6 run fill -31 202 -9 -31 202 -9 minecraft:podzol
execute if score #zs room matches 6 run fill -32 201 -8 -32 201 -8 minecraft:dirt
execute if score #zs room matches 6 run fill -32 202 -8 -32 202 -8 minecraft:podzol
execute if score #zs room matches 6 run fill -44 201 -32 -44 201 -32 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -44 202 -32 -44 202 -32 minecraft:podzol
execute if score #zs room matches 6 run fill -46 201 -32 -46 201 -32 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -46 202 -32 -46 202 -32 minecraft:podzol
execute if score #zs room matches 6 run fill -24 201 -45 -22 202 -45 minecraft:dirt
execute if score #zs room matches 6 run fill -24 203 -45 -22 203 -45 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 -43 -31 202 -37 minecraft:dirt
execute if score #zs room matches 6 run fill -33 203 -43 -31 203 -37 minecraft:podzol
execute if score #zs room matches 6 run fill -34 201 -42 -34 202 -38 minecraft:dirt
execute if score #zs room matches 6 run fill -34 203 -42 -34 203 -38 minecraft:podzol
execute if score #zs room matches 6 run fill -30 201 -42 -30 202 -37 minecraft:dirt
execute if score #zs room matches 6 run fill -30 203 -42 -30 203 -37 minecraft:podzol
execute if score #zs room matches 6 run fill -35 201 -41 -35 202 -39 minecraft:dirt
execute if score #zs room matches 6 run fill -35 203 -41 -35 203 -39 minecraft:podzol
execute if score #zs room matches 6 run fill -29 201 -41 -29 202 -39 minecraft:dirt
execute if score #zs room matches 6 run fill -29 203 -41 -29 203 -39 minecraft:podzol
execute if score #zs room matches 6 run fill -34 201 -10 -31 202 -10 minecraft:dirt
execute if score #zs room matches 6 run fill -34 203 -10 -31 203 -10 minecraft:podzol
execute if score #zs room matches 6 run fill -32 201 -9 -32 202 -9 minecraft:dirt
execute if score #zs room matches 6 run fill -32 203 -9 -32 203 -9 minecraft:podzol
execute if score #zs room matches 6 run fill -49 201 -37 -49 202 -37 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -49 203 -37 -49 203 -37 minecraft:podzol
execute if score #zs room matches 6 run fill -45 201 -37 -43 202 -37 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -45 203 -37 -43 203 -37 minecraft:podzol
execute if score #zs room matches 6 run fill -48 201 -37 -46 202 -33 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -48 203 -37 -46 203 -33 minecraft:podzol
execute if score #zs room matches 6 run fill -49 201 -36 -49 202 -33 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -49 203 -36 -49 203 -33 minecraft:podzol
execute if score #zs room matches 6 run fill -45 201 -36 -43 202 -33 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -45 203 -36 -43 203 -33 minecraft:podzol
execute if score #zs room matches 6 run fill -35 201 -10 -35 202 -10 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -35 203 -10 -35 203 -10 minecraft:podzol
execute if score #zs room matches 6 run fill -39 201 -6 -37 203 -5 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -39 204 -6 -37 204 -5 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 -6 -33 203 -5 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -33 204 -6 -33 204 -5 minecraft:podzol
execute if score #zs room matches 6 run fill -39 201 -9 -33 203 -7 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -39 204 -9 -33 204 -7 minecraft:podzol
execute if score #zs room matches 6 run fill -36 201 -6 -34 203 -4 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -36 204 -6 -34 204 -4 minecraft:podzol
execute if score #zs room matches 6 run fill -39 201 -4 -37 203 -4 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -39 204 -4 -37 204 -4 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 -4 -33 203 -4 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -33 204 -4 -33 204 -4 minecraft:podzol
execute if score #zs room matches 6 run fill -31 201 -52 -31 206 -51 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -31 207 -52 -31 207 -51 minecraft:podzol
execute if score #zs room matches 6 run fill -32 201 -51 -32 206 -51 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -32 207 -51 -32 207 -51 minecraft:podzol
execute if score #zs room matches 6 run fill -39 201 -44 -38 206 -43 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -39 207 -44 -38 207 -43 minecraft:podzol
execute if score #zs room matches 6 run fill -37 201 -33 -37 206 -33 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -37 207 -33 -37 207 -33 minecraft:podzol
execute if score #zs room matches 6 run fill -50 201 -26 -49 206 -25 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -50 207 -26 -49 207 -25 minecraft:podzol
execute if score #zs room matches 6 run fill -55 201 -24 -55 206 -23 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -55 207 -24 -55 207 -23 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 -55 -32 206 -54 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -33 207 -55 -32 207 -54 minecraft:podzol
execute if score #zs room matches 6 run fill -30 201 -51 -30 206 -51 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -30 207 -51 -30 207 -51 minecraft:podzol
execute if score #zs room matches 6 run fill -31 201 -50 -31 206 -50 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -31 207 -50 -31 207 -50 minecraft:podzol
execute if score #zs room matches 6 run fill -39 201 -46 -38 206 -45 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -39 207 -46 -38 207 -45 minecraft:podzol
execute if score #zs room matches 6 run fill -36 201 -33 -36 206 -32 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -36 207 -33 -36 207 -32 minecraft:podzol
execute if score #zs room matches 6 run fill -38 201 -32 -37 206 -31 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -38 207 -32 -37 207 -31 minecraft:podzol
execute if score #zs room matches 7 run fill -49 201 -27 -48 206 -27 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -49 207 -27 -48 207 -27 minecraft:podzol
execute if score #zs room matches 7 run fill -48 201 -26 -48 206 -26 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -48 207 -26 -48 207 -26 minecraft:podzol
execute if score #zs room matches 7 run fill -54 201 -24 -53 206 -22 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -54 207 -24 -53 207 -22 minecraft:podzol
execute if score #zs room matches 7 run fill -55 201 -22 -55 206 -22 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -55 207 -22 -55 207 -22 minecraft:podzol
execute if score #zs room matches 7 run fill -28 186 -21 -21 199 -13 minecraft:stone
execute if score #zs room matches 7 run fill -37 186 -19 -32 199 -14 minecraft:stone
execute if score #zs room matches 8 run fill -27 186 -20 -22 186 -14 minecraft:dirt
execute if score #zs room matches 8 run fill -27 187 -20 -22 188 -14 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill -27 189 -20 -22 201 -14 minecraft:air
execute if score #zs room matches 8 run fill -36 186 -18 -33 186 -15 minecraft:dirt
execute if score #zs room matches 8 run fill -36 187 -18 -33 188 -15 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill -36 189 -18 -33 201 -15 minecraft:air
execute if score #zs room matches 9 positioned -25 201 -49 run function rlk:room/prop/i_shop_r3
execute if score #zs room matches 9 positioned -26 201 -6 run function rlk:room/prop/i_house_a
execute if score #zs room matches 9 positioned -57 201 -29 run function rlk:room/prop/i_wall_z
execute if score #zs room matches 9 positioned -37 201 -50 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 9 positioned -40 201 -29 run function rlk:room/prop/i_rock
execute if score #zs room matches 9 positioned -44 201 -25 run function rlk:room/prop/i_wall_x
execute if score #zs room matches 9 positioned -22 201 -13 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 9 positioned -36 205 -9 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned -25 201 -21 run function rlk:room/prop/i_pillar
execute if score #zs room matches 9 positioned -33 201 -22 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned -26 201 -9 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned -35 201 -47 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 9 positioned -30 201 -23 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 9 positioned -49 204 -35 run function rlk:room/prop/i_pillar
execute if score #zs room matches 9 positioned -38 201 -24 run function rlk:room/prop/i_pillar
execute if score #zs room matches 9 positioned -25 203 -44 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned -52 202 -33 run function rlk:room/prop/i_pillar
execute if score #zs room matches 9 positioned -22 201 -41 run function rlk:room/prop/i_wall_z
execute if score #zs room matches 9 positioned -36 201 -52 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 9 positioned -59 201 -24 run function rlk:room/prop/i_pillar
execute if score #zs room matches 9 positioned -35 203 -37 run function rlk:room/prop/i_rock
execute if score #zs room matches 9 positioned -26 201 -38 run function rlk:room/prop/i_pillar
execute if score #zs room matches 9 positioned -37 201 -54 run function rlk:room/prop/i_sakura
execute if score #zs room matches 9 positioned -59 201 -23 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -29 203 -36 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -37 201 -11 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -34 204 -42 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned -46 203 -32 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned -26 201 -26 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -35 203 -11 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned -56 201 -31 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned -32 204 -9 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -38 205 -6 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -29 201 -3 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -27 201 -5 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -30 204 -41 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -39 201 -26 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned -27 202 -57 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -27 201 -36 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -33 201 -29 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -46 202 -31 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -32 203 -44 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -24 201 -9 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -34 204 -10 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -28 201 -15 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -26 201 -55 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned -42 201 -24 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -22 201 -17 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -23 201 -36 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned -23 201 -28 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -33 204 -38 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -48 204 -33 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned -38 201 -37 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -22 201 -31 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -34 201 -50 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -24 201 -11 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -42 201 -25 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -56 202 -36 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 run setblock -55 208 -23 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -55 208 -22 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -54 208 -23 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -53 208 -23 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -53 208 -22 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -50 208 -26 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -50 208 -25 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -49 208 -27 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -49 208 -26 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -48 208 -26 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -39 208 -46 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -39 208 -45 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -38 208 -46 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -38 208 -45 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -38 208 -44 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -38 208 -32 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -38 208 -31 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -37 208 -33 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -37 208 -32 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -37 208 -31 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -36 208 -33 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -36 208 -32 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -33 208 -55 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -33 208 -54 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -32 208 -54 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -31 208 -52 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -31 208 -50 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -30 208 -51 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -49 204 -37 minecraft:dark_oak_fence[east=true,south=true] keep
execute if score #zs room matches 9 run setblock -49 204 -36 minecraft:dark_oak_fence[north=true] keep
execute if score #zs room matches 9 run setblock -49 204 -34 minecraft:dark_oak_fence[south=true] keep
execute if score #zs room matches 9 run setblock -49 204 -33 minecraft:dark_oak_fence[east=true,north=true] keep
execute if score #zs room matches 9 run setblock -48 204 -37 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 9 run setblock -48 204 -33 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 9 run setblock -47 204 -37 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 9 run setblock -47 204 -33 minecraft:dark_oak_fence[west=true] keep
execute if score #zs room matches 9 run setblock -46 204 -37 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 9 run setblock -45 204 -37 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 9 run setblock -44 204 -37 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 9 run setblock -43 204 -37 minecraft:dark_oak_fence[west=true,south=true] keep
execute if score #zs room matches 9 run setblock -43 204 -36 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 9 run setblock -43 204 -35 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 9 run setblock -43 204 -34 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 9 run setblock -43 204 -33 minecraft:dark_oak_fence[north=true] keep
execute if score #zs room matches 9 run setblock -39 205 -9 minecraft:dark_oak_fence[east=true] keep
execute if score #zs room matches 9 run setblock -39 205 -4 minecraft:dark_oak_fence[east=true] keep
execute if score #zs room matches 9 run setblock -38 205 -9 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 9 run setblock -38 205 -4 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 9 run setblock -37 205 -9 minecraft:dark_oak_fence[west=true] keep
execute if score #zs room matches 9 run setblock -37 205 -4 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 9 run setblock -36 205 -4 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 9 run setblock -35 205 -4 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 9 run setblock -34 205 -4 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 9 run setblock -33 205 -8 minecraft:dark_oak_fence[south=true] keep
execute if score #zs room matches 9 run setblock -33 205 -7 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 9 run setblock -33 205 -6 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 9 run setblock -33 205 -5 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 9 run setblock -33 205 -4 minecraft:dark_oak_fence[west=true,north=true] keep
return 10
