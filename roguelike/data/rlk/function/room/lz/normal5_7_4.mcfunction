# 구역 건설 (normal5_7, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 0 39 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 1 39 208 19 minecraft:air
execute if score #zs room matches 1 run fill 21 209 1 39 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 20 20 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 39 39 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 20 39 208 38 minecraft:air
execute if score #zs room matches 2 run fill 21 209 20 39 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 0 59 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 0 59 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 0 58 209 0 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 1 58 208 19 minecraft:air
execute if score #zs room matches 3 run fill 40 209 1 58 209 19 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 20 59 200 39 minecraft:podzol
execute if score #zs room matches 4 run fill 59 201 20 59 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 39 58 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 20 58 208 38 minecraft:air
execute if score #zs room matches 4 run fill 40 209 20 58 209 38 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 25 200 16 26 200 17 minecraft:moss_block
execute if score #zs room matches 5 run fill 52 200 5 53 200 7 minecraft:packed_mud
execute if score #zs room matches 5 run fill 25 200 26 29 200 27 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 53 200 19 54 200 20 minecraft:moss_block
execute if score #zs room matches 5 run fill 23 200 12 24 200 15 minecraft:packed_mud
execute if score #zs room matches 5 run fill 45 200 20 47 200 23 minecraft:moss_block
execute if score #zs room matches 5 run fill 52 200 19 55 200 20 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 20 209 0 20 210 4 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 201 1 20 210 1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 20 204 7 20 206 8 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 209 17 20 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 202 9 20 205 11 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 208 8 20 209 9 minecraft:calcite
execute if score #zs room matches 5 run fill 28 203 0 30 203 0 minecraft:andesite
execute if score #zs room matches 5 run fill 35 204 0 38 205 0 minecraft:andesite
execute if score #zs room matches 5 run fill 32 202 0 37 202 0 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 207 34 20 208 35 minecraft:andesite
execute if score #zs room matches 5 run fill 20 201 26 20 204 30 minecraft:calcite
execute if score #zs room matches 5 run fill 20 209 29 20 210 34 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 27 201 39 27 210 39 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 32 208 39 37 210 39 minecraft:andesite
execute if score #zs room matches 5 run fill 33 209 39 37 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 33 209 39 36 210 39 minecraft:moss_block
execute if score #zs room matches 5 run fill 59 205 7 59 207 7 minecraft:tuff
execute if score #zs room matches 5 run fill 59 202 1 59 205 6 minecraft:moss_block
execute if score #zs room matches 5 run fill 59 201 1 59 210 1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 59 207 18 59 209 19 minecraft:moss_block
execute if score #zs room matches 5 run fill 50 201 0 50 210 0 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 50 204 0 50 206 0 minecraft:calcite
execute if score #zs room matches 5 run fill 50 203 0 50 204 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill 50 204 0 51 207 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill 59 210 23 59 210 24 minecraft:moss_block
execute if score #zs room matches 5 run fill 59 209 21 59 210 22 minecraft:andesite
execute if score #zs room matches 5 run fill 59 206 28 59 206 32 minecraft:tuff
execute if score #zs room matches 5 run fill 59 209 34 59 210 36 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 201 24 59 201 29 minecraft:andesite
execute if score #zs room matches 5 run fill 59 210 32 59 210 36 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 44 201 39 48 204 39 minecraft:cobblestone
execute if score #zs room matches 5 run fill 47 204 39 47 204 39 minecraft:cobblestone
execute if score #zs room matches 5 run fill 44 201 39 45 203 39 minecraft:tuff
execute if score #zs room matches 5 run fill 49 203 39 52 203 39 minecraft:cobblestone
execute if score #zs room matches 5 run fill 40 204 39 41 204 39 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 0 39 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 1 39 210 19 minecraft:air
execute if score #zs room matches 5 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 39 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 20 39 210 38 minecraft:air
execute if score #zs room matches 5 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 0 58 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 1 58 210 19 minecraft:air
execute if score #zs room matches 5 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 39 58 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 20 58 210 38 minecraft:air
execute if score #zs room matches 5 run fill 27 201 1 35 201 1 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 1 41 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 1 48 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 2 29 201 2 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 2 36 201 2 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 3 28 201 4 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 3 37 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 5 27 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 5 35 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 5 42 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 6 28 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 6 32 201 10 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 6 41 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill 43 201 6 43 201 6 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 7 47 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 8 29 201 9 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 8 40 201 14 minecraft:podzol
execute if score #zs room matches 5 run fill 49 201 8 49 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 9 31 201 10 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 9 47 201 9 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 10 47 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill 49 201 10 49 201 12 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 13 46 201 14 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 14 41 201 15 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 14 45 201 15 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 15 44 201 15 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 16 32 201 16 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 17 27 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 17 32 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 18 26 201 22 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 23 27 201 23 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 24 31 201 24 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 24 35 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 25 31 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 25 46 201 25 minecraft:podzol
execute if score #zs room matches 6 run fill 50 201 25 50 201 27 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 26 41 201 26 minecraft:podzol
execute if score #zs room matches 6 run fill 45 201 26 47 201 26 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 27 40 201 27 minecraft:podzol
execute if score #zs room matches 6 run fill 46 201 27 47 201 27 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 28 39 201 30 minecraft:podzol
execute if score #zs room matches 6 run fill 47 201 28 48 201 30 minecraft:podzol
execute if score #zs room matches 6 run fill 53 201 28 55 201 28 minecraft:podzol
execute if score #zs room matches 6 run fill 53 201 29 54 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 30 53 201 32 minecraft:podzol
execute if score #zs room matches 6 run fill 37 201 31 40 201 31 minecraft:podzol
execute if score #zs room matches 6 run fill 46 201 31 47 201 32 minecraft:podzol
execute if score #zs room matches 6 run fill 39 201 32 41 201 32 minecraft:podzol
execute if score #zs room matches 6 run fill 45 201 32 45 201 33 minecraft:podzol
execute if score #zs room matches 6 run fill 40 201 33 44 201 33 minecraft:podzol
execute if score #zs room matches 6 run fill 46 201 33 46 201 33 minecraft:podzol
execute if score #zs room matches 6 run fill 53 201 33 54 201 34 minecraft:podzol
execute if score #zs room matches 6 run fill 42 201 34 44 201 34 minecraft:podzol
execute if score #zs room matches 6 run fill 55 201 34 55 201 36 minecraft:podzol
execute if score #zs room matches 6 run fill 54 201 35 54 201 35 minecraft:podzol
execute if score #zs room matches 6 run fill 42 201 1 47 201 2 minecraft:dirt
execute if score #zs room matches 6 run fill 42 202 1 47 202 2 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 2 34 201 4 minecraft:dirt
execute if score #zs room matches 6 run fill 30 202 2 34 202 4 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 3 29 201 3 minecraft:dirt
execute if score #zs room matches 6 run fill 29 202 3 29 202 3 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 3 35 201 4 minecraft:dirt
execute if score #zs room matches 6 run fill 35 202 3 35 202 4 minecraft:podzol
execute if score #zs room matches 6 run fill 42 201 3 44 201 4 minecraft:dirt
execute if score #zs room matches 6 run fill 42 202 3 44 202 4 minecraft:podzol
execute if score #zs room matches 6 run fill 47 201 3 47 201 6 minecraft:dirt
execute if score #zs room matches 6 run fill 47 202 3 47 202 6 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 5 32 201 5 minecraft:dirt
execute if score #zs room matches 6 run fill 31 202 5 32 202 5 minecraft:podzol
execute if score #zs room matches 6 run fill 43 201 5 46 201 5 minecraft:dirt
execute if score #zs room matches 6 run fill 43 202 5 46 202 5 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 6 31 201 8 minecraft:dirt
execute if score #zs room matches 6 run fill 30 202 6 31 202 8 minecraft:podzol
execute if score #zs room matches 6 run fill 44 201 6 46 201 6 minecraft:dirt
execute if score #zs room matches 6 run fill 44 202 6 46 202 6 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 7 29 201 7 minecraft:dirt
execute if score #zs room matches 6 run fill 29 202 7 29 202 7 minecraft:podzol
execute if score #zs room matches 6 run fill 42 201 8 42 201 14 minecraft:dirt
execute if score #zs room matches 6 run fill 42 202 8 42 202 14 minecraft:podzol
execute if score #zs room matches 6 run fill 41 201 9 41 201 13 minecraft:dirt
execute if score #zs room matches 6 run fill 41 202 9 41 202 13 minecraft:podzol
execute if score #zs room matches 6 run fill 43 201 9 45 201 13 minecraft:dirt
execute if score #zs room matches 6 run fill 43 202 9 45 202 13 minecraft:podzol
execute if score #zs room matches 6 run fill 46 201 10 46 201 12 minecraft:dirt
execute if score #zs room matches 6 run fill 46 202 10 46 202 12 minecraft:podzol
execute if score #zs room matches 6 run fill 50 201 11 50 201 11 minecraft:dirt
execute if score #zs room matches 6 run fill 50 202 11 50 202 11 minecraft:podzol
execute if score #zs room matches 6 run fill 43 201 14 44 201 14 minecraft:dirt
execute if score #zs room matches 6 run fill 43 202 14 44 202 14 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 17 31 201 17 minecraft:dirt
execute if score #zs room matches 6 run fill 28 202 17 31 202 17 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 18 28 201 18 minecraft:dirt
execute if score #zs room matches 6 run fill 27 202 18 28 202 18 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 18 31 201 23 minecraft:dirt
execute if score #zs room matches 6 run fill 31 202 18 31 202 23 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 19 27 201 22 minecraft:dirt
execute if score #zs room matches 6 run fill 27 202 19 27 202 22 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 22 28 201 23 minecraft:dirt
execute if score #zs room matches 6 run fill 28 202 22 28 202 23 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 23 30 201 23 minecraft:dirt
execute if score #zs room matches 6 run fill 29 202 23 30 202 23 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 26 32 201 26 minecraft:dirt
execute if score #zs room matches 6 run fill 31 202 26 32 202 26 minecraft:podzol
execute if score #zs room matches 6 run fill 42 201 26 44 201 32 minecraft:dirt
execute if score #zs room matches 6 run fill 42 202 26 44 202 32 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 26 51 201 26 minecraft:dirt
execute if score #zs room matches 6 run fill 51 202 26 51 202 26 minecraft:podzol
execute if score #zs room matches 6 run fill 41 201 27 41 201 31 minecraft:dirt
execute if score #zs room matches 6 run fill 41 202 27 41 202 31 minecraft:podzol
execute if score #zs room matches 6 run fill 45 201 27 45 201 31 minecraft:dirt
execute if score #zs room matches 6 run fill 45 202 27 45 202 31 minecraft:podzol
execute if score #zs room matches 6 run fill 40 201 28 40 201 30 minecraft:dirt
execute if score #zs room matches 6 run fill 40 202 28 40 202 30 minecraft:podzol
execute if score #zs room matches 6 run fill 46 201 28 46 201 30 minecraft:dirt
execute if score #zs room matches 6 run fill 46 202 28 46 202 30 minecraft:podzol
execute if score #zs room matches 6 run fill 56 201 28 58 201 33 minecraft:dirt
execute if score #zs room matches 6 run fill 56 202 28 58 202 33 minecraft:podzol
execute if score #zs room matches 6 run fill 55 201 29 55 201 33 minecraft:dirt
execute if score #zs room matches 6 run fill 55 202 29 55 202 33 minecraft:podzol
execute if score #zs room matches 6 run fill 54 201 30 54 201 32 minecraft:dirt
execute if score #zs room matches 6 run fill 54 202 30 54 202 32 minecraft:podzol
execute if score #zs room matches 6 run fill 50 201 12 50 201 12 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 50 202 12 50 202 12 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 26 30 201 26 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 30 202 26 30 202 26 minecraft:podzol
execute if score #zs room matches 6 run fill 50 201 10 50 201 10 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 50 202 10 50 202 10 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 25 51 201 25 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 51 202 25 51 202 25 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 27 51 201 27 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 51 202 27 51 202 27 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 11 51 202 11 minecraft:dirt
execute if score #zs room matches 6 run fill 51 203 11 51 203 11 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 18 30 202 22 minecraft:dirt
execute if score #zs room matches 6 run fill 29 203 18 30 203 22 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 19 28 202 21 minecraft:dirt
execute if score #zs room matches 6 run fill 28 203 19 28 203 21 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 26 52 202 26 minecraft:dirt
execute if score #zs room matches 6 run fill 52 203 26 52 203 26 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 27 31 202 27 minecraft:dirt
execute if score #zs room matches 6 run fill 31 203 27 31 203 27 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 27 30 202 27 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 30 203 27 30 203 27 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 27 32 202 27 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 32 203 27 32 203 27 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 10 51 202 10 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 51 203 10 51 203 10 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 12 51 202 12 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 51 203 12 51 203 12 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 25 52 202 25 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 52 203 25 52 203 25 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 27 52 202 27 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 52 203 27 52 203 27 minecraft:podzol
execute if score #zs room matches 6 run fill 54 201 10 56 203 13 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 54 204 10 56 204 13 minecraft:podzol
execute if score #zs room matches 6 run fill 54 201 24 56 203 27 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 54 204 24 56 204 27 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 10 53 203 13 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 52 204 10 53 204 13 minecraft:podzol
execute if score #zs room matches 6 run fill 57 201 10 58 203 13 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 57 204 10 58 204 13 minecraft:podzol
execute if score #zs room matches 6 run fill 53 201 22 58 203 23 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 53 204 22 58 204 23 minecraft:podzol
execute if score #zs room matches 6 run fill 53 201 24 53 203 27 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 53 204 24 53 204 27 minecraft:podzol
execute if score #zs room matches 6 run fill 57 201 24 58 203 27 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 57 204 24 58 204 27 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 28 34 203 31 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 30 204 28 34 204 31 minecraft:podzol
execute if score #zs room matches 7 run fill 30 201 5 30 207 5 minecraft:mossy_stone_bricks
execute if score #zs room matches 7 run fill 30 208 5 30 208 5 minecraft:podzol
execute if score #zs room matches 7 run fill 29 201 6 29 207 6 minecraft:mossy_stone_bricks
execute if score #zs room matches 7 run fill 29 208 6 29 208 6 minecraft:podzol
execute if score #zs room matches 7 run fill 56 201 34 56 207 35 minecraft:mossy_stone_bricks
execute if score #zs room matches 7 run fill 56 208 34 56 208 35 minecraft:podzol
execute if score #zs room matches 7 run fill 45 201 3 46 207 4 minecraft:stone_bricks
execute if score #zs room matches 7 run fill 45 208 3 46 208 4 minecraft:podzol
execute if score #zs room matches 7 run fill 29 201 4 29 207 5 minecraft:stone_bricks
execute if score #zs room matches 7 run fill 29 208 4 29 208 5 minecraft:podzol
execute if score #zs room matches 7 run fill 28 201 5 28 207 5 minecraft:stone_bricks
execute if score #zs room matches 7 run fill 28 208 5 28 208 5 minecraft:podzol
execute if score #zs room matches 7 run fill 43 201 7 44 207 8 minecraft:stone_bricks
execute if score #zs room matches 7 run fill 43 208 7 44 208 8 minecraft:podzol
execute if score #zs room matches 7 run fill 57 201 34 58 207 38 minecraft:stone_bricks
execute if score #zs room matches 7 run fill 57 208 34 58 208 38 minecraft:podzol
execute if score #zs room matches 7 run fill 56 201 36 56 207 38 minecraft:stone_bricks
execute if score #zs room matches 7 run fill 56 208 36 56 208 38 minecraft:podzol
execute if score #zs room matches 7 positioned 25 201 27 run function rlk:room/prop/i_house_a_r1
execute if score #zs room matches 7 positioned 55 201 5 run function rlk:room/prop/i_house_b_r2
execute if score #zs room matches 7 positioned 49 201 30 run function rlk:room/prop/i_lantern
execute if score #zs room matches 7 positioned 44 203 27 run function rlk:room/prop/i_torii_z
execute if score #zs room matches 7 positioned 38 201 38 run function rlk:room/prop/i_pillar
execute if score #zs room matches 7 positioned 35 201 10 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 7 positioned 47 201 16 run function rlk:room/prop/i_torii_x
execute if score #zs room matches 7 positioned 52 201 19 run function rlk:room/prop/i_pillar
execute if score #zs room matches 7 positioned 29 202 1 run function rlk:room/prop/i_lantern
execute if score #zs room matches 7 positioned 35 201 9 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned 35 201 6 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 37 202 30 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 28 202 1 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 46 201 19 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 57 201 1 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned 31 203 20 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned 47 202 27 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 40 201 23 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned 39 201 17 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 23 201 9 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned 50 202 26 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 32 203 4 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 46 202 33 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 36 201 7 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned 52 202 30 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 52 205 11 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 22 201 7 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 26 201 27 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 22 201 24 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 40 202 14 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 43 202 33 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 54 201 8 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 46 202 14 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 50 203 10 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 26 201 3 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 47 201 38 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned 32 205 30 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 33 201 34 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 22 201 34 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned 22 201 18 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 48 202 7 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 33 201 21 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 53 201 36 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 31 205 30 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 56 203 29 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned 58 205 27 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 run setblock 29 209 4 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 29 209 5 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 29 209 6 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 30 209 5 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 43 209 7 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 44 209 8 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 45 209 3 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 45 209 4 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 46 209 3 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 56 209 34 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 56 209 37 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 56 209 38 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 57 209 34 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 57 209 36 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 57 209 37 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 57 209 38 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 58 209 34 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 58 209 38 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 30 205 29 minecraft:dark_oak_fence[south=true] keep
execute if score #zs room matches 7 run setblock 30 205 30 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 7 run setblock 30 205 31 minecraft:dark_oak_fence[east=true,north=true] keep
execute if score #zs room matches 7 run setblock 31 205 31 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 32 205 31 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 33 205 28 minecraft:dark_oak_fence[east=true] keep
execute if score #zs room matches 7 run setblock 33 205 31 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 34 205 28 minecraft:dark_oak_fence[west=true,south=true] keep
execute if score #zs room matches 7 run setblock 34 205 29 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 7 run setblock 34 205 30 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 7 run setblock 34 205 31 minecraft:dark_oak_fence[west=true,north=true] keep
execute if score #zs room matches 7 run setblock 52 205 13 minecraft:dark_oak_fence[east=true] keep
execute if score #zs room matches 7 run setblock 53 205 10 minecraft:dark_oak_fence[east=true] keep
execute if score #zs room matches 7 run setblock 53 205 13 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 53 205 22 minecraft:dark_oak_fence[east=true,south=true] keep
execute if score #zs room matches 7 run setblock 53 205 23 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 7 run setblock 53 205 24 minecraft:dark_oak_fence[north=true] keep
execute if score #zs room matches 7 run setblock 54 205 10 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 54 205 13 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 54 205 22 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 54 205 27 minecraft:dark_oak_fence[east=true] keep
execute if score #zs room matches 7 run setblock 55 205 10 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 55 205 13 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 55 205 22 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 55 205 27 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 56 205 10 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 56 205 13 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 56 205 22 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 56 205 27 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 57 205 10 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 57 205 13 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 57 205 22 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 57 205 27 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 58 205 10 minecraft:dark_oak_fence[west=true] keep
execute if score #zs room matches 7 run setblock 58 205 13 minecraft:dark_oak_fence[west=true] keep
execute if score #zs room matches 7 run setblock 58 205 22 minecraft:dark_oak_fence[west=true] keep
execute if score #zs room matches 7 run setblock 58 205 27 minecraft:dark_oak_fence[west=true] keep
execute if score #zs room matches 8 positioned 27 201 34 run function rlk:room/prop/i_sakura_big
execute if score #zs room matches 8 positioned 54 201 17 run function rlk:room/prop/i_sakura_big
execute if score #zs room matches 8 positioned 31 201 35 run function rlk:room/prop/i_sakura
return 8
