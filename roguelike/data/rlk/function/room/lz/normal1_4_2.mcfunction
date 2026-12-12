# 구역 건설 (normal1_4, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -40 20 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 -40 39 209 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 -39 39 208 -21 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -39 39 209 -21 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 -20 20 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 21 201 -1 39 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 21 201 -20 39 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -20 39 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 40 200 -40 59 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 -40 59 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 40 201 -40 58 209 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 40 201 -39 58 208 -21 minecraft:air
execute if score #zs room matches 3 run fill 40 209 -39 58 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -20 59 200 -1 minecraft:podzol
execute if score #zs room matches 4 run fill 59 201 -20 59 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 40 201 -1 58 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 40 201 -20 58 208 -2 minecraft:air
execute if score #zs room matches 4 run fill 40 209 -20 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 48 200 -23 50 200 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill 40 200 -12 42 200 -10 minecraft:moss_block
execute if score #zs room matches 4 run fill 43 200 -38 44 200 -36 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 33 200 -14 37 200 -12 minecraft:moss_block
execute if score #zs room matches 5 run fill 36 200 -20 38 200 -18 minecraft:moss_block
execute if score #zs room matches 5 run fill 48 200 -26 50 200 -23 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 34 200 -17 38 200 -16 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 55 200 -30 58 200 -27 minecraft:moss_block
execute if score #zs room matches 5 run fill 22 200 -24 25 200 -21 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 25 200 -23 26 200 -20 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 20 205 -28 20 208 -26 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 210 -31 20 210 -26 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 209 -39 20 210 -39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 201 -36 20 210 -36 minecraft:oak_log
execute if score #zs room matches 5 run fill 30 202 -40 30 202 -40 minecraft:stone
execute if score #zs room matches 5 run fill 29 209 -40 34 210 -40 minecraft:stone
execute if score #zs room matches 5 run fill 27 210 -40 27 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 34 202 -40 35 202 -40 minecraft:cobblestone
execute if score #zs room matches 5 run fill 32 210 -40 37 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 32 208 -40 33 210 -40 minecraft:stone
execute if score #zs room matches 5 run fill 20 201 -8 20 201 -6 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 20 201 -16 20 210 -16 minecraft:oak_log
execute if score #zs room matches 5 run fill 20 208 -16 20 210 -16 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 206 -12 20 208 -7 minecraft:stone
execute if score #zs room matches 5 run fill 22 201 -1 23 201 -1 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 37 204 -1 37 207 -1 minecraft:stone
execute if score #zs room matches 5 run fill 36 210 -1 38 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 23 201 -1 25 202 -1 minecraft:stone
execute if score #zs room matches 5 run fill 27 201 -1 27 210 -1 minecraft:oak_log
execute if score #zs room matches 5 run fill 59 210 -37 59 210 -35 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 201 -39 59 210 -39 minecraft:oak_log
execute if score #zs room matches 5 run fill 59 205 -27 59 208 -22 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 59 205 -25 59 205 -23 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 59 201 -30 59 210 -30 minecraft:oak_log
execute if score #zs room matches 5 run fill 59 206 -32 59 208 -32 minecraft:moss_block
execute if score #zs room matches 5 run fill 50 203 -40 53 205 -40 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 43 201 -40 48 201 -40 minecraft:moss_block
execute if score #zs room matches 5 run fill 41 209 -40 43 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 49 201 -40 49 210 -40 minecraft:oak_log
execute if score #zs room matches 5 run fill 52 204 -40 54 207 -40 minecraft:moss_block
execute if score #zs room matches 5 run fill 59 206 -5 59 209 -3 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 59 206 -15 59 207 -14 minecraft:stone
execute if score #zs room matches 5 run fill 59 209 -10 59 210 -6 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 205 -5 59 206 -5 minecraft:stone
execute if score #zs room matches 5 run fill 42 205 -1 44 206 -1 minecraft:cobblestone
execute if score #zs room matches 5 run fill 59 208 -1 59 209 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill 48 201 -1 53 201 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill 47 204 -1 49 204 -1 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 44 210 -1 45 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -40 39 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -39 39 210 -21 minecraft:air
execute if score #zs room matches 5 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -1 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -20 39 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 59 210 -40 59 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -40 58 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -39 58 210 -21 minecraft:air
execute if score #zs room matches 5 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -20 58 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 29 201 -39 29 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -39 31 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 49 201 -36 49 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 -32 28 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -31 28 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 -31 48 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -30 23 201 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -30 30 201 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 -30 42 201 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 -30 48 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -29 41 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -28 34 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 -28 47 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -27 33 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -27 46 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 -26 41 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 -26 45 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -25 40 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 -25 44 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -24 35 201 -20 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 -22 34 201 -20 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -21 33 201 -21 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 -15 26 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 -11 51 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill 49 201 -10 49 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -9 32 201 -8 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 -8 27 201 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -8 34 201 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 -8 51 201 -8 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -7 28 201 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -7 32 201 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -7 35 201 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 -7 58 201 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 -6 26 201 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 -6 34 201 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 57 201 -6 58 201 -3 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 -4 25 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -4 36 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 56 201 -3 56 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 57 201 -2 57 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -39 30 201 -31 minecraft:dirt
execute if score #zs room matches 5 run fill 30 202 -39 30 202 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 -35 50 201 -35 minecraft:dirt
execute if score #zs room matches 5 run fill 50 202 -35 50 202 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -32 29 201 -31 minecraft:dirt
execute if score #zs room matches 5 run fill 29 202 -32 29 202 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 43 201 -30 47 201 -30 minecraft:dirt
execute if score #zs room matches 5 run fill 43 202 -30 47 202 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -29 22 201 -29 minecraft:dirt
execute if score #zs room matches 5 run fill 21 202 -29 22 202 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 -29 42 201 -29 minecraft:dirt
execute if score #zs room matches 5 run fill 42 202 -29 42 202 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -29 47 201 -29 minecraft:dirt
execute if score #zs room matches 5 run fill 46 202 -29 47 202 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -28 41 201 -27 minecraft:dirt
execute if score #zs room matches 5 run fill 35 202 -28 41 202 -27 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 -28 46 201 -28 minecraft:dirt
execute if score #zs room matches 5 run fill 45 202 -28 46 202 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 -27 34 201 -23 minecraft:dirt
execute if score #zs room matches 5 run fill 34 202 -27 34 202 -23 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 -27 45 201 -27 minecraft:dirt
execute if score #zs room matches 5 run fill 42 202 -27 45 202 -27 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -26 40 201 -26 minecraft:dirt
execute if score #zs room matches 5 run fill 35 202 -26 40 202 -26 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 -26 44 201 -26 minecraft:dirt
execute if score #zs room matches 5 run fill 42 202 -26 44 202 -26 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -25 35 201 -25 minecraft:dirt
execute if score #zs room matches 5 run fill 35 202 -25 35 202 -25 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -14 27 201 -14 minecraft:dirt
execute if score #zs room matches 5 run fill 27 202 -14 27 202 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 -8 50 201 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 50 202 -8 50 202 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -7 31 201 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 29 202 -7 31 202 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 -7 51 201 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 51 202 -7 51 202 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -6 28 201 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 27 202 -6 28 202 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -6 33 201 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 32 202 -6 33 202 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 -6 56 201 -5 minecraft:dirt
execute if score #zs room matches 6 run fill 52 202 -6 56 202 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 -4 26 201 -2 minecraft:dirt
execute if score #zs room matches 6 run fill 26 202 -4 26 202 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 -4 34 201 -2 minecraft:dirt
execute if score #zs room matches 6 run fill 34 202 -4 34 202 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 55 201 -4 56 201 -4 minecraft:dirt
execute if score #zs room matches 6 run fill 55 202 -4 56 202 -4 minecraft:podzol
execute if score #zs room matches 6 run fill 55 201 -3 55 201 -2 minecraft:dirt
execute if score #zs room matches 6 run fill 55 202 -3 55 202 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 50 201 -34 50 201 -34 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 50 202 -34 50 202 -34 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 -29 23 201 -29 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 23 202 -29 23 202 -29 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -15 27 201 -15 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 27 202 -15 27 202 -15 minecraft:podzol
execute if score #zs room matches 6 run fill 50 201 -36 50 201 -36 minecraft:stone
execute if score #zs room matches 6 run fill 50 202 -36 50 202 -36 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -13 27 201 -13 minecraft:stone
execute if score #zs room matches 6 run fill 27 202 -13 27 202 -13 minecraft:podzol
execute if score #zs room matches 6 run fill 43 201 -29 45 202 -29 minecraft:dirt
execute if score #zs room matches 6 run fill 43 203 -29 45 203 -29 minecraft:podzol
execute if score #zs room matches 6 run fill 42 201 -28 44 202 -28 minecraft:dirt
execute if score #zs room matches 6 run fill 42 203 -28 44 203 -28 minecraft:podzol
execute if score #zs room matches 6 run fill 57 201 -37 58 202 -35 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 57 203 -37 58 203 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 -36 56 202 -35 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 51 203 -36 56 203 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 -34 53 202 -33 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 51 203 -34 53 203 -33 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 -26 23 202 -25 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 21 203 -26 23 203 -25 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 -17 29 202 -15 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 28 203 -17 29 203 -15 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 -12 32 202 -12 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 30 203 -12 32 203 -12 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 -37 56 202 -37 minecraft:stone
execute if score #zs room matches 6 run fill 51 203 -37 56 203 -37 minecraft:podzol
execute if score #zs room matches 6 run fill 54 201 -34 58 202 -31 minecraft:stone
execute if score #zs room matches 6 run fill 54 203 -34 58 203 -31 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 -32 53 202 -31 minecraft:stone
execute if score #zs room matches 6 run fill 51 203 -32 53 203 -31 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 -28 26 202 -27 minecraft:stone
execute if score #zs room matches 6 run fill 21 203 -28 26 203 -27 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 -26 26 202 -25 minecraft:stone
execute if score #zs room matches 6 run fill 24 203 -26 26 203 -25 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 -17 32 202 -13 minecraft:stone
execute if score #zs room matches 6 run fill 30 203 -17 32 203 -13 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 -14 29 202 -12 minecraft:stone
execute if score #zs room matches 6 run fill 28 203 -14 29 203 -12 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 -7 37 206 -6 minecraft:stone
execute if score #zs room matches 6 run fill 36 207 -7 37 207 -6 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -6 35 206 -5 minecraft:stone
execute if score #zs room matches 6 run fill 35 207 -6 35 207 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 -5 36 206 -5 minecraft:stone
execute if score #zs room matches 6 run fill 36 207 -5 36 207 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 54 201 -4 54 207 -2 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 54 208 -4 54 208 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 -4 53 207 -2 minecraft:stone
execute if score #zs room matches 6 run fill 52 208 -4 53 208 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 33 186 -40 47 199 -33 minecraft:stone
execute if score #zs room matches 7 run fill 33 186 -34 40 199 -31 minecraft:stone
execute if score #zs room matches 8 run fill 42 186 -13 47 199 -1 minecraft:stone
execute if score #zs room matches 9 run fill 34 186 -39 46 186 -34 minecraft:moss_block
execute if score #zs room matches 9 run fill 34 187 -39 46 188 -34 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill 34 189 -39 46 201 -34 minecraft:air
execute if score #zs room matches 10 run fill 34 186 -33 39 186 -32 minecraft:moss_block
execute if score #zs room matches 10 run fill 34 187 -33 39 188 -32 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 10 run fill 34 189 -33 39 201 -32 minecraft:air
execute if score #zs room matches 10 run fill 43 186 -12 46 186 -2 minecraft:moss_block
execute if score #zs room matches 10 run fill 43 187 -12 46 188 -2 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 10 run fill 43 189 -12 46 201 -2 minecraft:air
execute if score #zs room matches 10 positioned 51 201 -19 run function rlk:room/prop/f_stump
execute if score #zs room matches 10 positioned 27 201 -34 run function rlk:room/prop/f_stump
execute if score #zs room matches 10 positioned 47 201 -12 run function rlk:room/prop/f_log_z
execute if score #zs room matches 10 positioned 42 201 -14 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 10 positioned 41 201 -6 run function rlk:room/prop/f_bush_b
execute if score #zs room matches 10 positioned 36 201 -12 run function rlk:room/prop/f_rock_b
execute if score #zs room matches 10 positioned 51 201 -28 run function rlk:room/prop/f_log_x
execute if score #zs room matches 10 positioned 29 203 -3 run function rlk:room/prop/f_rock_b
execute if score #zs room matches 10 positioned 47 201 -2 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 10 positioned 56 202 -3 run function rlk:room/prop/f_flower
execute if score #zs room matches 10 positioned 22 201 -33 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned 43 201 -33 run function rlk:room/prop/f_petal
execute if score #zs room matches 10 positioned 42 201 -2 run function rlk:room/prop/f_moss
execute if score #zs room matches 10 positioned 35 201 -16 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned 48 201 -34 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned 23 202 -30 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned 30 201 -21 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned 35 201 -9 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned 29 201 -10 run function rlk:room/prop/f_flower
execute if score #zs room matches 10 positioned 30 201 -26 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned 46 201 -5 run function rlk:room/prop/f_flower
execute if score #zs room matches 10 positioned 48 201 -15 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned 52 201 -23 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned 23 201 -16 run function rlk:room/prop/f_petal
execute if score #zs room matches 10 positioned 36 201 -38 run function rlk:room/prop/f_petal
execute if score #zs room matches 10 positioned 58 202 -7 run function rlk:room/prop/f_flower
execute if score #zs room matches 10 positioned 47 202 -28 run function rlk:room/prop/f_petal
execute if score #zs room matches 10 positioned 41 201 -6 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned 53 201 -27 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned 25 202 -3 run function rlk:room/prop/f_flower
execute if score #zs room matches 10 positioned 25 202 -2 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned 25 201 -13 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned 50 201 -23 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned 26 201 -12 run function rlk:room/prop/f_petal
execute if score #zs room matches 11 positioned 24 201 -20 run function rlk:room/prop/f_tree_a
execute if score #zs room matches 11 positioned 46 201 -19 run function rlk:room/prop/f_tree_b
return 11
