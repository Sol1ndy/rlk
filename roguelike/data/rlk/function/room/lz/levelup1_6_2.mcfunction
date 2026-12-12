# 구역 건설 (levelup1_6, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 40 19 200 59 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 40 0 214 59 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 40 19 214 40 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 59 19 214 59 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 41 19 213 58 minecraft:air
execute if score #zs room matches 2 run fill 1 214 41 19 214 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 20 20 214 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 39 201 20 39 214 39 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 21 201 20 38 214 20 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 21 201 21 38 213 39 minecraft:air
execute if score #zs room matches 3 run fill 21 214 21 38 214 39 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 40 39 200 59 minecraft:podzol
execute if score #zs room matches 4 run fill 20 201 59 39 214 59 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 20 201 40 39 213 58 minecraft:air
execute if score #zs room matches 4 run fill 20 214 40 39 214 58 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 40 59 200 59 minecraft:podzol
execute if score #zs room matches 5 run fill 59 201 40 59 214 59 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 40 201 40 58 214 40 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 40 201 59 58 214 59 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 40 201 41 58 213 58 minecraft:air
execute if score #zs room matches 5 run fill 40 214 41 58 214 58 minecraft:light[level=15]
execute if score #zs room matches 6 run fill 17 205 50 18 205 53 minecraft:rooted_dirt
execute if score #zs room matches 6 run fill 24 205 43 25 205 44 minecraft:coarse_dirt
execute if score #zs room matches 6 run fill 9 205 55 13 205 57 minecraft:coarse_dirt
execute if score #zs room matches 6 run fill 19 205 48 22 205 51 minecraft:coarse_dirt
execute if score #zs room matches 6 run fill 15 205 48 17 205 49 minecraft:moss_block
execute if score #zs room matches 6 run fill 13 205 41 17 205 44 minecraft:moss_block
execute if score #zs room matches 6 run fill 42 205 52 44 205 54 minecraft:moss_block
execute if score #zs room matches 6 run fill 26 205 46 27 205 48 minecraft:moss_block
execute if score #zs room matches 6 run fill 15 205 54 18 205 56 minecraft:moss_block
execute if score #zs room matches 6 run fill 33 205 21 36 205 22 minecraft:coarse_dirt
execute if score #zs room matches 6 run fill 21 205 25 23 205 28 minecraft:rooted_dirt
execute if score #zs room matches 6 run fill 55 205 56 58 205 57 minecraft:moss_block
execute if score #zs room matches 6 run fill 0 204 50 0 204 51 minecraft:cobblestone
execute if score #zs room matches 6 run fill 0 205 47 0 208 51 minecraft:cobblestone
execute if score #zs room matches 6 run fill 0 205 57 0 208 59 minecraft:moss_block
execute if score #zs room matches 6 run fill 3 201 40 3 215 40 minecraft:oak_log
execute if score #zs room matches 6 run fill 15 207 40 18 209 40 minecraft:moss_block
execute if score #zs room matches 6 run fill 16 207 40 17 210 40 minecraft:stone
execute if score #zs room matches 6 run fill 1 209 40 6 211 40 minecraft:stone
execute if score #zs room matches 6 run fill 5 205 59 10 206 59 minecraft:moss_block
execute if score #zs room matches 6 run fill 5 215 59 6 215 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 6 run fill 0 206 59 3 207 59 minecraft:stone
execute if score #zs room matches 6 run fill 10 206 59 10 209 59 minecraft:moss_block
execute if score #zs room matches 6 run fill 20 201 30 20 215 30 minecraft:oak_log
execute if score #zs room matches 6 run fill 20 209 23 20 211 24 minecraft:moss_block
execute if score #zs room matches 6 run fill 20 213 32 20 215 32 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 20 215 27 20 215 27 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 39 212 35 39 213 36 minecraft:cobblestone
execute if score #zs room matches 6 run fill 39 201 33 39 215 33 minecraft:oak_log
execute if score #zs room matches 6 run fill 39 206 36 39 208 36 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 39 214 23 39 215 23 minecraft:stone
execute if score #zs room matches 6 run fill 24 212 20 24 212 20 minecraft:stone
execute if score #zs room matches 6 run fill 23 214 20 23 215 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 6 run fill 33 215 20 38 215 20 minecraft:stone
execute if score #zs room matches 6 run fill 28 202 20 29 204 20 minecraft:moss_block
execute if score #zs room matches 6 run fill 33 214 20 37 214 20 minecraft:stone
execute if score #zs room matches 6 run fill 24 214 20 29 215 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 6 run fill 26 205 59 30 208 59 minecraft:moss_block
execute if score #zs room matches 6 run fill 33 202 59 34 204 59 minecraft:stone
execute if score #zs room matches 6 run fill 28 212 59 30 215 59 minecraft:moss_block
execute if score #zs room matches 6 run fill 25 215 59 26 215 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 6 run fill 59 214 44 59 215 46 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 6 run fill 59 214 47 59 215 49 minecraft:cobblestone
execute if score #zs room matches 6 run fill 59 211 47 59 212 49 minecraft:stone
execute if score #zs room matches 6 run fill 59 205 50 59 208 53 minecraft:moss_block
execute if score #zs room matches 6 run fill 59 211 50 59 214 53 minecraft:cobblestone
execute if score #zs room matches 6 run fill 59 212 48 59 212 53 minecraft:moss_block
execute if score #zs room matches 6 run fill 47 201 40 50 203 40 minecraft:moss_block
execute if score #zs room matches 6 run fill 53 210 40 54 212 40 minecraft:cobblestone
execute if score #zs room matches 6 run fill 42 210 40 42 211 40 minecraft:moss_block
execute if score #zs room matches 6 run fill 40 203 40 40 204 40 minecraft:stone
execute if score #zs room matches 6 run fill 44 201 40 44 215 40 minecraft:oak_log
execute if score #zs room matches 6 run fill 58 205 40 58 205 40 minecraft:stone
execute if score #zs room matches 6 run fill 48 201 59 48 215 59 minecraft:oak_log
execute if score #zs room matches 6 run fill 42 215 59 42 215 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 6 run fill 40 201 59 40 215 59 minecraft:oak_log
execute if score #zs room matches 6 run fill 0 215 40 0 215 59 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 1 215 40 19 215 40 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 1 215 59 19 215 59 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 1 215 41 19 215 58 minecraft:air
execute if score #zs room matches 6 run fill 20 215 20 20 215 39 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 39 215 20 39 215 39 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 21 215 20 38 215 20 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 21 215 21 38 215 39 minecraft:air
execute if score #zs room matches 6 run fill 20 215 59 39 215 59 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 20 215 40 39 215 58 minecraft:air
execute if score #zs room matches 6 run fill 59 215 40 59 215 59 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 215 40 58 215 40 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 215 59 58 215 59 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 215 41 58 215 58 minecraft:air
execute if score #zs room matches 6 run fill 21 201 21 38 204 22 minecraft:dirt
execute if score #zs room matches 7 run fill 21 205 21 38 205 22 minecraft:podzol
execute if score #zs room matches 7 run fill 21 201 23 23 204 58 minecraft:dirt
execute if score #zs room matches 7 run fill 21 205 23 23 205 58 minecraft:podzol
execute if score #zs room matches 7 run fill 34 201 23 38 204 35 minecraft:dirt
execute if score #zs room matches 7 run fill 34 205 23 38 205 35 minecraft:podzol
execute if score #zs room matches 7 run fill 32 201 26 33 204 31 minecraft:dirt
execute if score #zs room matches 7 run fill 32 205 26 33 205 31 minecraft:podzol
execute if score #zs room matches 7 run fill 24 201 29 31 204 34 minecraft:dirt
execute if score #zs room matches 8 run fill 24 205 29 31 205 34 minecraft:podzol
execute if score #zs room matches 8 run fill 32 201 32 32 204 32 minecraft:dirt
execute if score #zs room matches 8 run fill 32 205 32 32 205 32 minecraft:podzol
execute if score #zs room matches 8 run fill 24 201 35 30 204 36 minecraft:dirt
execute if score #zs room matches 8 run fill 24 205 35 30 205 36 minecraft:podzol
execute if score #zs room matches 8 run fill 24 201 37 29 204 37 minecraft:dirt
execute if score #zs room matches 8 run fill 24 205 37 29 205 37 minecraft:podzol
execute if score #zs room matches 8 run fill 24 201 38 27 204 38 minecraft:dirt
execute if score #zs room matches 8 run fill 24 205 38 27 205 38 minecraft:podzol
execute if score #zs room matches 8 run fill 24 201 39 26 204 58 minecraft:dirt
execute if score #zs room matches 8 run fill 24 205 39 26 205 58 minecraft:podzol
execute if score #zs room matches 8 run fill 20 201 40 20 204 58 minecraft:dirt
execute if score #zs room matches 8 run fill 20 205 40 20 205 58 minecraft:podzol
execute if score #zs room matches 8 run fill 13 201 41 19 204 58 minecraft:dirt
execute if score #zs room matches 8 run fill 13 205 41 19 205 58 minecraft:podzol
execute if score #zs room matches 9 run fill 41 201 41 58 204 42 minecraft:dirt
execute if score #zs room matches 9 run fill 41 205 41 58 205 42 minecraft:podzol
execute if score #zs room matches 9 run fill 40 201 42 40 204 58 minecraft:dirt
execute if score #zs room matches 9 run fill 40 205 42 40 205 58 minecraft:podzol
execute if score #zs room matches 9 run fill 5 201 43 6 204 58 minecraft:dirt
execute if score #zs room matches 9 run fill 5 205 43 6 205 58 minecraft:podzol
execute if score #zs room matches 9 run fill 39 201 43 39 204 58 minecraft:dirt
execute if score #zs room matches 9 run fill 39 205 43 39 205 58 minecraft:podzol
execute if score #zs room matches 9 run fill 41 201 43 55 204 43 minecraft:dirt
execute if score #zs room matches 9 run fill 41 205 43 55 205 43 minecraft:podzol
execute if score #zs room matches 9 run fill 1 201 44 4 204 58 minecraft:dirt
execute if score #zs room matches 9 run fill 1 205 44 4 205 58 minecraft:podzol
execute if score #zs room matches 9 run fill 38 201 44 38 204 58 minecraft:dirt
execute if score #zs room matches 9 run fill 38 205 44 38 205 58 minecraft:podzol
execute if score #zs room matches 9 run fill 41 201 44 53 204 46 minecraft:dirt
execute if score #zs room matches 10 run fill 41 205 44 53 205 46 minecraft:podzol
execute if score #zs room matches 10 run fill 7 201 45 8 204 58 minecraft:dirt
execute if score #zs room matches 10 run fill 7 205 45 8 205 58 minecraft:podzol
execute if score #zs room matches 10 run fill 12 201 45 12 204 58 minecraft:dirt
execute if score #zs room matches 10 run fill 12 205 45 12 205 58 minecraft:podzol
execute if score #zs room matches 10 run fill 34 201 45 37 204 58 minecraft:dirt
execute if score #zs room matches 10 run fill 34 205 45 37 205 58 minecraft:podzol
execute if score #zs room matches 10 run fill 9 201 46 11 204 58 minecraft:dirt
execute if score #zs room matches 10 run fill 9 205 46 11 205 58 minecraft:podzol
execute if score #zs room matches 10 run fill 27 201 46 33 204 58 minecraft:dirt
execute if score #zs room matches 11 run fill 27 205 46 33 205 58 minecraft:podzol
execute if score #zs room matches 11 run fill 41 201 47 52 204 54 minecraft:dirt
execute if score #zs room matches 11 run fill 41 205 47 52 205 54 minecraft:podzol
execute if score #zs room matches 11 run fill 53 201 51 58 204 58 minecraft:dirt
execute if score #zs room matches 11 run fill 53 205 51 58 205 58 minecraft:podzol
execute if score #zs room matches 11 run fill 41 201 55 43 204 55 minecraft:dirt
execute if score #zs room matches 11 run fill 41 205 55 43 205 55 minecraft:podzol
execute if score #zs room matches 11 run fill 50 201 55 52 204 58 minecraft:dirt
execute if score #zs room matches 11 run fill 50 205 55 52 205 58 minecraft:podzol
execute if score #zs room matches 11 run fill 33 201 23 33 205 25 minecraft:dirt
execute if score #zs room matches 11 run fill 33 206 23 33 206 25 minecraft:podzol
execute if score #zs room matches 11 run fill 33 201 32 33 205 35 minecraft:dirt
execute if score #zs room matches 11 run fill 33 206 32 33 206 35 minecraft:podzol
execute if score #zs room matches 11 run fill 32 201 33 32 205 34 minecraft:dirt
execute if score #zs room matches 11 run fill 32 206 33 32 206 34 minecraft:podzol
execute if score #zs room matches 11 run fill 31 201 35 31 205 41 minecraft:dirt
execute if score #zs room matches 11 run fill 31 206 35 31 206 41 minecraft:podzol
execute if score #zs room matches 11 run fill 34 201 36 38 205 36 minecraft:dirt
execute if score #zs room matches 11 run fill 34 206 36 38 206 36 minecraft:podzol
execute if score #zs room matches 11 run fill 30 201 37 30 205 40 minecraft:dirt
execute if score #zs room matches 11 run fill 30 206 37 30 206 40 minecraft:podzol
execute if score #zs room matches 11 run fill 28 201 38 29 205 39 minecraft:dirt
execute if score #zs room matches 11 run fill 28 206 38 29 206 39 minecraft:podzol
execute if score #zs room matches 11 run fill 27 201 39 27 205 45 minecraft:dirt
execute if score #zs room matches 11 run fill 27 206 39 27 206 45 minecraft:podzol
execute if score #zs room matches 11 run fill 39 201 40 39 205 42 minecraft:dirt
execute if score #zs room matches 11 run fill 39 206 40 39 206 42 minecraft:podzol
execute if score #zs room matches 11 run fill 7 201 41 7 205 44 minecraft:dirt
execute if score #zs room matches 12 run fill 7 206 41 7 206 44 minecraft:podzol
execute if score #zs room matches 12 run fill 12 201 41 12 205 44 minecraft:dirt
execute if score #zs room matches 12 run fill 12 206 41 12 206 44 minecraft:podzol
execute if score #zs room matches 12 run fill 32 201 41 32 205 45 minecraft:dirt
execute if score #zs room matches 12 run fill 32 206 41 32 206 45 minecraft:podzol
execute if score #zs room matches 12 run fill 38 201 41 38 205 43 minecraft:dirt
execute if score #zs room matches 12 run fill 38 206 41 38 206 43 minecraft:podzol
execute if score #zs room matches 12 run fill 40 201 41 40 205 41 minecraft:dirt
execute if score #zs room matches 12 run fill 40 206 41 40 206 41 minecraft:podzol
execute if score #zs room matches 12 run fill 4 201 42 6 205 42 minecraft:dirt
execute if score #zs room matches 12 run fill 4 206 42 6 206 42 minecraft:podzol
execute if score #zs room matches 12 run fill 33 201 42 33 205 45 minecraft:dirt
execute if score #zs room matches 12 run fill 33 206 42 33 206 45 minecraft:podzol
execute if score #zs room matches 12 run fill 37 201 42 37 205 44 minecraft:dirt
execute if score #zs room matches 12 run fill 37 206 42 37 206 44 minecraft:podzol
execute if score #zs room matches 12 run fill 1 201 43 4 205 43 minecraft:dirt
execute if score #zs room matches 12 run fill 1 206 43 4 206 43 minecraft:podzol
execute if score #zs room matches 12 run fill 34 201 43 36 205 44 minecraft:dirt
execute if score #zs room matches 12 run fill 34 206 43 36 206 44 minecraft:podzol
execute if score #zs room matches 12 run fill 8 201 44 11 205 44 minecraft:dirt
execute if score #zs room matches 12 run fill 8 206 44 11 206 44 minecraft:podzol
execute if score #zs room matches 12 run fill 9 201 45 11 205 45 minecraft:dirt
execute if score #zs room matches 12 run fill 9 206 45 11 206 45 minecraft:podzol
execute if score #zs room matches 12 run fill 28 201 45 31 205 45 minecraft:dirt
execute if score #zs room matches 12 run fill 28 206 45 31 206 45 minecraft:podzol
execute if score #zs room matches 12 run fill 54 201 46 55 205 46 minecraft:dirt
execute if score #zs room matches 12 run fill 54 206 46 55 206 46 minecraft:podzol
execute if score #zs room matches 12 run fill 53 201 47 54 205 50 minecraft:dirt
execute if score #zs room matches 12 run fill 53 206 47 54 206 50 minecraft:podzol
execute if score #zs room matches 12 run fill 55 201 50 58 205 50 minecraft:dirt
execute if score #zs room matches 12 run fill 55 206 50 58 206 50 minecraft:podzol
execute if score #zs room matches 12 run fill 41 201 56 41 205 58 minecraft:dirt
execute if score #zs room matches 12 run fill 41 206 56 41 206 58 minecraft:podzol
execute if score #zs room matches 12 run fill 32 201 24 32 206 24 minecraft:dirt
execute if score #zs room matches 12 run fill 32 207 24 32 207 24 minecraft:podzol
execute if score #zs room matches 12 run fill 32 201 35 32 206 40 minecraft:dirt
execute if score #zs room matches 12 run fill 32 207 35 32 207 40 minecraft:podzol
execute if score #zs room matches 12 run fill 33 201 36 33 206 41 minecraft:dirt
execute if score #zs room matches 12 run fill 33 207 36 33 207 41 minecraft:podzol
execute if score #zs room matches 12 run fill 34 201 37 38 206 37 minecraft:dirt
execute if score #zs room matches 12 run fill 34 207 37 38 207 37 minecraft:podzol
execute if score #zs room matches 12 run fill 34 201 38 34 206 42 minecraft:dirt
execute if score #zs room matches 12 run fill 34 207 38 34 207 42 minecraft:podzol
execute if score #zs room matches 12 run fill 38 201 38 38 206 40 minecraft:dirt
execute if score #zs room matches 12 run fill 38 207 38 38 207 40 minecraft:podzol
execute if score #zs room matches 12 run fill 35 201 39 37 206 41 minecraft:dirt
execute if score #zs room matches 12 run fill 35 207 39 37 207 41 minecraft:podzol
execute if score #zs room matches 12 run fill 28 201 40 29 206 44 minecraft:dirt
execute if score #zs room matches 12 run fill 28 207 40 29 207 44 minecraft:podzol
execute if score #zs room matches 12 run fill 1 201 41 2 206 42 minecraft:dirt
execute if score #zs room matches 12 run fill 1 207 41 2 207 42 minecraft:podzol
execute if score #zs room matches 12 run fill 8 201 41 11 206 43 minecraft:dirt
execute if score #zs room matches 12 run fill 8 207 41 11 207 43 minecraft:podzol
execute if score #zs room matches 12 run fill 30 201 41 30 206 44 minecraft:dirt
execute if score #zs room matches 12 run fill 30 207 41 30 207 44 minecraft:podzol
execute if score #zs room matches 12 run fill 3 201 42 3 206 42 minecraft:dirt
execute if score #zs room matches 12 run fill 3 207 42 3 207 42 minecraft:podzol
execute if score #zs room matches 12 run fill 31 201 42 31 206 44 minecraft:dirt
execute if score #zs room matches 12 run fill 31 207 42 31 207 44 minecraft:podzol
execute if score #zs room matches 12 run fill 35 201 42 36 206 42 minecraft:dirt
execute if score #zs room matches 12 run fill 35 207 42 36 207 42 minecraft:podzol
execute if score #zs room matches 12 run fill 55 201 47 55 206 49 minecraft:dirt
execute if score #zs room matches 12 run fill 55 207 47 55 207 49 minecraft:podzol
execute if score #zs room matches 12 run fill 56 201 48 58 206 49 minecraft:dirt
execute if score #zs room matches 12 run fill 56 207 48 58 207 49 minecraft:podzol
execute if score #zs room matches 12 run fill 42 201 57 42 206 58 minecraft:dirt
execute if score #zs room matches 12 run fill 42 207 57 42 207 58 minecraft:podzol
execute if score #zs room matches 12 run fill 32 201 25 32 206 25 minecraft:mossy_cobblestone
execute if score #zs room matches 12 run fill 32 207 25 32 207 25 minecraft:podzol
execute if score #zs room matches 12 run fill 42 201 56 42 206 56 minecraft:mossy_cobblestone
execute if score #zs room matches 12 run fill 42 207 56 42 207 56 minecraft:podzol
execute if score #zs room matches 12 run fill 32 201 23 32 206 23 minecraft:stone
execute if score #zs room matches 12 run fill 32 207 23 32 207 23 minecraft:podzol
execute if score #zs room matches 12 run fill 35 201 38 37 207 38 minecraft:dirt
execute if score #zs room matches 12 run fill 35 208 38 37 208 38 minecraft:podzol
execute if score #zs room matches 12 run fill 43 201 57 43 207 58 minecraft:dirt
execute if score #zs room matches 12 run fill 43 208 57 43 208 58 minecraft:podzol
execute if score #zs room matches 13 run fill 30 201 24 31 207 27 minecraft:mossy_cobblestone
execute if score #zs room matches 13 run fill 30 208 24 31 208 27 minecraft:podzol
execute if score #zs room matches 13 run fill 24 201 26 26 207 28 minecraft:mossy_cobblestone
execute if score #zs room matches 13 run fill 24 208 26 26 208 28 minecraft:podzol
execute if score #zs room matches 13 run fill 43 201 56 43 207 56 minecraft:mossy_cobblestone
execute if score #zs room matches 13 run fill 43 208 56 43 208 56 minecraft:podzol
execute if score #zs room matches 13 run fill 24 201 23 31 207 23 minecraft:stone
execute if score #zs room matches 13 run fill 24 208 23 31 208 23 minecraft:podzol
execute if score #zs room matches 13 run fill 24 201 24 29 207 25 minecraft:stone
execute if score #zs room matches 13 run fill 24 208 24 29 208 25 minecraft:podzol
execute if score #zs room matches 13 run fill 27 201 26 29 207 28 minecraft:stone
execute if score #zs room matches 13 run fill 27 208 26 29 208 28 minecraft:podzol
execute if score #zs room matches 13 run fill 30 201 28 31 207 28 minecraft:stone
execute if score #zs room matches 13 run fill 30 208 28 31 208 28 minecraft:podzol
execute if score #zs room matches 13 run fill 45 201 55 47 208 57 minecraft:mossy_cobblestone
execute if score #zs room matches 13 run fill 45 209 55 47 209 57 minecraft:podzol
execute if score #zs room matches 13 run fill 44 201 56 44 208 57 minecraft:mossy_cobblestone
execute if score #zs room matches 13 run fill 44 209 56 44 209 57 minecraft:podzol
execute if score #zs room matches 13 run fill 44 201 55 44 208 55 minecraft:stone
execute if score #zs room matches 13 run fill 44 209 55 44 209 55 minecraft:podzol
execute if score #zs room matches 13 run fill 48 201 55 49 208 58 minecraft:stone
execute if score #zs room matches 13 run fill 48 209 55 49 209 58 minecraft:podzol
execute if score #zs room matches 13 run fill 44 201 58 47 208 58 minecraft:stone
execute if score #zs room matches 13 run fill 44 209 58 47 209 58 minecraft:podzol
execute if score #zs room matches 13 run fill 54 201 44 55 211 45 minecraft:stone
execute if score #zs room matches 13 run fill 54 212 44 55 212 45 minecraft:podzol
execute if score #zs room matches 13 run fill 56 201 43 56 212 43 minecraft:mossy_cobblestone
execute if score #zs room matches 13 run fill 56 213 43 56 213 43 minecraft:podzol
execute if score #zs room matches 13 run fill 3 201 41 6 212 41 minecraft:stone
execute if score #zs room matches 13 run fill 3 213 41 6 213 41 minecraft:podzol
execute if score #zs room matches 13 run fill 57 201 43 58 212 47 minecraft:stone
execute if score #zs room matches 13 run fill 57 213 43 58 213 47 minecraft:podzol
execute if score #zs room matches 13 run fill 56 201 44 56 212 47 minecraft:stone
execute if score #zs room matches 13 run fill 56 213 44 56 213 47 minecraft:podzol
execute if score #zs room matches 13 run fill 21 186 39 25 199 45 minecraft:stone
execute if score #zs room matches 14 run fill 14 186 40 18 199 46 minecraft:stone
execute if score #zs room matches 14 run fill 46 186 40 51 199 49 minecraft:stone
execute if score #zs room matches 15 run fill 21 186 47 25 199 51 minecraft:stone
execute if score #zs room matches 15 run fill 14 186 48 18 199 59 minecraft:stone
execute if score #zs room matches 16 run fill 21 186 53 25 199 59 minecraft:stone
execute if score #zs room matches 16 run fill 22 186 40 24 186 44 minecraft:moss_block
execute if score #zs room matches 16 run fill 22 187 40 24 188 44 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 16 run fill 22 189 40 24 206 44 minecraft:air
execute if score #zs room matches 17 run fill 15 186 41 17 186 45 minecraft:moss_block
execute if score #zs room matches 17 run fill 15 187 41 17 188 45 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 17 run fill 15 189 41 17 206 45 minecraft:air
execute if score #zs room matches 17 run fill 47 186 41 50 186 48 minecraft:moss_block
execute if score #zs room matches 17 run fill 47 187 41 50 188 48 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 17 run fill 47 189 41 50 206 48 minecraft:air
execute if score #zs room matches 17 run fill 22 186 48 24 186 50 minecraft:moss_block
execute if score #zs room matches 17 run fill 22 187 48 24 188 50 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 17 run fill 22 189 48 24 206 50 minecraft:air
execute if score #zs room matches 18 run fill 15 186 49 17 186 58 minecraft:moss_block
execute if score #zs room matches 18 run fill 15 187 49 17 188 58 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 18 run fill 15 189 49 17 206 58 minecraft:air
execute if score #zs room matches 18 run fill 22 186 54 24 186 58 minecraft:moss_block
execute if score #zs room matches 18 run fill 22 187 54 24 188 58 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 18 run fill 22 189 54 24 206 58 minecraft:air
execute if score #zs room matches 18 positioned 42 206 47 run function rlk:room/prop/f_bush_b
execute if score #zs room matches 18 positioned 32 207 43 run function rlk:room/prop/f_log_x
execute if score #zs room matches 18 positioned 40 206 46 run function rlk:room/prop/f_stump
execute if score #zs room matches 18 positioned 31 207 36 run function rlk:room/prop/f_log_z
execute if score #zs room matches 18 positioned 21 206 42 run function rlk:room/prop/f_log_z
execute if score #zs room matches 18 positioned 33 208 40 run function rlk:room/prop/f_stump
execute if score #zs room matches 18 positioned 25 206 41 run function rlk:room/prop/f_log_z
execute if score #zs room matches 18 positioned 17 206 53 run function rlk:room/prop/f_flower
execute if score #zs room matches 18 positioned 43 206 50 run function rlk:room/prop/f_grass
execute if score #zs room matches 18 positioned 24 206 38 run function rlk:room/prop/f_flower
execute if score #zs room matches 18 positioned 5 206 50 run function rlk:room/prop/f_moss
execute if score #zs room matches 18 positioned 15 206 42 run function rlk:room/prop/f_grass
execute if score #zs room matches 18 positioned 35 206 26 run function rlk:room/prop/f_grass
execute if score #zs room matches 18 positioned 27 209 27 run function rlk:room/prop/f_petal
execute if score #zs room matches 18 positioned 38 206 34 run function rlk:room/prop/f_grass
execute if score #zs room matches 18 positioned 22 206 35 run function rlk:room/prop/f_grass
execute if score #zs room matches 18 positioned 47 206 48 run function rlk:room/prop/f_flower
execute if score #zs room matches 18 positioned 51 206 42 run function rlk:room/prop/f_flower
execute if score #zs room matches 18 positioned 2 206 45 run function rlk:room/prop/f_grass
execute if score #zs room matches 18 positioned 58 208 48 run function rlk:room/prop/f_grass
execute if score #zs room matches 18 positioned 44 206 42 run function rlk:room/prop/f_flower
execute if score #zs room matches 18 positioned 49 206 47 run function rlk:room/prop/f_grass
execute if score #zs room matches 18 positioned 16 206 44 run function rlk:room/prop/f_petal
execute if score #zs room matches 18 positioned 26 206 35 run function rlk:room/prop/f_grass
execute if score #zs room matches 18 positioned 21 206 41 run function rlk:room/prop/f_petal
execute if score #zs room matches 18 positioned 31 209 23 run function rlk:room/prop/f_grass
execute if score #zs room matches 18 positioned 27 207 43 run function rlk:room/prop/f_grass
execute if score #zs room matches 18 positioned 40 206 43 run function rlk:room/prop/f_flower
execute if score #zs room matches 19 positioned 23 206 31 run function rlk:room/prop/f_tree_a
execute if score #zs room matches 19 positioned 39 206 50 run function rlk:room/prop/f_tree_b
return 19
