# 구역 건설 (first0_4, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -20 39 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -19 39 208 -1 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -19 39 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 39 201 0 39 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 19 38 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 0 38 208 18 minecraft:air
execute if score #zs room matches 2 run fill 21 209 0 38 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -40 59 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill 40 201 -40 40 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 59 201 -40 59 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 41 201 -40 58 209 -40 minecraft:stone
execute if score #zs room matches 4 run fill 41 201 -39 58 208 -21 minecraft:air
execute if score #zs room matches 4 run fill 41 209 -39 58 209 -21 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 -20 59 200 -1 minecraft:podzol
execute if score #zs room matches 4 run fill 59 201 -20 59 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 -1 58 209 -1 minecraft:stone
execute if score #zs room matches 5 run fill 40 201 -20 58 208 -2 minecraft:air
execute if score #zs room matches 5 run fill 40 209 -20 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 31 200 17 32 200 18 minecraft:gravel
execute if score #zs room matches 5 run fill 32 200 15 35 200 18 minecraft:gravel
execute if score #zs room matches 5 run fill 46 200 -23 50 200 -22 minecraft:moss_block
execute if score #zs room matches 5 run fill 25 200 15 26 200 17 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 22 200 -18 25 200 -16 minecraft:gravel
execute if score #zs room matches 5 run fill 21 200 6 24 200 7 minecraft:moss_block
execute if score #zs room matches 5 run fill 43 200 -5 47 200 -4 minecraft:gravel
execute if score #zs room matches 5 run fill 35 200 -5 39 200 -4 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 44 200 -26 47 200 -23 minecraft:gravel
execute if score #zs room matches 5 run fill 20 205 -2 20 205 -1 minecraft:andesite
execute if score #zs room matches 5 run fill 20 206 -14 20 208 -12 minecraft:andesite
execute if score #zs room matches 5 run fill 20 210 -2 20 210 -2 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 201 -16 20 201 -11 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 205 -16 20 207 -15 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 20 209 -15 20 210 -13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 27 207 -20 27 208 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 22 210 -20 25 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 37 209 -20 38 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 32 201 -20 36 203 -20 minecraft:cobblestone
execute if score #zs room matches 5 run fill 21 210 -20 26 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 24 209 -20 26 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 204 7 20 205 7 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 210 5 20 210 7 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 202 13 20 204 13 minecraft:andesite
execute if score #zs room matches 5 run fill 20 209 7 20 210 10 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 210 14 39 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 209 11 39 210 13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 207 0 39 207 3 minecraft:tuff
execute if score #zs room matches 5 run fill 39 209 4 39 210 7 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 37 209 19 39 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 32 207 19 34 210 19 minecraft:andesite
execute if score #zs room matches 5 run fill 32 209 19 35 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 21 201 19 22 202 19 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 20 206 19 23 209 19 minecraft:andesite
execute if score #zs room matches 5 run fill 40 209 -29 40 209 -29 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 40 207 -34 40 209 -32 minecraft:andesite
execute if score #zs room matches 5 run fill 40 208 -23 40 209 -22 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 59 209 -25 59 210 -23 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 210 -27 59 210 -24 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 202 -34 59 204 -29 minecraft:moss_block
execute if score #zs room matches 5 run fill 59 205 -23 59 205 -22 minecraft:andesite
execute if score #zs room matches 5 run fill 59 208 -39 59 210 -36 minecraft:moss_block
execute if score #zs room matches 5 run fill 59 207 -27 59 209 -24 minecraft:andesite
execute if score #zs room matches 5 run fill 44 204 -40 46 204 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 51 206 -40 56 208 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 45 202 -40 48 203 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 54 203 -40 55 203 -40 minecraft:andesite
execute if score #zs room matches 5 run fill 48 203 -40 48 203 -40 minecraft:moss_block
execute if score #zs room matches 5 run fill 59 205 -2 59 206 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 59 203 -4 59 204 -2 minecraft:cobblestone
execute if score #zs room matches 5 run fill 59 209 -8 59 210 -3 minecraft:andesite
execute if score #zs room matches 5 run fill 59 205 -16 59 205 -13 minecraft:andesite
execute if score #zs room matches 5 run fill 59 204 -11 59 206 -10 minecraft:cobblestone
execute if score #zs room matches 5 run fill 52 204 -1 57 206 -1 minecraft:andesite
execute if score #zs room matches 5 run fill 50 209 -1 55 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 56 209 -1 57 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 41 210 -1 46 210 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill 46 206 -1 49 209 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill 41 207 -1 46 209 -1 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -20 39 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -19 39 210 -1 minecraft:air
execute if score #zs room matches 5 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 21 210 19 38 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 21 210 0 38 210 18 minecraft:air
execute if score #zs room matches 6 run fill 40 210 -40 40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 59 210 -40 59 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 41 210 -40 58 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 41 210 -39 58 210 -21 minecraft:air
execute if score #zs room matches 6 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 210 -20 58 210 -2 minecraft:air
execute if score #zs room matches 6 run fill 55 201 -37 58 201 -36 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 -36 54 201 -36 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 -35 53 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 -34 52 201 -31 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 -30 51 201 -29 minecraft:podzol
execute if score #zs room matches 6 run fill 43 201 -29 45 201 -29 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 -28 58 201 -28 minecraft:podzol
execute if score #zs room matches 6 run fill 53 201 -27 58 201 -27 minecraft:podzol
execute if score #zs room matches 6 run fill 41 201 -21 41 201 -17 minecraft:podzol
execute if score #zs room matches 6 run fill 53 201 -21 57 201 -21 minecraft:podzol
execute if score #zs room matches 6 run fill 40 201 -20 40 201 -15 minecraft:podzol
execute if score #zs room matches 6 run fill 47 201 -20 52 201 -20 minecraft:podzol
execute if score #zs room matches 6 run fill 58 201 -20 58 201 -20 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 -19 30 201 -17 minecraft:podzol
execute if score #zs room matches 6 run fill 46 201 -19 51 201 -17 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 -17 31 201 -15 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 -16 30 201 -15 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -16 32 201 -15 minecraft:podzol
execute if score #zs room matches 6 run fill 38 201 -16 39 201 -14 minecraft:podzol
execute if score #zs room matches 6 run fill 47 201 -16 51 201 -14 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -15 34 201 -15 minecraft:podzol
execute if score #zs room matches 6 run fill 37 201 -15 37 201 -14 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -14 36 201 -14 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 -14 52 201 -13 minecraft:podzol
execute if score #zs room matches 6 run fill 58 201 -14 58 201 -14 minecraft:podzol
execute if score #zs room matches 6 run fill 48 201 -13 51 201 -13 minecraft:podzol
execute if score #zs room matches 6 run fill 53 201 -13 55 201 -13 minecraft:podzol
execute if score #zs room matches 6 run fill 53 201 -9 53 201 -7 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 2 35 201 2 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 9 36 201 10 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 10 35 201 10 minecraft:podzol
execute if score #zs room matches 6 run fill 37 201 10 37 201 16 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 11 31 201 13 minecraft:podzol
execute if score #zs room matches 6 run fill 38 201 11 38 201 15 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 12 25 201 13 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 13 27 201 13 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 13 35 201 13 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 14 23 201 18 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 14 36 201 17 minecraft:podzol
execute if score #zs room matches 6 run fill 45 201 -30 45 201 -30 minecraft:andesite
execute if score #zs room matches 6 run fill 45 202 -30 45 202 -30 minecraft:podzol
execute if score #zs room matches 6 run fill 54 201 -35 58 201 -32 minecraft:dirt
execute if score #zs room matches 6 run fill 54 202 -35 58 202 -32 minecraft:podzol
execute if score #zs room matches 6 run fill 53 201 -34 53 201 -32 minecraft:dirt
execute if score #zs room matches 6 run fill 53 202 -34 53 202 -32 minecraft:podzol
execute if score #zs room matches 6 run fill 55 201 -31 58 201 -29 minecraft:dirt
execute if score #zs room matches 6 run fill 55 202 -31 58 202 -29 minecraft:podzol
execute if score #zs room matches 6 run fill 44 201 -30 44 201 -30 minecraft:dirt
execute if score #zs room matches 6 run fill 44 202 -30 44 202 -30 minecraft:podzol
execute if score #zs room matches 6 run fill 54 201 -29 54 201 -29 minecraft:dirt
execute if score #zs room matches 6 run fill 54 202 -29 54 202 -29 minecraft:podzol
execute if score #zs room matches 6 run fill 53 201 -20 57 201 -20 minecraft:dirt
execute if score #zs room matches 6 run fill 53 202 -20 57 202 -20 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 -19 35 201 -18 minecraft:dirt
execute if score #zs room matches 6 run fill 31 202 -19 35 202 -18 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 -19 53 201 -19 minecraft:dirt
execute if score #zs room matches 6 run fill 52 202 -19 53 202 -19 minecraft:podzol
execute if score #zs room matches 6 run fill 57 201 -19 58 201 -19 minecraft:dirt
execute if score #zs room matches 6 run fill 57 202 -19 58 202 -19 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 -18 52 201 -15 minecraft:dirt
execute if score #zs room matches 6 run fill 52 202 -18 52 202 -15 minecraft:podzol
execute if score #zs room matches 6 run fill 58 201 -18 58 201 -15 minecraft:dirt
execute if score #zs room matches 6 run fill 58 202 -18 58 202 -15 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -17 35 201 -17 minecraft:dirt
execute if score #zs room matches 6 run fill 32 202 -17 35 202 -17 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -16 37 201 -16 minecraft:dirt
execute if score #zs room matches 6 run fill 33 202 -16 37 202 -16 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -15 36 201 -15 minecraft:dirt
execute if score #zs room matches 6 run fill 35 202 -15 36 202 -15 minecraft:podzol
execute if score #zs room matches 6 run fill 53 201 -15 53 201 -14 minecraft:dirt
execute if score #zs room matches 6 run fill 53 202 -15 53 202 -14 minecraft:podzol
execute if score #zs room matches 6 run fill 57 201 -15 57 201 -14 minecraft:dirt
execute if score #zs room matches 6 run fill 57 202 -15 57 202 -14 minecraft:podzol
execute if score #zs room matches 6 run fill 54 201 -14 56 201 -14 minecraft:dirt
execute if score #zs room matches 6 run fill 54 202 -14 56 202 -14 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 -8 52 201 -8 minecraft:dirt
execute if score #zs room matches 6 run fill 52 202 -8 52 202 -8 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 3 34 201 3 minecraft:dirt
execute if score #zs room matches 6 run fill 34 202 3 34 202 3 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 11 36 201 12 minecraft:dirt
execute if score #zs room matches 6 run fill 32 202 11 36 202 12 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 13 36 201 13 minecraft:dirt
execute if score #zs room matches 6 run fill 36 202 13 36 202 13 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 14 22 201 18 minecraft:dirt
execute if score #zs room matches 6 run fill 21 202 14 22 202 18 minecraft:podzol
execute if score #zs room matches 6 run fill 43 201 -30 43 201 -30 minecraft:stone
execute if score #zs room matches 6 run fill 43 202 -30 43 202 -30 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 -9 52 201 -9 minecraft:stone
execute if score #zs room matches 6 run fill 52 202 -9 52 202 -9 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 -7 52 201 -7 minecraft:stone
execute if score #zs room matches 6 run fill 52 202 -7 52 202 -7 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 3 33 201 3 minecraft:stone
execute if score #zs room matches 6 run fill 33 202 3 33 202 3 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 3 35 201 3 minecraft:stone
execute if score #zs room matches 6 run fill 35 202 3 35 202 3 minecraft:podzol
execute if score #zs room matches 6 run fill 45 201 -36 47 202 -35 minecraft:andesite
execute if score #zs room matches 6 run fill 45 203 -36 47 203 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 48 201 -34 49 202 -33 minecraft:andesite
execute if score #zs room matches 6 run fill 48 203 -34 49 203 -33 minecraft:podzol
execute if score #zs room matches 6 run fill 45 201 -32 47 202 -31 minecraft:andesite
execute if score #zs room matches 6 run fill 45 203 -32 47 203 -31 minecraft:podzol
execute if score #zs room matches 6 run fill 46 201 -8 47 202 -6 minecraft:andesite
execute if score #zs room matches 6 run fill 46 203 -8 47 203 -6 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 -6 51 202 -6 minecraft:andesite
execute if score #zs room matches 6 run fill 51 203 -6 51 203 -6 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 4 35 202 5 minecraft:andesite
execute if score #zs room matches 6 run fill 30 203 4 35 203 5 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 6 35 202 7 minecraft:andesite
execute if score #zs room matches 6 run fill 33 203 6 35 203 7 minecraft:podzol
execute if score #zs room matches 6 run fill 54 201 -19 56 202 -18 minecraft:dirt
execute if score #zs room matches 6 run fill 54 203 -19 56 203 -18 minecraft:podzol
execute if score #zs room matches 6 run fill 53 201 -18 53 202 -18 minecraft:dirt
execute if score #zs room matches 6 run fill 53 203 -18 53 203 -18 minecraft:podzol
execute if score #zs room matches 6 run fill 57 201 -18 57 202 -16 minecraft:dirt
execute if score #zs room matches 6 run fill 57 203 -18 57 203 -16 minecraft:podzol
execute if score #zs room matches 6 run fill 55 201 -17 56 202 -15 minecraft:dirt
execute if score #zs room matches 6 run fill 55 203 -17 56 203 -15 minecraft:podzol
execute if score #zs room matches 6 run fill 54 201 -15 54 202 -15 minecraft:dirt
execute if score #zs room matches 6 run fill 54 203 -15 54 203 -15 minecraft:podzol
execute if score #zs room matches 6 run fill 43 201 -36 44 202 -31 minecraft:stone
execute if score #zs room matches 6 run fill 43 203 -36 44 203 -31 minecraft:podzol
execute if score #zs room matches 6 run fill 48 201 -36 49 202 -35 minecraft:stone
execute if score #zs room matches 6 run fill 48 203 -36 49 203 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 45 201 -34 47 202 -33 minecraft:stone
execute if score #zs room matches 6 run fill 45 203 -34 47 203 -33 minecraft:podzol
execute if score #zs room matches 6 run fill 48 201 -32 49 202 -31 minecraft:stone
execute if score #zs room matches 6 run fill 48 203 -32 49 203 -31 minecraft:podzol
execute if score #zs room matches 6 run fill 46 201 -12 51 202 -9 minecraft:stone
execute if score #zs room matches 7 run fill 46 203 -12 51 203 -9 minecraft:podzol
execute if score #zs room matches 7 run fill 48 201 -8 51 202 -7 minecraft:stone
execute if score #zs room matches 7 run fill 48 203 -8 51 203 -7 minecraft:podzol
execute if score #zs room matches 7 run fill 48 201 -6 50 202 -6 minecraft:stone
execute if score #zs room matches 7 run fill 48 203 -6 50 203 -6 minecraft:podzol
execute if score #zs room matches 7 run fill 30 201 6 32 202 9 minecraft:stone
execute if score #zs room matches 7 run fill 30 203 6 32 203 9 minecraft:podzol
execute if score #zs room matches 7 run fill 33 201 8 35 202 9 minecraft:stone
execute if score #zs room matches 7 run fill 33 203 8 35 203 9 minecraft:podzol
execute if score #zs room matches 7 run fill 27 201 -17 28 206 -16 minecraft:andesite
execute if score #zs room matches 7 run fill 27 207 -17 28 207 -16 minecraft:podzol
execute if score #zs room matches 7 run fill 38 201 4 38 206 6 minecraft:andesite
execute if score #zs room matches 7 run fill 38 207 4 38 207 6 minecraft:podzol
execute if score #zs room matches 7 run fill 52 201 -39 54 206 -37 minecraft:stone
execute if score #zs room matches 7 run fill 52 207 -39 54 207 -37 minecraft:podzol
execute if score #zs room matches 7 run fill 54 201 -25 55 206 -24 minecraft:stone
execute if score #zs room matches 7 run fill 54 207 -25 55 207 -24 minecraft:podzol
execute if score #zs room matches 7 run fill 39 201 -19 39 207 -19 minecraft:andesite
execute if score #zs room matches 7 run fill 39 208 -19 39 208 -19 minecraft:podzol
execute if score #zs room matches 7 run fill 45 201 -16 46 207 -15 minecraft:andesite
execute if score #zs room matches 7 run fill 45 208 -16 46 208 -15 minecraft:podzol
execute if score #zs room matches 7 run fill 45 201 -14 45 207 -14 minecraft:andesite
execute if score #zs room matches 7 run fill 45 208 -14 45 208 -14 minecraft:podzol
execute if score #zs room matches 7 run fill 57 201 -13 58 207 -13 minecraft:andesite
execute if score #zs room matches 7 run fill 57 208 -13 58 208 -13 minecraft:podzol
execute if score #zs room matches 7 run fill 56 201 -12 56 207 -11 minecraft:andesite
execute if score #zs room matches 7 run fill 56 208 -12 56 208 -11 minecraft:podzol
execute if score #zs room matches 7 run fill 53 201 -31 54 207 -30 minecraft:stone
execute if score #zs room matches 7 run fill 53 208 -31 54 208 -30 minecraft:podzol
execute if score #zs room matches 7 run fill 52 201 -30 52 207 -29 minecraft:stone
execute if score #zs room matches 7 run fill 52 208 -30 52 208 -29 minecraft:podzol
execute if score #zs room matches 7 run fill 53 201 -29 53 207 -29 minecraft:stone
execute if score #zs room matches 7 run fill 53 208 -29 53 208 -29 minecraft:podzol
execute if score #zs room matches 7 run fill 36 201 -19 38 207 -17 minecraft:stone
execute if score #zs room matches 7 run fill 36 208 -19 38 208 -17 minecraft:podzol
execute if score #zs room matches 7 run fill 39 201 -18 39 207 -17 minecraft:stone
execute if score #zs room matches 7 run fill 39 208 -18 39 208 -17 minecraft:podzol
execute if score #zs room matches 7 run fill 53 201 -17 54 207 -16 minecraft:stone
execute if score #zs room matches 7 run fill 53 208 -17 54 208 -16 minecraft:podzol
execute if score #zs room matches 7 run fill 44 201 -15 44 207 -14 minecraft:stone
execute if score #zs room matches 7 run fill 44 208 -15 44 208 -14 minecraft:podzol
execute if score #zs room matches 7 run fill 56 201 -13 56 207 -13 minecraft:stone
execute if score #zs room matches 7 run fill 56 208 -13 56 208 -13 minecraft:podzol
execute if score #zs room matches 7 run fill 57 201 -12 58 207 -11 minecraft:stone
execute if score #zs room matches 7 run fill 57 208 -12 58 208 -11 minecraft:podzol
execute if score #zs room matches 7 positioned 33 201 -5 run function rlk:room/prop/p_hay
execute if score #zs room matches 7 positioned 41 201 -9 run function rlk:room/prop/p_shrub_tree
execute if score #zs room matches 7 positioned 21 201 7 run function rlk:room/prop/p_fence_z
execute if score #zs room matches 7 positioned 45 201 -21 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 7 positioned 44 201 -27 run function rlk:room/prop/p_boulder
execute if score #zs room matches 7 positioned 23 201 -17 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 7 positioned 39 201 -6 run function rlk:room/prop/p_hay
execute if score #zs room matches 7 positioned 23 201 -4 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 7 positioned 44 201 -6 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 34 204 9 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned 28 201 -19 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned 28 201 8 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 positioned 41 201 -5 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned 37 202 12 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 23 201 7 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 30 201 14 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 33 202 2 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 34 201 -13 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 33 201 -10 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned 48 202 -16 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 49 204 -33 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 21 201 -18 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 7 positioned 42 201 -8 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 45 204 -32 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 7 positioned 29 201 -7 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned 52 202 -31 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 48 201 -29 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 7 positioned 27 201 -2 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned 28 201 -7 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 40 201 -8 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 7 positioned 34 202 13 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 33 201 -10 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 49 202 -18 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 positioned 51 201 -5 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned 43 201 -19 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 7 positioned 35 201 1 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 positioned 29 202 -19 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 27 201 -15 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 35 203 11 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 7 run setblock 27 208 -16 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 28 208 -16 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 36 209 -19 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 37 209 -18 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 37 209 -17 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 38 209 -19 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 38 209 -17 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 38 208 4 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 38 208 5 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 44 209 -15 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 45 209 -16 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 45 209 -15 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 45 209 -14 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 46 209 -15 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 52 208 -39 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 52 209 -30 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 53 208 -38 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 53 208 -37 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 53 209 -31 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 53 209 -30 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 54 208 -37 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 54 209 -31 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 54 209 -30 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 54 208 -24 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 54 209 -17 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 54 209 -16 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 55 208 -24 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 56 209 -13 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 56 209 -12 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 56 209 -11 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 57 209 -13 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 57 209 -12 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 57 209 -11 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 58 209 -13 minecraft:short_grass keep
execute if score #zs room matches 8 positioned 56 203 -33 run function rlk:room/prop/p_birch
execute if score #zs room matches 8 positioned 56 203 -33 run function rlk:room/prop/p_wildflower
return 8
