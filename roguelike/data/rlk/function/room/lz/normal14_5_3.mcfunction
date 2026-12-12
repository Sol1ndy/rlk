# 구역 건설 (normal14_5, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -20 39 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -19 39 208 -1 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -19 39 209 -1 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 19 39 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 0 39 208 18 minecraft:air
execute if score #zs room matches 2 run fill 21 209 0 39 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 40 200 -20 59 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 -20 59 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -20 58 209 -20 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -19 58 208 -1 minecraft:air
execute if score #zs room matches 3 run fill 40 209 -19 58 209 -1 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 0 59 200 19 minecraft:podzol
execute if score #zs room matches 4 run fill 59 201 0 59 209 19 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 19 58 209 19 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 0 58 208 18 minecraft:air
execute if score #zs room matches 4 run fill 40 209 0 58 209 18 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 22 200 7 26 200 9 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 49 200 -15 52 200 -13 minecraft:moss_block
execute if score #zs room matches 5 run fill 26 200 -19 28 200 -17 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 23 200 13 25 200 16 minecraft:moss_block
execute if score #zs room matches 5 run fill 48 200 12 49 200 15 minecraft:moss_block
execute if score #zs room matches 5 run fill 53 200 17 55 200 18 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 20 209 -18 20 210 -14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 210 -3 20 210 -2 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 210 -10 20 210 -5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 210 -18 20 210 -17 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 205 -11 20 205 -7 minecraft:andesite
execute if score #zs room matches 5 run fill 20 203 -8 20 206 -7 minecraft:cobblestone
execute if score #zs room matches 5 run fill 32 208 -20 34 210 -20 minecraft:cobblestone
execute if score #zs room matches 5 run fill 35 209 -20 35 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 29 206 -20 33 206 -20 minecraft:moss_block
execute if score #zs room matches 5 run fill 30 205 -20 30 205 -20 minecraft:moss_block
execute if score #zs room matches 5 run fill 32 209 -20 36 209 -20 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 203 7 20 205 9 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 208 9 20 210 14 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 202 11 20 202 16 minecraft:andesite
execute if score #zs room matches 5 run fill 20 203 15 20 205 19 minecraft:moss_block
execute if score #zs room matches 5 run fill 29 210 19 33 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 23 208 19 23 209 19 minecraft:andesite
execute if score #zs room matches 5 run fill 38 207 19 38 209 19 minecraft:cobblestone
execute if score #zs room matches 5 run fill 59 210 -10 59 210 -9 minecraft:andesite
execute if score #zs room matches 5 run fill 59 209 -6 59 210 -5 minecraft:cobblestone
execute if score #zs room matches 5 run fill 59 209 -19 59 210 -14 minecraft:granite
execute if score #zs room matches 5 run fill 59 210 -12 59 210 -7 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 205 -14 59 205 -14 minecraft:andesite
execute if score #zs room matches 5 run fill 44 208 -20 46 210 -20 minecraft:moss_block
execute if score #zs room matches 5 run fill 59 204 -20 59 207 -20 minecraft:andesite
execute if score #zs room matches 5 run fill 48 210 -20 49 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 48 201 -20 53 202 -20 minecraft:andesite
execute if score #zs room matches 5 run fill 59 202 0 59 203 1 minecraft:andesite
execute if score #zs room matches 5 run fill 59 204 11 59 205 13 minecraft:andesite
execute if score #zs room matches 5 run fill 59 208 0 59 209 1 minecraft:tuff
execute if score #zs room matches 5 run fill 59 207 12 59 207 14 minecraft:cobblestone
execute if score #zs room matches 5 run fill 59 202 9 59 203 13 minecraft:moss_block
execute if score #zs room matches 5 run fill 50 209 19 50 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 52 210 19 55 210 19 minecraft:andesite
execute if score #zs room matches 5 run fill 47 210 19 47 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 58 206 19 59 206 19 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -20 39 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -19 39 210 -1 minecraft:air
execute if score #zs room matches 5 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 19 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 0 39 210 18 minecraft:air
execute if score #zs room matches 5 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -20 58 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -19 58 210 -1 minecraft:air
execute if score #zs room matches 5 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 19 58 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 0 58 210 18 minecraft:air
execute if score #zs room matches 5 run fill 37 201 -19 37 201 -17 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -18 36 201 -18 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -18 39 201 -17 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 -18 41 201 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -17 35 201 -17 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 -17 40 201 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 -17 42 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -16 33 201 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 39 201 -16 39 201 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -15 32 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -14 30 201 -12 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -13 31 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 -13 55 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -12 32 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill 43 201 -12 47 201 -12 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -11 48 201 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -10 33 201 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -10 47 201 -8 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 -9 35 201 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -8 37 201 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 -8 45 201 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -7 38 201 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 44 201 -7 44 201 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -7 46 201 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -6 32 201 -4 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -5 31 201 1 minecraft:podzol
execute if score #zs room matches 5 run fill 39 201 -5 43 201 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -4 30 201 0 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -4 35 201 3 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 0 32 201 2 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 1 33 201 3 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 2 34 201 3 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 3 50 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill 57 201 4 58 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 7 30 201 9 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 7 51 201 11 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 8 53 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 9 52 201 11 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 11 31 201 11 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 11 56 201 11 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 12 29 201 12 minecraft:podzol
execute if score #zs room matches 5 run fill 57 201 12 57 201 16 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 13 28 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 13 35 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 14 27 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 14 35 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill 58 201 15 58 201 16 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 17 28 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 17 34 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 18 29 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 18 33 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill 55 201 -12 55 201 -12 minecraft:andesite
execute if score #zs room matches 5 run fill 55 202 -12 55 202 -12 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 3 51 201 3 minecraft:andesite
execute if score #zs room matches 5 run fill 51 202 3 51 202 3 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -17 36 201 -9 minecraft:dirt
execute if score #zs room matches 5 run fill 36 202 -17 36 202 -9 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 -16 35 201 -10 minecraft:dirt
execute if score #zs room matches 5 run fill 34 202 -16 35 202 -10 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 -16 38 201 -9 minecraft:dirt
execute if score #zs room matches 5 run fill 37 202 -16 38 202 -9 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -15 33 201 -11 minecraft:dirt
execute if score #zs room matches 5 run fill 33 202 -15 33 202 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 39 201 -15 41 201 -6 minecraft:dirt
execute if score #zs room matches 5 run fill 39 202 -15 41 202 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -13 32 201 -13 minecraft:dirt
execute if score #zs room matches 5 run fill 32 202 -13 32 202 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 -12 42 201 -6 minecraft:dirt
execute if score #zs room matches 5 run fill 42 202 -12 42 202 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 -12 54 201 -12 minecraft:dirt
execute if score #zs room matches 5 run fill 54 202 -12 54 202 -12 minecraft:podzol
execute if score #zs room matches 5 run fill 43 201 -11 45 201 -9 minecraft:dirt
execute if score #zs room matches 5 run fill 43 202 -11 45 202 -9 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -8 38 201 -8 minecraft:dirt
execute if score #zs room matches 5 run fill 38 202 -8 38 202 -8 minecraft:podzol
execute if score #zs room matches 5 run fill 43 201 -8 44 201 -8 minecraft:dirt
execute if score #zs room matches 5 run fill 43 202 -8 44 202 -8 minecraft:podzol
execute if score #zs room matches 5 run fill 43 201 -7 43 201 -6 minecraft:dirt
execute if score #zs room matches 5 run fill 43 202 -7 43 202 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 -5 35 201 -5 minecraft:dirt
execute if score #zs room matches 5 run fill 34 202 -5 35 202 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -4 34 201 0 minecraft:dirt
execute if score #zs room matches 5 run fill 33 202 -4 34 202 0 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -3 32 201 -1 minecraft:dirt
execute if score #zs room matches 5 run fill 32 202 -3 32 202 -1 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 1 34 201 1 minecraft:dirt
execute if score #zs room matches 5 run fill 34 202 1 34 202 1 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 4 51 201 4 minecraft:dirt
execute if score #zs room matches 5 run fill 51 202 4 51 202 4 minecraft:podzol
execute if score #zs room matches 5 run fill 57 201 6 58 201 11 minecraft:dirt
execute if score #zs room matches 5 run fill 57 202 6 58 202 11 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 8 31 201 8 minecraft:dirt
execute if score #zs room matches 5 run fill 31 202 8 31 202 8 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 8 56 201 10 minecraft:dirt
execute if score #zs room matches 6 run fill 54 202 8 56 202 10 minecraft:podzol
execute if score #zs room matches 6 run fill 53 201 9 53 201 10 minecraft:dirt
execute if score #zs room matches 6 run fill 53 202 9 53 202 10 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 12 31 201 13 minecraft:dirt
execute if score #zs room matches 6 run fill 30 202 12 31 202 13 minecraft:podzol
execute if score #zs room matches 6 run fill 58 201 12 58 201 14 minecraft:dirt
execute if score #zs room matches 6 run fill 58 202 12 58 202 14 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 13 29 201 13 minecraft:dirt
execute if score #zs room matches 6 run fill 29 202 13 29 202 13 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 13 33 201 17 minecraft:dirt
execute if score #zs room matches 6 run fill 32 202 13 33 202 17 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 14 28 201 16 minecraft:dirt
execute if score #zs room matches 6 run fill 28 202 14 28 202 16 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 14 31 201 18 minecraft:dirt
execute if score #zs room matches 6 run fill 31 202 14 31 202 18 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 14 34 201 16 minecraft:dirt
execute if score #zs room matches 6 run fill 34 202 14 34 202 16 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 16 30 201 17 minecraft:dirt
execute if score #zs room matches 6 run fill 29 202 16 30 202 17 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 18 30 201 18 minecraft:dirt
execute if score #zs room matches 6 run fill 30 202 18 30 202 18 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 18 32 201 18 minecraft:dirt
execute if score #zs room matches 6 run fill 32 202 18 32 202 18 minecraft:podzol
execute if score #zs room matches 6 run fill 53 201 -12 53 201 -12 minecraft:stone
execute if score #zs room matches 6 run fill 53 202 -12 53 202 -12 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 5 51 201 5 minecraft:stone
execute if score #zs room matches 6 run fill 51 202 5 51 202 5 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 7 31 201 7 minecraft:stone
execute if score #zs room matches 6 run fill 31 202 7 31 202 7 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 9 31 201 9 minecraft:stone
execute if score #zs room matches 6 run fill 31 202 9 31 202 9 minecraft:podzol
execute if score #zs room matches 6 run fill 55 201 -11 55 202 -11 minecraft:andesite
execute if score #zs room matches 6 run fill 55 203 -11 55 203 -11 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 2 56 202 3 minecraft:andesite
execute if score #zs room matches 6 run fill 52 203 2 56 203 3 minecraft:podzol
execute if score #zs room matches 6 run fill 54 201 4 56 202 5 minecraft:andesite
execute if score #zs room matches 6 run fill 54 203 4 56 203 5 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 7 38 202 7 minecraft:andesite
execute if score #zs room matches 6 run fill 33 203 7 38 203 7 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 10 32 202 12 minecraft:andesite
execute if score #zs room matches 6 run fill 32 203 10 32 203 12 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 12 38 202 12 minecraft:andesite
execute if score #zs room matches 6 run fill 36 203 12 38 203 12 minecraft:podzol
execute if score #zs room matches 6 run fill 54 201 -11 54 202 -11 minecraft:dirt
execute if score #zs room matches 6 run fill 54 203 -11 54 203 -11 minecraft:podzol
execute if score #zs room matches 6 run fill 53 201 -11 53 202 -11 minecraft:stone
execute if score #zs room matches 6 run fill 53 203 -11 53 203 -11 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 4 53 202 7 minecraft:stone
execute if score #zs room matches 6 run fill 52 203 4 53 203 7 minecraft:podzol
execute if score #zs room matches 6 run fill 54 201 6 56 202 7 minecraft:stone
execute if score #zs room matches 6 run fill 54 203 6 56 203 7 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 7 32 202 9 minecraft:stone
execute if score #zs room matches 6 run fill 32 203 7 32 203 9 minecraft:podzol
execute if score #zs room matches 6 run fill 39 201 7 39 202 12 minecraft:stone
execute if score #zs room matches 6 run fill 39 203 7 39 203 12 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 8 38 202 11 minecraft:stone
execute if score #zs room matches 6 run fill 33 203 8 38 203 11 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 12 35 202 12 minecraft:stone
execute if score #zs room matches 6 run fill 33 203 12 35 203 12 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 -6 53 203 -6 minecraft:andesite
execute if score #zs room matches 6 run fill 52 204 -6 53 204 -6 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 -10 56 203 -7 minecraft:stone
execute if score #zs room matches 6 run fill 52 204 -10 56 204 -7 minecraft:podzol
execute if score #zs room matches 6 run fill 54 201 -6 56 203 -6 minecraft:stone
execute if score #zs room matches 6 run fill 54 204 -6 56 204 -6 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -16 27 207 -15 minecraft:andesite
execute if score #zs room matches 6 run fill 27 208 -16 27 208 -15 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 -15 28 207 -15 minecraft:andesite
execute if score #zs room matches 6 run fill 28 208 -15 28 208 -15 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 14 29 207 15 minecraft:andesite
execute if score #zs room matches 6 run fill 29 208 14 29 208 15 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 -19 36 207 -19 minecraft:stone
execute if score #zs room matches 6 run fill 34 208 -19 36 208 -19 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 -15 26 207 -15 minecraft:stone
execute if score #zs room matches 6 run fill 26 208 -15 26 208 -15 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -14 27 207 -14 minecraft:stone
execute if score #zs room matches 6 run fill 27 208 -14 27 208 -14 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 14 30 207 15 minecraft:stone
execute if score #zs room matches 6 run fill 30 208 14 30 208 15 minecraft:podzol
execute if score #zs room matches 6 positioned 48 201 2 run function rlk:room/prop/p_hay
execute if score #zs room matches 6 positioned 33 204 12 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 6 positioned 25 201 -19 run function rlk:room/prop/p_boulder
execute if score #zs room matches 6 positioned 48 201 -4 run function rlk:room/prop/p_shrub_tree
execute if score #zs room matches 6 positioned 46 201 -13 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 6 positioned 31 201 6 run function rlk:room/prop/p_fence_x
execute if score #zs room matches 6 positioned 53 201 -2 run function rlk:room/prop/p_shrub_tree
execute if score #zs room matches 6 positioned 50 201 17 run function rlk:room/prop/p_boulder
execute if score #zs room matches 6 positioned 57 201 -8 run function rlk:room/prop/p_boulder
execute if score #zs room matches 6 positioned 44 201 -16 run function rlk:room/prop/p_boulder
execute if score #zs room matches 6 positioned 55 201 -1 run function rlk:room/prop/p_crates
execute if score #zs room matches 6 positioned 21 201 0 run function rlk:room/prop/p_boulder
execute if score #zs room matches 6 positioned 33 202 -9 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 6 positioned 28 201 7 run function rlk:room/prop/p_crates
execute if score #zs room matches 6 positioned 24 201 -6 run function rlk:room/prop/p_fence_z
execute if score #zs room matches 6 positioned 47 201 6 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 6 positioned 52 201 -19 run function rlk:room/prop/p_litter
execute if score #zs room matches 6 positioned 53 201 -5 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 49 201 -14 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 44 201 0 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 57 201 -13 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 6 positioned 41 201 2 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 32 201 -8 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 6 positioned 31 202 -16 run function rlk:room/prop/p_litter
execute if score #zs room matches 6 positioned 31 202 -5 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned 48 201 0 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 50 202 4 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 45 202 -6 run function rlk:room/prop/p_litter
execute if score #zs room matches 6 positioned 51 201 18 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 6 positioned 41 201 5 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned 26 201 7 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned 44 201 17 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned 56 201 12 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 25 201 -15 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned 45 202 -12 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 28 201 4 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 35 204 12 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 49 201 10 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 6 positioned 53 204 -11 run function rlk:room/prop/p_litter
execute if score #zs room matches 6 positioned 58 203 8 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 39 201 -3 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned 40 201 11 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 51 201 15 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 run setblock 26 209 -15 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 27 209 -14 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 28 209 -15 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 29 209 15 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 30 209 14 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 30 209 15 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 35 209 -19 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 positioned 44 201 12 run function rlk:room/prop/p_oak
execute if score #zs room matches 7 positioned 49 201 13 run function rlk:room/prop/p_oak
execute if score #zs room matches 7 positioned 40 203 -9 run function rlk:room/prop/p_birch
return 7
