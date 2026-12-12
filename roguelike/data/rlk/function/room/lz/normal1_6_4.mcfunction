# 구역 건설 (normal1_6, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 40 -1 200 59 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 40 -20 210 59 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 40 -1 210 40 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 59 -1 210 59 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 41 -1 209 58 minecraft:air
execute if score #zs room matches 1 run fill -19 210 41 -1 210 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 40 19 200 59 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 40 19 210 40 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 59 19 210 59 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 41 19 209 58 minecraft:air
execute if score #zs room matches 2 run fill 0 210 41 19 210 58 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 3 run fill 20 201 20 20 210 39 minecraft:stone
execute if score #zs room matches 3 run fill 39 201 20 39 210 39 minecraft:stone
execute if score #zs room matches 3 run fill 21 201 20 38 210 20 minecraft:stone
execute if score #zs room matches 4 run fill 21 201 21 38 209 39 minecraft:air
execute if score #zs room matches 4 run fill 21 210 21 38 210 39 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 20 200 40 39 200 59 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 40 39 210 59 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 59 38 210 59 minecraft:stone
execute if score #zs room matches 5 run fill 20 201 40 38 209 58 minecraft:air
execute if score #zs room matches 5 run fill 20 210 40 38 210 58 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 26 201 23 27 201 24 minecraft:gravel
execute if score #zs room matches 5 run fill -9 201 57 -8 201 58 minecraft:gravel
execute if score #zs room matches 5 run fill -7 201 48 -6 201 51 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 25 201 22 27 201 25 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 0 201 48 4 201 50 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -13 201 54 -10 201 56 minecraft:moss_block
execute if score #zs room matches 5 run fill -8 201 48 -7 201 49 minecraft:gravel
execute if score #zs room matches 5 run fill -5 201 53 -4 201 55 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 1 201 53 2 201 55 minecraft:moss_block
execute if score #zs room matches 5 run fill 10 201 49 13 201 52 minecraft:moss_block
execute if score #zs room matches 5 run fill -20 211 44 -20 211 49 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 206 46 -20 206 50 minecraft:tuff
execute if score #zs room matches 5 run fill -20 211 52 -20 211 53 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 201 48 -20 211 48 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -20 211 40 -19 211 40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -6 207 40 -5 209 40 minecraft:calcite
execute if score #zs room matches 5 run fill -14 201 40 -14 211 40 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -18 207 40 -15 208 40 minecraft:tuff
execute if score #zs room matches 5 run fill -9 210 40 -8 211 40 minecraft:cobblestone
execute if score #zs room matches 5 run fill -16 201 40 -16 211 40 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -16 205 59 -16 207 59 minecraft:cobblestone
execute if score #zs room matches 5 run fill -11 205 59 -8 207 59 minecraft:calcite
execute if score #zs room matches 5 run fill -10 201 59 -6 202 59 minecraft:andesite
execute if score #zs room matches 5 run fill -3 207 59 -3 208 59 minecraft:tuff
execute if score #zs room matches 5 run fill 15 203 40 18 206 40 minecraft:andesite
execute if score #zs room matches 5 run fill 13 201 40 13 211 40 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 15 208 40 17 209 40 minecraft:andesite
execute if score #zs room matches 5 run fill 19 201 40 19 211 40 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 17 201 40 17 211 40 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 14 202 59 18 202 59 minecraft:calcite
execute if score #zs room matches 5 run fill 9 210 59 10 210 59 minecraft:moss_block
execute if score #zs room matches 5 run fill 3 201 59 3 211 59 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 20 202 34 20 202 38 minecraft:calcite
execute if score #zs room matches 5 run fill 20 202 31 20 203 34 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 201 35 20 204 39 minecraft:tuff
execute if score #zs room matches 5 run fill 39 202 35 39 204 37 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 210 36 39 211 38 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 211 26 39 211 30 minecraft:andesite
execute if score #zs room matches 5 run fill 39 203 27 39 206 29 minecraft:andesite
execute if score #zs room matches 5 run fill 21 210 20 22 211 20 minecraft:calcite
execute if score #zs room matches 5 run fill 27 204 20 30 205 20 minecraft:calcite
execute if score #zs room matches 5 run fill 21 210 20 21 211 20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 33 201 20 33 211 20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 29 206 20 32 208 20 minecraft:tuff
execute if score #zs room matches 5 run fill 39 203 58 39 203 58 minecraft:tuff
execute if score #zs room matches 5 run fill 39 202 53 39 204 58 minecraft:andesite
execute if score #zs room matches 5 run fill 39 201 43 39 211 43 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 39 210 57 39 211 58 minecraft:andesite
execute if score #zs room matches 5 run fill 39 211 43 39 211 45 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 211 45 39 211 50 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 24 201 59 28 204 59 minecraft:moss_block
execute if score #zs room matches 5 run fill 21 209 59 24 211 59 minecraft:tuff
execute if score #zs room matches 5 run fill 21 208 59 23 211 59 minecraft:calcite
execute if score #zs room matches 5 run fill 34 207 59 37 208 59 minecraft:cobblestone
execute if score #zs room matches 5 run fill 25 211 59 26 211 59 minecraft:andesite
execute if score #zs room matches 5 run fill -20 211 40 -20 211 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 211 40 -1 211 40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 211 59 -1 211 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 211 41 -1 211 58 minecraft:air
execute if score #zs room matches 5 run fill 0 211 40 19 211 40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 211 59 19 211 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 211 41 19 211 58 minecraft:air
execute if score #zs room matches 5 run fill 20 211 20 20 211 39 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 39 211 20 39 211 39 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 21 211 20 38 211 20 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 21 211 21 38 211 39 minecraft:air
execute if score #zs room matches 6 run fill 39 211 40 39 211 59 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 20 211 59 38 211 59 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 20 211 40 38 211 58 minecraft:air
execute if score #zs room matches 6 run fill 24 201 21 38 201 25 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 26 38 201 26 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 27 28 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 27 38 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 29 27 201 30 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 29 30 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 30 38 201 30 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 31 26 201 32 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 31 38 201 46 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 32 24 201 34 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 32 33 201 47 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 35 22 201 35 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 37 31 201 37 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 38 31 201 58 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 41 -5 201 45 minecraft:podzol
execute if score #zs room matches 6 run fill -2 201 41 3 201 41 minecraft:podzol
execute if score #zs room matches 6 run fill 16 201 41 19 201 42 minecraft:podzol
execute if score #zs room matches 6 run fill -1 201 42 3 201 42 minecraft:podzol
execute if score #zs room matches 6 run fill 0 201 43 3 201 58 minecraft:podzol
execute if score #zs room matches 6 run fill 17 201 43 20 201 58 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 43 30 201 58 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 45 22 201 58 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 45 29 201 57 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 46 -7 201 46 minecraft:podzol
execute if score #zs room matches 6 run fill -1 201 46 -1 201 58 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 46 4 201 58 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 46 14 201 58 minecraft:podzol
execute if score #zs room matches 6 run fill 16 201 46 16 201 58 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 46 27 201 57 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 47 -12 201 50 minecraft:podzol
execute if score #zs room matches 6 run fill -9 201 47 -6 201 58 minecraft:podzol
execute if score #zs room matches 6 run fill -2 201 47 -2 201 58 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 47 5 201 58 minecraft:podzol
execute if score #zs room matches 6 run fill 15 201 47 15 201 58 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 47 38 201 47 minecraft:podzol
execute if score #zs room matches 6 run fill -5 201 48 -3 201 58 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 48 32 201 54 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 48 38 201 50 minecraft:podzol
execute if score #zs room matches 6 run fill -11 201 49 -10 201 58 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 49 33 201 52 minecraft:podzol
execute if score #zs room matches 7 run fill 35 201 49 35 201 51 minecraft:podzol
execute if score #zs room matches 7 run fill 34 201 50 34 201 51 minecraft:podzol
execute if score #zs room matches 7 run fill -13 201 51 -12 201 58 minecraft:podzol
execute if score #zs room matches 7 run fill -16 201 56 -14 201 58 minecraft:podzol
execute if score #zs room matches 7 run fill 23 201 58 23 201 58 minecraft:podzol
execute if score #zs room matches 7 run fill 29 201 58 29 201 58 minecraft:podzol
execute if score #zs room matches 7 run fill 32 201 58 32 201 58 minecraft:podzol
execute if score #zs room matches 7 run fill 21 201 21 23 201 22 minecraft:dirt
execute if score #zs room matches 7 run fill 21 202 21 23 202 22 minecraft:podzol
execute if score #zs room matches 7 run fill 23 201 23 23 201 25 minecraft:dirt
execute if score #zs room matches 7 run fill 23 202 23 23 202 25 minecraft:podzol
execute if score #zs room matches 7 run fill 24 201 26 27 201 26 minecraft:dirt
execute if score #zs room matches 7 run fill 24 202 26 27 202 26 minecraft:podzol
execute if score #zs room matches 7 run fill 26 201 27 27 201 28 minecraft:dirt
execute if score #zs room matches 7 run fill 26 202 27 27 202 28 minecraft:podzol
execute if score #zs room matches 7 run fill 25 201 29 26 201 30 minecraft:dirt
execute if score #zs room matches 7 run fill 25 202 29 26 202 30 minecraft:podzol
execute if score #zs room matches 7 run fill 21 201 30 24 201 31 minecraft:dirt
execute if score #zs room matches 7 run fill 21 202 30 24 202 31 minecraft:podzol
execute if score #zs room matches 7 run fill 28 201 30 32 201 30 minecraft:dirt
execute if score #zs room matches 7 run fill 28 202 30 32 202 30 minecraft:podzol
execute if score #zs room matches 7 run fill 27 201 31 27 201 32 minecraft:dirt
execute if score #zs room matches 7 run fill 27 202 31 27 202 32 minecraft:podzol
execute if score #zs room matches 7 run fill 32 201 31 33 201 31 minecraft:dirt
execute if score #zs room matches 7 run fill 32 202 31 33 202 31 minecraft:podzol
execute if score #zs room matches 7 run fill 31 201 32 31 201 36 minecraft:dirt
execute if score #zs room matches 7 run fill 31 202 32 31 202 36 minecraft:podzol
execute if score #zs room matches 7 run fill 23 201 35 24 201 36 minecraft:dirt
execute if score #zs room matches 7 run fill 23 202 35 24 202 36 minecraft:podzol
execute if score #zs room matches 7 run fill 21 201 36 22 201 37 minecraft:dirt
execute if score #zs room matches 7 run fill 21 202 36 22 202 37 minecraft:podzol
execute if score #zs room matches 7 run fill 21 201 38 21 201 44 minecraft:dirt
execute if score #zs room matches 7 run fill 21 202 38 21 202 44 minecraft:podzol
execute if score #zs room matches 7 run fill 30 201 38 30 201 42 minecraft:dirt
execute if score #zs room matches 7 run fill 30 202 38 30 202 42 minecraft:podzol
execute if score #zs room matches 7 run fill 20 201 40 20 201 42 minecraft:dirt
execute if score #zs room matches 7 run fill 20 202 40 20 202 42 minecraft:podzol
execute if score #zs room matches 7 run fill 29 201 40 29 201 44 minecraft:dirt
execute if score #zs room matches 7 run fill 29 202 40 29 202 44 minecraft:podzol
execute if score #zs room matches 7 run fill -4 201 41 -3 201 47 minecraft:dirt
execute if score #zs room matches 7 run fill -4 202 41 -3 202 47 minecraft:podzol
execute if score #zs room matches 7 run fill 4 201 41 4 201 45 minecraft:dirt
execute if score #zs room matches 7 run fill 4 202 41 4 202 45 minecraft:podzol
execute if score #zs room matches 7 run fill 14 201 41 15 201 42 minecraft:dirt
execute if score #zs room matches 7 run fill 14 202 41 15 202 42 minecraft:podzol
execute if score #zs room matches 7 run fill -2 201 42 -2 201 46 minecraft:dirt
execute if score #zs room matches 7 run fill -2 202 42 -2 202 46 minecraft:podzol
execute if score #zs room matches 7 run fill -1 201 43 -1 201 45 minecraft:dirt
execute if score #zs room matches 7 run fill -1 202 43 -1 202 45 minecraft:podzol
execute if score #zs room matches 7 run fill 15 201 43 16 201 45 minecraft:dirt
execute if score #zs room matches 7 run fill 15 202 43 16 202 45 minecraft:podzol
execute if score #zs room matches 7 run fill 22 201 43 22 201 44 minecraft:dirt
execute if score #zs room matches 7 run fill 22 202 43 22 202 44 minecraft:podzol
execute if score #zs room matches 7 run fill 28 201 43 28 201 44 minecraft:dirt
execute if score #zs room matches 7 run fill 28 202 43 28 202 44 minecraft:podzol
execute if score #zs room matches 7 run fill 23 201 44 27 201 45 minecraft:dirt
execute if score #zs room matches 7 run fill 23 202 44 27 202 45 minecraft:podzol
execute if score #zs room matches 7 run fill 5 201 45 14 201 45 minecraft:dirt
execute if score #zs room matches 7 run fill 5 202 45 14 202 45 minecraft:podzol
execute if score #zs room matches 7 run fill -6 201 46 -5 201 46 minecraft:dirt
execute if score #zs room matches 7 run fill -6 202 46 -5 202 46 minecraft:podzol
execute if score #zs room matches 7 run fill 5 201 46 5 201 46 minecraft:dirt
execute if score #zs room matches 7 run fill 5 202 46 5 202 46 minecraft:podzol
execute if score #zs room matches 7 run fill 15 201 46 15 201 46 minecraft:dirt
execute if score #zs room matches 7 run fill 15 202 46 15 202 46 minecraft:podzol
execute if score #zs room matches 7 run fill -5 201 47 -5 201 47 minecraft:dirt
execute if score #zs room matches 7 run fill -5 202 47 -5 202 47 minecraft:podzol
execute if score #zs room matches 7 run fill 36 201 51 38 201 52 minecraft:dirt
execute if score #zs room matches 7 run fill 36 202 51 38 202 52 minecraft:podzol
execute if score #zs room matches 7 run fill 34 201 52 35 201 53 minecraft:dirt
execute if score #zs room matches 7 run fill 34 202 52 35 202 53 minecraft:podzol
execute if score #zs room matches 7 run fill 33 201 53 33 201 58 minecraft:dirt
execute if score #zs room matches 7 run fill 33 202 53 33 202 58 minecraft:podzol
execute if score #zs room matches 7 run fill 34 201 54 34 201 54 minecraft:dirt
execute if score #zs room matches 7 run fill 34 202 54 34 202 54 minecraft:podzol
execute if score #zs room matches 7 run fill 32 201 55 32 201 57 minecraft:dirt
execute if score #zs room matches 7 run fill 32 202 55 32 202 57 minecraft:podzol
execute if score #zs room matches 7 run fill -19 201 58 -17 201 58 minecraft:dirt
execute if score #zs room matches 7 run fill -19 202 58 -17 202 58 minecraft:podzol
execute if score #zs room matches 7 run fill 34 201 58 34 201 58 minecraft:dirt
execute if score #zs room matches 7 run fill 34 202 58 34 202 58 minecraft:podzol
execute if score #zs room matches 7 run fill 21 201 23 22 202 29 minecraft:dirt
execute if score #zs room matches 7 run fill 21 203 23 22 203 29 minecraft:podzol
execute if score #zs room matches 7 run fill 23 201 26 23 202 29 minecraft:dirt
execute if score #zs room matches 7 run fill 23 203 26 23 203 29 minecraft:podzol
execute if score #zs room matches 7 run fill 24 201 27 25 202 28 minecraft:dirt
execute if score #zs room matches 7 run fill 24 203 27 25 203 28 minecraft:podzol
execute if score #zs room matches 7 run fill 24 201 29 24 202 29 minecraft:dirt
execute if score #zs room matches 7 run fill 24 203 29 24 203 29 minecraft:podzol
execute if score #zs room matches 7 run fill 28 201 31 31 202 31 minecraft:dirt
execute if score #zs room matches 7 run fill 28 203 31 31 203 31 minecraft:podzol
execute if score #zs room matches 7 run fill 28 201 32 28 202 32 minecraft:dirt
execute if score #zs room matches 7 run fill 28 203 32 28 203 32 minecraft:podzol
execute if score #zs room matches 7 run fill 30 201 32 30 202 35 minecraft:dirt
execute if score #zs room matches 7 run fill 30 203 32 30 203 35 minecraft:podzol
execute if score #zs room matches 7 run fill 23 201 37 24 202 43 minecraft:dirt
execute if score #zs room matches 7 run fill 23 203 37 24 203 43 minecraft:podzol
execute if score #zs room matches 7 run fill 22 201 38 22 202 42 minecraft:dirt
execute if score #zs room matches 7 run fill 22 203 38 22 203 42 minecraft:podzol
execute if score #zs room matches 7 run fill 25 201 40 28 202 42 minecraft:dirt
execute if score #zs room matches 7 run fill 25 203 40 28 203 42 minecraft:podzol
execute if score #zs room matches 7 run fill 5 201 41 6 202 41 minecraft:dirt
execute if score #zs room matches 7 run fill 5 203 41 6 203 41 minecraft:podzol
execute if score #zs room matches 7 run fill 5 201 42 5 202 44 minecraft:dirt
execute if score #zs room matches 7 run fill 5 203 42 5 203 44 minecraft:podzol
execute if score #zs room matches 7 run fill 6 201 43 6 202 44 minecraft:dirt
execute if score #zs room matches 7 run fill 6 203 43 6 203 44 minecraft:podzol
execute if score #zs room matches 7 run fill 12 201 43 14 202 44 minecraft:dirt
execute if score #zs room matches 7 run fill 12 203 43 14 203 44 minecraft:podzol
execute if score #zs room matches 7 run fill 25 201 43 27 202 43 minecraft:dirt
execute if score #zs room matches 7 run fill 25 203 43 27 203 43 minecraft:podzol
execute if score #zs room matches 7 run fill 7 201 44 11 202 44 minecraft:dirt
execute if score #zs room matches 7 run fill 7 203 44 11 203 44 minecraft:podzol
execute if score #zs room matches 7 run fill 36 201 53 38 202 58 minecraft:dirt
execute if score #zs room matches 7 run fill 36 203 53 38 203 58 minecraft:podzol
execute if score #zs room matches 7 run fill 35 201 54 35 202 58 minecraft:dirt
execute if score #zs room matches 7 run fill 35 203 54 35 203 58 minecraft:podzol
execute if score #zs room matches 7 run fill 34 201 55 34 202 57 minecraft:dirt
execute if score #zs room matches 7 run fill 34 203 55 34 203 57 minecraft:podzol
execute if score #zs room matches 7 run fill -19 201 57 -18 202 57 minecraft:dirt
execute if score #zs room matches 7 run fill -19 203 57 -18 203 57 minecraft:podzol
execute if score #zs room matches 7 run fill 30 201 36 30 202 36 minecraft:stone_bricks
execute if score #zs room matches 7 run fill 30 203 36 30 203 36 minecraft:podzol
execute if score #zs room matches 7 run fill -17 201 57 -17 202 57 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -17 203 57 -17 203 57 minecraft:podzol
execute if score #zs room matches 7 run fill 29 201 32 29 203 32 minecraft:dirt
execute if score #zs room matches 7 run fill 29 204 32 29 204 32 minecraft:podzol
execute if score #zs room matches 7 run fill 7 201 41 7 203 43 minecraft:dirt
execute if score #zs room matches 7 run fill 7 204 41 7 204 43 minecraft:podzol
execute if score #zs room matches 7 run fill 6 201 42 6 203 42 minecraft:dirt
execute if score #zs room matches 7 run fill 6 204 42 6 204 42 minecraft:podzol
execute if score #zs room matches 7 run fill 8 201 43 11 203 43 minecraft:dirt
execute if score #zs room matches 7 run fill 8 204 43 11 204 43 minecraft:podzol
execute if score #zs room matches 7 run fill -19 201 56 -18 203 56 minecraft:dirt
execute if score #zs room matches 7 run fill -19 204 56 -18 204 56 minecraft:podzol
execute if score #zs room matches 7 run fill 25 201 34 26 203 37 minecraft:mossy_stone_bricks
execute if score #zs room matches 7 run fill 25 204 34 26 204 37 minecraft:podzol
execute if score #zs room matches 7 run fill 27 201 38 29 203 39 minecraft:mossy_stone_bricks
execute if score #zs room matches 7 run fill 27 204 38 29 204 39 minecraft:podzol
execute if score #zs room matches 7 run fill 25 201 33 29 203 33 minecraft:stone_bricks
execute if score #zs room matches 7 run fill 25 204 33 29 204 33 minecraft:podzol
execute if score #zs room matches 7 run fill 27 201 34 29 203 37 minecraft:stone_bricks
execute if score #zs room matches 7 run fill 27 204 34 29 204 37 minecraft:podzol
execute if score #zs room matches 7 run fill 25 201 38 26 203 39 minecraft:stone_bricks
execute if score #zs room matches 7 run fill 25 204 38 26 204 39 minecraft:podzol
execute if score #zs room matches 7 run fill -17 201 56 -17 203 56 minecraft:stone_bricks
execute if score #zs room matches 7 run fill -17 204 56 -17 204 56 minecraft:podzol
execute if score #zs room matches 7 run fill -19 201 51 -19 204 51 minecraft:mossy_stone_bricks
execute if score #zs room matches 7 run fill -19 205 51 -19 205 51 minecraft:podzol
execute if score #zs room matches 7 run fill -15 201 51 -14 204 51 minecraft:mossy_stone_bricks
execute if score #zs room matches 8 run fill -15 205 51 -14 205 51 minecraft:podzol
execute if score #zs room matches 8 run fill -19 201 54 -19 204 55 minecraft:mossy_stone_bricks
execute if score #zs room matches 8 run fill -19 205 54 -19 205 55 minecraft:podzol
execute if score #zs room matches 8 run fill -18 201 51 -16 204 55 minecraft:stone_bricks
execute if score #zs room matches 8 run fill -18 205 51 -16 205 55 minecraft:podzol
execute if score #zs room matches 8 run fill -19 201 52 -19 204 53 minecraft:stone_bricks
execute if score #zs room matches 8 run fill -19 205 52 -19 205 53 minecraft:podzol
execute if score #zs room matches 8 run fill -15 201 52 -14 204 55 minecraft:stone_bricks
execute if score #zs room matches 8 run fill -15 205 52 -14 205 55 minecraft:podzol
execute if score #zs room matches 8 run fill 34 201 47 34 206 49 minecraft:stone_bricks
execute if score #zs room matches 8 run fill 34 207 47 34 207 49 minecraft:podzol
execute if score #zs room matches 8 run fill 33 201 48 33 206 48 minecraft:stone_bricks
execute if score #zs room matches 8 run fill 33 207 48 33 207 48 minecraft:podzol
execute if score #zs room matches 8 run fill 35 201 48 35 206 48 minecraft:stone_bricks
execute if score #zs room matches 8 run fill 35 207 48 35 207 48 minecraft:podzol
execute if score #zs room matches 8 run fill 24 201 58 28 206 58 minecraft:stone_bricks
execute if score #zs room matches 8 run fill 24 207 58 28 207 58 minecraft:podzol
execute if score #zs room matches 8 run fill 30 201 27 30 208 27 minecraft:mossy_stone_bricks
execute if score #zs room matches 8 run fill 30 209 27 30 209 27 minecraft:podzol
execute if score #zs room matches 8 run fill 12 201 41 13 208 41 minecraft:mossy_stone_bricks
execute if score #zs room matches 8 run fill 12 209 41 13 209 41 minecraft:podzol
execute if score #zs room matches 8 run fill -11 201 47 -10 208 47 minecraft:mossy_stone_bricks
execute if score #zs room matches 8 run fill -11 209 47 -10 209 47 minecraft:podzol
execute if score #zs room matches 8 run fill 29 201 27 29 208 28 minecraft:stone_bricks
execute if score #zs room matches 8 run fill 29 209 27 29 209 28 minecraft:podzol
execute if score #zs room matches 8 run fill 30 201 28 30 208 28 minecraft:stone_bricks
execute if score #zs room matches 8 run fill 30 209 28 30 209 28 minecraft:podzol
execute if score #zs room matches 8 run fill 8 201 41 11 208 42 minecraft:stone_bricks
execute if score #zs room matches 8 run fill 8 209 41 11 209 42 minecraft:podzol
execute if score #zs room matches 8 run fill 12 201 42 13 208 42 minecraft:stone_bricks
execute if score #zs room matches 8 run fill 12 209 42 13 209 42 minecraft:podzol
execute if score #zs room matches 8 run fill -11 201 48 -10 208 48 minecraft:stone_bricks
execute if score #zs room matches 8 run fill -11 209 48 -10 209 48 minecraft:podzol
execute if score #zs room matches 8 positioned -5 202 54 run function rlk:room/prop/i_house_b
execute if score #zs room matches 8 positioned 35 202 33 run function rlk:room/prop/i_shop_r3
execute if score #zs room matches 8 positioned 35 202 38 run function rlk:room/prop/i_lantern
execute if score #zs room matches 8 positioned -5 202 50 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 8 positioned 25 202 47 run function rlk:room/prop/i_pillar
execute if score #zs room matches 8 positioned 0 202 46 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 8 positioned 27 202 54 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 8 positioned 21 204 26 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 8 positioned 18 202 45 run function rlk:room/prop/i_flower
execute if score #zs room matches 8 positioned 31 202 37 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -8 202 54 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 35 202 39 run function rlk:room/prop/i_flower
execute if score #zs room matches 8 positioned 34 202 29 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned 37 203 52 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 37 202 37 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned 26 202 22 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned -2 203 43 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned 27 204 42 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 21 203 38 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 24 202 53 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned -16 202 49 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned 13 202 49 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned -6 202 45 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 29 203 44 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 11 205 43 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned 23 204 42 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned -17 202 50 run function rlk:room/prop/i_flower
execute if score #zs room matches 8 positioned 6 202 54 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned 32 202 36 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 11 202 49 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned 15 202 51 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned 2 202 41 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned -13 202 55 run function rlk:room/prop/i_flower
execute if score #zs room matches 8 positioned 3 202 42 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned 20 202 54 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 28 205 39 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned 31 202 44 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 22 202 47 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned 4 202 49 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -2 202 51 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned 38 204 53 run function rlk:room/prop/i_flower
execute if score #zs room matches 8 positioned -17 202 42 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 24 204 43 run function rlk:room/prop/i_flower
execute if score #zs room matches 8 positioned 22 204 29 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 run setblock -11 210 47 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -11 210 48 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -10 210 48 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 8 210 41 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 10 210 41 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 10 210 42 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 11 210 42 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 12 210 42 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 13 210 41 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 25 208 58 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 26 208 58 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 28 208 58 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 29 210 27 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 30 210 27 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 30 210 28 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 34 208 47 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 34 208 48 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 35 208 48 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -19 206 51 minecraft:dark_oak_fence[east=true] keep
execute if score #zs room matches 8 run setblock -18 206 51 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 8 run setblock -17 206 51 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 8 run setblock -16 206 51 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 8 run setblock -16 206 55 minecraft:dark_oak_fence[east=true] keep
execute if score #zs room matches 8 run setblock -15 206 51 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 8 run setblock -15 206 55 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 8 run setblock -14 206 51 minecraft:dark_oak_fence[west=true,south=true] keep
execute if score #zs room matches 8 run setblock -14 206 52 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 8 run setblock -14 206 53 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 8 run setblock -14 206 54 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 8 run setblock -14 206 55 minecraft:dark_oak_fence[west=true,north=true] keep
execute if score #zs room matches 8 run setblock 25 205 33 minecraft:dark_oak_fence[east=true,south=true] keep
execute if score #zs room matches 8 run setblock 25 205 34 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 8 run setblock 25 205 35 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 8 run setblock 25 205 36 minecraft:dark_oak_fence[north=true] keep
execute if score #zs room matches 8 run setblock 26 205 33 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 8 run setblock 27 205 33 minecraft:dark_oak_fence[west=true] keep
execute if score #zs room matches 8 run setblock 29 205 37 minecraft:dark_oak_fence[south=true] keep
execute if score #zs room matches 8 run setblock 29 205 38 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 8 run setblock 29 205 39 minecraft:dark_oak_fence[north=true] keep
execute if score #zs room matches 9 positioned 25 202 50 run function rlk:room/prop/i_sakura_big
execute if score #zs room matches 9 positioned 26 202 52 run function rlk:room/prop/i_sakura_big
execute if score #zs room matches 9 positioned 18 202 51 run function rlk:room/prop/i_sakura_big
execute if score #zs room matches 9 positioned 2 202 51 run function rlk:room/prop/i_sakura_big
return 9
