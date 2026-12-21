# 구역 건설 (normal24_5, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 0 -1 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 19 -1 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 1 -1 208 18 minecraft:air
execute if score #zs room matches 1 run fill -19 209 1 -1 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 0 19 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 0 201 1 19 208 19 minecraft:air
execute if score #zs room matches 2 run fill 0 209 1 19 209 19 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 3 run fill 0 201 20 0 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 19 201 20 19 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 1 201 39 18 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 1 201 20 18 208 38 minecraft:air
execute if score #zs room matches 4 run fill 1 209 20 18 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 0 39 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 20 201 0 38 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 20 201 19 38 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 20 201 1 38 208 18 minecraft:air
execute if score #zs room matches 5 run fill 20 209 1 38 209 18 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -7 200 4 -5 200 5 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 10 200 7 11 200 9 minecraft:moss_block
execute if score #zs room matches 5 run fill -18 200 15 -16 200 18 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 200 12 2 200 14 minecraft:moss_block
execute if score #zs room matches 5 run fill 14 200 2 18 200 3 minecraft:moss_block
execute if score #zs room matches 5 run fill 15 200 7 18 200 9 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 25 200 12 28 200 15 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 13 200 7 15 200 10 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -20 202 12 -20 205 15 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -20 207 15 -20 209 17 minecraft:moss_block
execute if score #zs room matches 5 run fill -20 201 8 -20 202 8 minecraft:stone
execute if score #zs room matches 5 run fill -20 210 3 -20 210 8 minecraft:stone
execute if score #zs room matches 5 run fill -17 207 0 -15 210 0 minecraft:stone
execute if score #zs room matches 6 run fill -10 202 0 -5 205 0 minecraft:stone
execute if score #zs room matches 6 run fill -14 209 0 -9 210 0 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -8 201 19 -8 210 19 minecraft:oak_log
execute if score #zs room matches 6 run fill -1 209 19 -1 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 6 run fill -15 201 19 -12 201 19 minecraft:cobblestone
execute if score #zs room matches 6 run fill 1 201 0 6 202 0 minecraft:cobblestone
execute if score #zs room matches 6 run fill 17 206 0 18 208 0 minecraft:stone
execute if score #zs room matches 6 run fill 5 209 0 5 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 6 run fill 7 208 0 7 208 0 minecraft:cobblestone
execute if score #zs room matches 6 run fill 5 210 0 9 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 6 run fill 0 210 28 0 210 28 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 6 run fill 0 206 27 0 206 29 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 0 201 33 0 201 35 minecraft:stone
execute if score #zs room matches 6 run fill 19 210 30 19 210 34 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 6 run fill 19 206 29 19 208 31 minecraft:cobblestone
execute if score #zs room matches 6 run fill 4 208 39 7 210 39 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 13 210 39 16 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 6 run fill 1 201 39 5 203 39 minecraft:cobblestone
execute if score #zs room matches 6 run fill 11 207 39 16 209 39 minecraft:cobblestone
execute if score #zs room matches 6 run fill 39 206 8 39 206 13 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 39 201 8 39 202 8 minecraft:moss_block
execute if score #zs room matches 6 run fill 39 201 9 39 203 14 minecraft:stone
execute if score #zs room matches 6 run fill 39 207 14 39 210 17 minecraft:cobblestone
execute if score #zs room matches 6 run fill 39 201 8 39 201 10 minecraft:stone
execute if score #zs room matches 6 run fill 22 201 0 23 203 0 minecraft:moss_block
execute if score #zs room matches 6 run fill 34 201 0 35 202 0 minecraft:stone
execute if score #zs room matches 6 run fill 27 201 0 29 203 0 minecraft:stone
execute if score #zs room matches 6 run fill 23 210 0 26 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 6 run fill 25 201 19 25 210 19 minecraft:oak_log
execute if score #zs room matches 6 run fill 28 204 19 30 207 19 minecraft:cobblestone
execute if score #zs room matches 6 run fill 37 201 19 37 210 19 minecraft:oak_log
execute if score #zs room matches 6 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -19 210 0 -1 210 0 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -19 210 19 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -19 210 1 -1 210 18 minecraft:air
execute if score #zs room matches 6 run fill 0 210 0 19 210 0 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 0 210 1 19 210 19 minecraft:air
execute if score #zs room matches 6 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 1 210 39 18 210 39 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 1 210 20 18 210 38 minecraft:air
execute if score #zs room matches 6 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 20 210 0 38 210 0 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 20 210 19 38 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 20 210 1 38 210 18 minecraft:air
execute if score #zs room matches 6 run fill -17 201 1 -17 201 5 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 4 34 201 4 minecraft:podzol
execute if score #zs room matches 6 run fill -16 201 6 -11 201 6 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 7 -11 201 8 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 8 -13 201 8 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 9 -12 201 9 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 10 34 201 13 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 11 29 201 15 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 11 35 201 15 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 14 5 201 14 minecraft:podzol
execute if score #zs room matches 6 run fill 19 201 14 19 201 15 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 14 32 201 14 minecraft:podzol
execute if score #zs room matches 6 run fill -1 201 15 3 201 15 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 15 8 201 15 minecraft:podzol
execute if score #zs room matches 6 run fill 16 201 15 18 201 15 minecraft:podzol
execute if score #zs room matches 6 run fill 20 201 15 22 201 15 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 15 31 201 16 minecraft:podzol
execute if score #zs room matches 6 run fill -2 201 16 2 201 16 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 16 9 201 16 minecraft:podzol
execute if score #zs room matches 6 run fill 15 201 16 17 201 16 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 16 23 201 16 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 16 34 201 16 minecraft:podzol
execute if score #zs room matches 6 run fill -1 201 17 1 201 17 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 17 9 201 17 minecraft:podzol
execute if score #zs room matches 6 run fill 15 201 17 16 201 17 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 17 23 201 17 minecraft:podzol
execute if score #zs room matches 6 run fill -1 201 18 0 201 18 minecraft:podzol
execute if score #zs room matches 6 run fill 10 201 18 10 201 20 minecraft:podzol
execute if score #zs room matches 6 run fill 15 201 18 15 201 21 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 18 23 201 18 minecraft:podzol
execute if score #zs room matches 6 run fill 0 201 19 0 201 19 minecraft:podzol
execute if score #zs room matches 6 run fill 14 201 19 14 201 19 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 21 1 201 25 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 21 9 201 22 minecraft:podzol
execute if score #zs room matches 6 run fill 16 201 21 18 201 21 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 22 2 201 25 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 22 8 201 22 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 23 3 201 25 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 24 5 201 24 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 29 8 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 30 4 201 30 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 30 9 201 30 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 31 2 201 32 minecraft:podzol
execute if score #zs room matches 6 run fill 10 201 31 10 201 31 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 32 1 201 36 minecraft:podzol
execute if score #zs room matches 6 run fill 18 201 34 18 201 36 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 36 2 201 37 minecraft:podzol
execute if score #zs room matches 6 run fill 10 201 37 10 201 37 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 38 4 201 38 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 38 9 201 38 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 1 -18 201 7 minecraft:dirt
execute if score #zs room matches 6 run fill -19 202 1 -18 202 7 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 5 33 201 5 minecraft:dirt
execute if score #zs room matches 6 run fill 33 202 5 33 202 5 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 6 -17 201 7 minecraft:dirt
execute if score #zs room matches 6 run fill -17 202 6 -17 202 7 minecraft:podzol
execute if score #zs room matches 6 run fill -16 201 7 -13 201 7 minecraft:dirt
execute if score #zs room matches 6 run fill -16 202 7 -13 202 7 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 15 5 201 16 minecraft:dirt
execute if score #zs room matches 6 run fill 4 202 15 5 202 16 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 16 3 201 17 minecraft:dirt
execute if score #zs room matches 6 run fill 3 202 16 3 202 17 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 16 7 201 16 minecraft:dirt
execute if score #zs room matches 6 run fill 6 202 16 7 202 16 minecraft:podzol
execute if score #zs room matches 6 run fill 18 201 16 20 201 18 minecraft:dirt
execute if score #zs room matches 6 run fill 18 202 16 20 202 18 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 17 2 201 21 minecraft:dirt
execute if score #zs room matches 6 run fill 2 202 17 2 202 21 minecraft:podzol
execute if score #zs room matches 6 run fill 7 201 17 8 201 17 minecraft:dirt
execute if score #zs room matches 6 run fill 7 202 17 8 202 17 minecraft:podzol
execute if score #zs room matches 6 run fill 17 201 17 17 201 20 minecraft:dirt
execute if score #zs room matches 6 run fill 17 202 17 17 202 20 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 17 21 201 18 minecraft:dirt
execute if score #zs room matches 6 run fill 21 202 17 21 202 18 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 18 1 201 20 minecraft:dirt
execute if score #zs room matches 6 run fill 1 202 18 1 202 20 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 18 9 201 20 minecraft:dirt
execute if score #zs room matches 6 run fill 8 202 18 9 202 20 minecraft:podzol
execute if score #zs room matches 6 run fill 16 201 18 16 201 20 minecraft:dirt
execute if score #zs room matches 6 run fill 16 202 18 16 202 20 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 18 22 201 18 minecraft:dirt
execute if score #zs room matches 6 run fill 22 202 18 22 202 18 minecraft:podzol
execute if score #zs room matches 6 run fill 18 201 19 19 201 19 minecraft:dirt
execute if score #zs room matches 6 run fill 18 202 19 19 202 19 minecraft:podzol
execute if score #zs room matches 6 run fill 18 201 20 18 201 20 minecraft:dirt
execute if score #zs room matches 6 run fill 18 202 20 18 202 20 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 21 3 201 22 minecraft:dirt
execute if score #zs room matches 7 run fill 3 202 21 3 202 22 minecraft:podzol
execute if score #zs room matches 7 run fill 7 201 21 8 201 21 minecraft:dirt
execute if score #zs room matches 7 run fill 7 202 21 8 202 21 minecraft:podzol
execute if score #zs room matches 7 run fill 4 201 22 7 201 22 minecraft:dirt
execute if score #zs room matches 7 run fill 4 202 22 7 202 22 minecraft:podzol
execute if score #zs room matches 7 run fill 4 201 23 6 201 23 minecraft:dirt
execute if score #zs room matches 7 run fill 4 202 23 6 202 23 minecraft:podzol
execute if score #zs room matches 7 run fill 5 201 30 7 201 31 minecraft:dirt
execute if score #zs room matches 7 run fill 5 202 30 7 202 31 minecraft:podzol
execute if score #zs room matches 7 run fill 3 201 31 4 201 31 minecraft:dirt
execute if score #zs room matches 7 run fill 3 202 31 4 202 31 minecraft:podzol
execute if score #zs room matches 7 run fill 8 201 31 9 201 31 minecraft:dirt
execute if score #zs room matches 7 run fill 8 202 31 9 202 31 minecraft:podzol
execute if score #zs room matches 7 run fill 3 201 32 3 201 37 minecraft:dirt
execute if score #zs room matches 7 run fill 3 202 32 3 202 37 minecraft:podzol
execute if score #zs room matches 7 run fill 2 201 33 2 201 35 minecraft:dirt
execute if score #zs room matches 7 run fill 2 202 33 2 202 35 minecraft:podzol
execute if score #zs room matches 7 run fill 17 201 35 17 201 35 minecraft:dirt
execute if score #zs room matches 7 run fill 17 202 35 17 202 35 minecraft:podzol
execute if score #zs room matches 7 run fill 4 201 37 9 201 37 minecraft:dirt
execute if score #zs room matches 7 run fill 4 202 37 9 202 37 minecraft:podzol
execute if score #zs room matches 7 run fill 5 201 38 7 201 38 minecraft:dirt
execute if score #zs room matches 7 run fill 5 202 38 7 202 38 minecraft:podzol
execute if score #zs room matches 7 run fill 32 201 5 32 201 5 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill 32 202 5 32 202 5 minecraft:podzol
execute if score #zs room matches 7 run fill 34 201 5 34 201 5 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill 34 202 5 34 202 5 minecraft:podzol
execute if score #zs room matches 7 run fill 17 201 36 17 201 36 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill 17 202 36 17 202 36 minecraft:podzol
execute if score #zs room matches 7 run fill 17 201 34 17 201 34 minecraft:stone
execute if score #zs room matches 7 run fill 17 202 34 17 202 34 minecraft:podzol
execute if score #zs room matches 7 run fill 4 201 17 6 202 21 minecraft:dirt
execute if score #zs room matches 7 run fill 4 203 17 6 203 21 minecraft:podzol
execute if score #zs room matches 7 run fill 3 201 18 3 202 20 minecraft:dirt
execute if score #zs room matches 7 run fill 3 203 18 3 203 20 minecraft:podzol
execute if score #zs room matches 7 run fill 7 201 18 7 202 20 minecraft:dirt
execute if score #zs room matches 7 run fill 7 203 18 7 203 20 minecraft:podzol
execute if score #zs room matches 7 run fill 4 201 32 8 202 36 minecraft:dirt
execute if score #zs room matches 7 run fill 4 203 32 8 203 36 minecraft:podzol
execute if score #zs room matches 7 run fill 33 201 6 35 202 7 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill 33 203 6 35 203 7 minecraft:podzol
execute if score #zs room matches 7 run fill 12 201 32 14 202 33 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill 12 203 32 14 203 33 minecraft:podzol
execute if score #zs room matches 7 run fill 12 201 36 16 202 36 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill 12 203 36 16 203 36 minecraft:podzol
execute if score #zs room matches 7 run fill 31 201 6 32 202 9 minecraft:stone
execute if score #zs room matches 7 run fill 31 203 6 32 203 9 minecraft:podzol
execute if score #zs room matches 7 run fill 33 201 8 35 202 9 minecraft:stone
execute if score #zs room matches 7 run fill 33 203 8 35 203 9 minecraft:podzol
execute if score #zs room matches 7 run fill 9 201 32 11 202 36 minecraft:stone
execute if score #zs room matches 7 run fill 9 203 32 11 203 36 minecraft:podzol
execute if score #zs room matches 7 run fill 15 201 32 16 202 35 minecraft:stone
execute if score #zs room matches 7 run fill 15 203 32 16 203 35 minecraft:podzol
execute if score #zs room matches 7 run fill 12 201 34 14 202 35 minecraft:stone
execute if score #zs room matches 7 run fill 12 203 34 14 203 35 minecraft:podzol
execute if score #zs room matches 7 run fill 9 201 3 10 205 4 minecraft:stone
execute if score #zs room matches 7 run fill 9 206 3 10 206 4 minecraft:podzol
execute if score #zs room matches 7 run fill -5 201 7 -5 206 9 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill -5 207 7 -5 207 9 minecraft:podzol
execute if score #zs room matches 7 run fill -6 201 8 -6 206 8 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill -6 207 8 -6 207 8 minecraft:podzol
execute if score #zs room matches 7 run fill -4 201 8 -4 206 8 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill -4 207 8 -4 207 8 minecraft:podzol
execute if score #zs room matches 7 run fill 7 201 23 8 206 24 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill 7 207 23 8 207 24 minecraft:podzol
execute if score #zs room matches 7 run fill 6 201 24 6 206 25 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill 6 207 24 6 207 25 minecraft:podzol
execute if score #zs room matches 7 run fill 7 201 25 7 206 25 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill 7 207 25 7 207 25 minecraft:podzol
execute if score #zs room matches 7 run fill 32 201 16 32 207 16 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill 32 208 16 32 208 16 minecraft:podzol
execute if score #zs room matches 7 run fill -6 201 17 -2 207 17 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill -6 208 17 -2 208 17 minecraft:podzol
execute if score #zs room matches 7 run fill 33 201 14 34 207 15 minecraft:stone
execute if score #zs room matches 7 run fill 33 208 14 34 208 15 minecraft:podzol
execute if score #zs room matches 7 run fill 32 201 15 32 207 15 minecraft:stone
execute if score #zs room matches 7 run fill 32 208 15 32 208 15 minecraft:podzol
execute if score #zs room matches 7 run fill 33 201 16 33 207 16 minecraft:stone
execute if score #zs room matches 7 run fill 33 208 16 33 208 16 minecraft:podzol
execute if score #zs room matches 7 run fill -7 201 17 -7 207 18 minecraft:stone
execute if score #zs room matches 7 run fill -7 208 17 -7 208 18 minecraft:podzol
execute if score #zs room matches 7 run fill -6 201 18 -2 207 18 minecraft:stone
execute if score #zs room matches 7 run fill -6 208 18 -2 208 18 minecraft:podzol
execute if score #zs room matches 7 positioned -19 201 9 run function rlk:room/prop/f_stump
execute if score #zs room matches 7 positioned -13 201 10 run function rlk:room/prop/f_ruin_a
execute if score #zs room matches 7 positioned 13 201 31 run function rlk:room/prop/f_stump
execute if score #zs room matches 7 positioned 15 201 1 run function rlk:room/prop/f_log_z
execute if score #zs room matches 7 positioned 25 201 18 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 7 positioned 24 201 9 run function rlk:room/prop/f_rock_b
execute if score #zs room matches 7 positioned 28 201 13 run function rlk:room/prop/f_log_z
execute if score #zs room matches 7 positioned -16 201 12 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 7 positioned 8 204 35 run function rlk:room/prop/f_flower
execute if score #zs room matches 7 positioned 7 203 30 run function rlk:room/prop/f_grass
execute if score #zs room matches 7 positioned 5 201 6 run function rlk:room/prop/f_grass
execute if score #zs room matches 7 positioned 17 203 36 run function rlk:room/prop/f_flower
execute if score #zs room matches 7 positioned 36 201 5 run function rlk:room/prop/f_grass
execute if score #zs room matches 7 positioned 15 201 24 run function rlk:room/prop/f_grass
execute if score #zs room matches 7 positioned 28 201 6 run function rlk:room/prop/f_flower
execute if score #zs room matches 7 positioned 32 201 18 run function rlk:room/prop/f_grass
execute if score #zs room matches 7 positioned -14 201 4 run function rlk:room/prop/f_petal
execute if score #zs room matches 7 positioned -6 201 12 run function rlk:room/prop/f_flower
execute if score #zs room matches 7 positioned 29 202 14 run function rlk:room/prop/f_grass
execute if score #zs room matches 7 positioned 33 202 10 run function rlk:room/prop/f_flower
execute if score #zs room matches 7 positioned -9 201 5 run function rlk:room/prop/f_grass
execute if score #zs room matches 7 positioned 33 201 18 run function rlk:room/prop/f_flower
execute if score #zs room matches 7 positioned 3 201 11 run function rlk:room/prop/f_flower
execute if score #zs room matches 7 positioned 23 202 17 run function rlk:room/prop/f_flower
execute if score #zs room matches 7 positioned 34 202 12 run function rlk:room/prop/f_petal
execute if score #zs room matches 7 positioned 10 201 10 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned 0 201 11 run function rlk:room/prop/f_tree_b
execute if score #zs room matches 8 positioned 1 201 10 run function rlk:room/prop/f_grass
return 8
