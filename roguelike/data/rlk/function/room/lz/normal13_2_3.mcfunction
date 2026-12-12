# 구역 건설 (normal13_2, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -60 19 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -60 0 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -60 19 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -41 19 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -59 19 208 -42 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -59 19 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -60 39 200 -41 minecraft:podzol
execute if score #zs room matches 2 run fill 39 201 -60 39 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 -60 38 209 -60 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 -59 38 208 -41 minecraft:air
execute if score #zs room matches 2 run fill 20 209 -59 38 209 -41 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill 20 201 -40 20 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 39 201 -40 39 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 21 201 -40 38 208 -21 minecraft:air
execute if score #zs room matches 3 run fill 21 209 -40 38 209 -21 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 4 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 39 201 -20 39 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 21 201 -1 38 209 -1 minecraft:stone
execute if score #zs room matches 5 run fill 21 201 -20 38 208 -2 minecraft:air
execute if score #zs room matches 5 run fill 21 209 -20 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 24 200 -50 27 200 -48 minecraft:moss_block
execute if score #zs room matches 5 run fill 27 200 -55 30 200 -53 minecraft:moss_block
execute if score #zs room matches 5 run fill 21 200 -40 23 200 -37 minecraft:moss_block
execute if score #zs room matches 5 run fill 12 200 -44 14 200 -43 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 23 200 -55 24 200 -53 minecraft:gravel
execute if score #zs room matches 5 run fill 34 200 -41 35 200 -38 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 1 200 -56 5 200 -55 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 21 200 -25 22 200 -22 minecraft:gravel
execute if score #zs room matches 5 run fill 28 200 -58 32 200 -56 minecraft:gravel
execute if score #zs room matches 5 run fill 0 209 -50 0 210 -46 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 210 -48 0 210 -48 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 207 -54 0 208 -53 minecraft:andesite
execute if score #zs room matches 5 run fill 0 210 -60 0 210 -56 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 209 -59 0 210 -54 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 14 205 -60 17 206 -60 minecraft:cobblestone
execute if score #zs room matches 5 run fill 11 208 -60 14 209 -60 minecraft:cobblestone
execute if score #zs room matches 5 run fill 1 209 -60 6 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 2 201 -60 5 203 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 9 205 -60 13 206 -60 minecraft:moss_block
execute if score #zs room matches 5 run fill 12 205 -41 13 208 -41 minecraft:cobblestone
execute if score #zs room matches 5 run fill 6 203 -41 10 205 -41 minecraft:tuff
execute if score #zs room matches 5 run fill 15 202 -41 19 203 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 39 207 -53 39 207 -51 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 203 -50 39 205 -50 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 39 202 -54 39 202 -51 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 34 205 -60 38 208 -60 minecraft:cobblestone
execute if score #zs room matches 5 run fill 38 201 -60 38 203 -60 minecraft:andesite
execute if score #zs room matches 5 run fill 23 204 -60 23 204 -60 minecraft:andesite
execute if score #zs room matches 5 run fill 20 210 -37 20 210 -36 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 209 -38 20 210 -37 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 208 -40 20 208 -39 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 20 210 -26 20 210 -22 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 207 -35 39 210 -30 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 39 209 -37 39 210 -32 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 205 -35 39 208 -31 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 39 205 -27 39 208 -26 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 201 -27 39 201 -24 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 39 209 -29 39 209 -28 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 208 -14 20 210 -13 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 207 -18 20 208 -13 minecraft:andesite
execute if score #zs room matches 5 run fill 20 202 -13 20 203 -10 minecraft:andesite
execute if score #zs room matches 5 run fill 20 201 -20 20 202 -19 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 207 -20 20 209 -18 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 20 203 -12 20 204 -10 minecraft:tuff
execute if score #zs room matches 5 run fill 39 206 -16 39 209 -12 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 39 201 -6 39 203 -3 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 39 201 -12 39 201 -11 minecraft:andesite
execute if score #zs room matches 5 run fill 39 207 -19 39 208 -14 minecraft:tuff
execute if score #zs room matches 5 run fill 39 210 -17 39 210 -12 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 210 -20 39 210 -18 minecraft:moss_block
execute if score #zs room matches 5 run fill 26 209 -1 31 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 27 204 -1 29 205 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill 27 201 -1 32 202 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 27 201 -1 30 202 -1 minecraft:tuff
execute if score #zs room matches 5 run fill 30 210 -1 32 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -60 19 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -41 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -59 19 210 -42 minecraft:air
execute if score #zs room matches 5 run fill 39 210 -60 39 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -60 38 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 20 210 -59 38 210 -41 minecraft:air
execute if score #zs room matches 6 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 21 210 -40 38 210 -21 minecraft:air
execute if score #zs room matches 6 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 21 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 21 210 -20 38 210 -2 minecraft:air
execute if score #zs room matches 6 run fill 22 201 -52 22 201 -46 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 -50 6 201 -50 minecraft:podzol
execute if score #zs room matches 6 run fill 15 201 -50 21 201 -50 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 -50 23 201 -48 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 -49 7 201 -47 minecraft:podzol
execute if score #zs room matches 6 run fill 15 201 -49 16 201 -48 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 -47 5 201 -47 minecraft:podzol
execute if score #zs room matches 6 run fill 16 201 -47 16 201 -46 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 -47 25 201 -43 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 -46 3 201 -42 minecraft:podzol
execute if score #zs room matches 6 run fill 17 201 -46 21 201 -46 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 -46 24 201 -44 minecraft:podzol
execute if score #zs room matches 6 run fill 18 201 -45 20 201 -45 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 -45 34 201 -45 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 -44 34 201 -43 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 -43 26 201 -42 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 -42 2 201 -42 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -42 27 201 -41 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -42 33 201 -41 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 -41 28 201 -41 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -41 32 201 -41 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 -40 31 201 -40 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 -30 35 201 -29 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 -28 23 201 -28 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 -28 35 201 -28 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 -27 29 201 -26 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 -26 25 201 -25 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 -25 26 201 -24 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 -25 29 201 -23 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 -23 28 201 -23 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 -13 31 201 -11 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 -12 28 201 -11 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 -10 26 201 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 -10 31 201 -10 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 -9 31 201 -6 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -5 35 201 -4 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 -4 25 201 -4 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 -3 23 201 -3 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 -3 34 201 -3 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 -2 24 201 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 -2 33 201 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 -49 3 201 -47 minecraft:dirt
execute if score #zs room matches 6 run fill 1 202 -49 3 202 -47 minecraft:podzol
execute if score #zs room matches 6 run fill 17 201 -49 21 201 -47 minecraft:dirt
execute if score #zs room matches 6 run fill 17 202 -49 21 202 -47 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 -46 2 201 -43 minecraft:dirt
execute if score #zs room matches 6 run fill 1 202 -46 2 202 -43 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 -44 33 201 -44 minecraft:dirt
execute if score #zs room matches 6 run fill 26 202 -44 33 202 -44 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -43 27 201 -43 minecraft:dirt
execute if score #zs room matches 6 run fill 27 202 -43 27 202 -43 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -43 33 201 -43 minecraft:dirt
execute if score #zs room matches 6 run fill 33 202 -43 33 202 -43 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 -42 28 201 -42 minecraft:dirt
execute if score #zs room matches 6 run fill 28 202 -42 28 202 -42 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -42 32 201 -42 minecraft:dirt
execute if score #zs room matches 6 run fill 32 202 -42 32 202 -42 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 -41 31 201 -41 minecraft:dirt
execute if score #zs room matches 6 run fill 29 202 -41 31 202 -41 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -10 29 201 -10 minecraft:dirt
execute if score #zs room matches 6 run fill 27 202 -10 29 202 -10 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -9 27 201 -7 minecraft:dirt
execute if score #zs room matches 6 run fill 27 202 -9 27 202 -7 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 -9 30 201 -9 minecraft:dirt
execute if score #zs room matches 6 run fill 29 202 -9 30 202 -9 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 -8 30 201 -6 minecraft:dirt
execute if score #zs room matches 6 run fill 30 202 -8 30 202 -6 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 -5 31 201 -4 minecraft:dirt
execute if score #zs room matches 6 run fill 31 202 -5 31 202 -4 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 -4 26 201 -4 minecraft:dirt
execute if score #zs room matches 6 run fill 26 202 -4 26 202 -4 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 -4 30 201 -3 minecraft:dirt
execute if score #zs room matches 6 run fill 30 202 -4 30 202 -3 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 -3 25 201 -3 minecraft:dirt
execute if score #zs room matches 6 run fill 24 202 -3 25 202 -3 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 -3 29 201 -2 minecraft:dirt
execute if score #zs room matches 6 run fill 29 202 -3 29 202 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 -2 28 201 -2 minecraft:dirt
execute if score #zs room matches 6 run fill 25 202 -2 28 202 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 -43 32 202 -43 minecraft:dirt
execute if score #zs room matches 6 run fill 28 203 -43 32 203 -43 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 -42 31 202 -42 minecraft:dirt
execute if score #zs room matches 6 run fill 29 203 -42 31 203 -42 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 -9 28 202 -8 minecraft:dirt
execute if score #zs room matches 6 run fill 28 203 -9 28 203 -8 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 -8 29 202 -8 minecraft:dirt
execute if score #zs room matches 6 run fill 29 203 -8 29 203 -8 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 -5 30 202 -5 minecraft:dirt
execute if score #zs room matches 6 run fill 29 203 -5 30 203 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -4 29 202 -4 minecraft:dirt
execute if score #zs room matches 6 run fill 27 203 -4 29 203 -4 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 -3 28 202 -3 minecraft:dirt
execute if score #zs room matches 6 run fill 26 203 -3 28 203 -3 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 -26 23 206 -26 minecraft:andesite
execute if score #zs room matches 6 run fill 23 207 -26 23 207 -26 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 -28 25 206 -27 minecraft:stone
execute if score #zs room matches 6 run fill 24 207 -28 25 207 -27 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 -27 23 206 -27 minecraft:stone
execute if score #zs room matches 6 run fill 23 207 -27 23 207 -27 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 -26 24 206 -26 minecraft:stone
execute if score #zs room matches 6 run fill 24 207 -26 24 207 -26 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 -48 5 207 -48 minecraft:andesite
execute if score #zs room matches 6 run fill 4 208 -48 5 208 -48 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -25 28 207 -24 minecraft:andesite
execute if score #zs room matches 6 run fill 27 208 -25 28 208 -24 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 -16 29 207 -15 minecraft:andesite
execute if score #zs room matches 6 run fill 28 208 -16 29 208 -15 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -15 27 207 -15 minecraft:andesite
execute if score #zs room matches 6 run fill 27 208 -15 27 208 -15 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 -7 29 207 -7 minecraft:andesite
execute if score #zs room matches 6 run fill 28 208 -7 29 208 -7 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 -49 5 207 -49 minecraft:stone
execute if score #zs room matches 6 run fill 4 208 -49 5 208 -49 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -14 28 207 -14 minecraft:stone
execute if score #zs room matches 6 run fill 27 208 -14 28 208 -14 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -6 29 207 -6 minecraft:stone
execute if score #zs room matches 6 run fill 27 208 -6 29 208 -6 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -5 28 207 -5 minecraft:stone
execute if score #zs room matches 6 run fill 27 208 -5 28 208 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 0 186 -57 5 199 -52 minecraft:stone
execute if score #zs room matches 7 run fill 7 186 -57 14 199 -52 minecraft:stone
execute if score #zs room matches 7 run fill 16 186 -57 20 199 -52 minecraft:stone
execute if score #zs room matches 8 run fill 20 186 -36 24 199 -32 minecraft:stone
execute if score #zs room matches 8 run fill 26 186 -36 32 199 -32 minecraft:stone
execute if score #zs room matches 9 run fill 34 186 -36 39 199 -32 minecraft:stone
execute if score #zs room matches 9 run fill 31 186 -26 39 199 -21 minecraft:stone
execute if score #zs room matches 10 run fill 1 186 -56 4 186 -53 minecraft:dirt
execute if score #zs room matches 10 run fill 1 187 -56 4 188 -53 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 10 run fill 1 189 -56 4 201 -53 minecraft:air
execute if score #zs room matches 10 run fill 8 186 -56 13 186 -53 minecraft:dirt
execute if score #zs room matches 10 run fill 8 187 -56 13 188 -53 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 10 run fill 8 189 -56 13 201 -53 minecraft:air
execute if score #zs room matches 10 run fill 17 186 -56 19 186 -53 minecraft:dirt
execute if score #zs room matches 10 run fill 17 187 -56 19 188 -53 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 10 run fill 17 189 -56 19 201 -53 minecraft:air
execute if score #zs room matches 10 run fill 21 186 -35 23 186 -33 minecraft:dirt
execute if score #zs room matches 10 run fill 21 187 -35 23 188 -33 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 10 run fill 21 189 -35 23 201 -33 minecraft:air
execute if score #zs room matches 10 run fill 27 186 -35 31 186 -33 minecraft:dirt
execute if score #zs room matches 10 run fill 27 187 -35 31 188 -33 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 10 run fill 27 189 -35 31 201 -33 minecraft:air
execute if score #zs room matches 11 run fill 35 186 -35 38 186 -33 minecraft:dirt
execute if score #zs room matches 11 run fill 35 187 -35 38 188 -33 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 11 run fill 35 189 -35 38 201 -33 minecraft:air
execute if score #zs room matches 11 run fill 32 186 -25 38 186 -22 minecraft:dirt
execute if score #zs room matches 11 run fill 32 187 -25 38 188 -22 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 11 run fill 32 189 -25 38 201 -22 minecraft:air
execute if score #zs room matches 11 positioned 19 201 -59 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 11 positioned 32 201 -7 run function rlk:room/prop/p_crates
execute if score #zs room matches 11 positioned 38 201 -8 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 11 positioned 24 201 -23 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 11 positioned 20 203 -48 run function rlk:room/prop/p_boulder
execute if score #zs room matches 11 positioned 8 201 -48 run function rlk:room/prop/p_fence_x
execute if score #zs room matches 11 positioned 10 201 -52 run function rlk:room/prop/p_crates
execute if score #zs room matches 11 positioned 38 201 -21 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 11 positioned 34 201 -39 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 11 positioned 33 201 -19 run function rlk:room/prop/p_crates
execute if score #zs room matches 11 positioned 33 202 -29 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 11 positioned 17 203 -49 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 11 positioned 33 201 -12 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 11 positioned 37 201 -30 run function rlk:room/prop/p_hay
execute if score #zs room matches 11 positioned 18 201 -56 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 11 positioned 38 201 -8 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 29 201 -22 run function rlk:room/prop/p_litter
execute if score #zs room matches 11 positioned 36 201 -19 run function rlk:room/prop/p_litter
execute if score #zs room matches 11 positioned 22 201 -5 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 22 202 -50 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 19 201 -59 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 9 201 -45 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 11 positioned 22 202 -46 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 20 203 -47 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 11 positioned 33 201 -49 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 11 positioned 11 201 -58 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 33 201 -10 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 11 positioned 32 201 -54 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 10 201 -46 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 11 positioned 38 201 -3 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 11 positioned 33 202 -42 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 11 positioned 33 201 -10 run function rlk:room/prop/p_litter
execute if score #zs room matches 11 positioned 36 201 -50 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 23 201 -23 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 11 201 -46 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 24 201 -59 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 11 positioned 33 201 -14 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 11 positioned 24 202 -29 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 30 201 -39 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 22 201 -56 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 11 positioned 26 201 -50 run function rlk:room/prop/p_litter
execute if score #zs room matches 11 positioned 34 201 -34 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 11 positioned 6 201 -57 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 11 positioned 20 201 -54 run function rlk:room/prop/p_litter
execute if score #zs room matches 11 positioned 33 202 -41 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 11 positioned 26 202 -8 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 11 positioned 33 202 -4 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 11 positioned 19 203 -48 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 run setblock 4 209 -49 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock 4 209 -48 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock 23 208 -27 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock 24 208 -27 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock 27 209 -25 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock 27 209 -15 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock 27 209 -6 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock 27 209 -5 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock 28 209 -25 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock 28 209 -24 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock 28 209 -14 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock 28 209 -7 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock 28 209 -6 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock 28 209 -5 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock 29 209 -7 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 12 positioned 28 201 -19 run function rlk:room/prop/p_oak
execute if score #zs room matches 12 positioned 33 201 -16 run function rlk:room/prop/p_oak
return 12
