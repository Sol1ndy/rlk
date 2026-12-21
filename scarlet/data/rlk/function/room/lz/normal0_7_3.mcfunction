# 구역 건설 (normal0_7, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -60 39 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -60 20 212 -41 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -60 39 212 -60 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -59 39 211 -41 minecraft:air
execute if score #zs room matches 1 run fill 21 212 -59 39 212 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 -40 20 212 -21 minecraft:stone
execute if score #zs room matches 2 run fill 39 201 -40 39 212 -21 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -21 38 212 -21 minecraft:stone
execute if score #zs room matches 3 run fill 21 201 -40 38 211 -22 minecraft:air
execute if score #zs room matches 3 run fill 21 212 -40 38 212 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -60 59 200 -41 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 -60 59 212 -41 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -60 58 212 -60 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 -41 58 212 -41 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 -59 58 211 -42 minecraft:air
execute if score #zs room matches 4 run fill 40 212 -59 58 212 -42 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 30 203 -54 31 203 -52 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 46 203 -57 48 203 -55 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 31 203 -48 32 203 -47 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 21 203 -50 25 203 -49 minecraft:moss_block
execute if score #zs room matches 4 run fill 25 203 -39 27 203 -37 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 43 203 -53 44 203 -52 minecraft:gravel
execute if score #zs room matches 4 run fill 53 203 -59 57 203 -58 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 20 208 -57 20 210 -54 minecraft:andesite
execute if score #zs room matches 4 run fill 20 209 -60 20 209 -59 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 20 211 -55 20 213 -51 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 20 202 -53 20 203 -49 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 20 212 -58 20 213 -54 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 20 209 -60 24 211 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill 28 213 -60 29 213 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill 29 205 -60 30 206 -60 minecraft:tuff
execute if score #zs room matches 4 run fill 34 204 -60 37 207 -60 minecraft:cobblestone
execute if score #zs room matches 4 run fill 37 204 -60 38 206 -60 minecraft:andesite
execute if score #zs room matches 4 run fill 33 206 -60 33 209 -60 minecraft:tuff
execute if score #zs room matches 4 run fill 20 203 -29 20 204 -24 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 20 203 -24 20 205 -22 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 20 211 -22 20 212 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 20 202 -38 20 202 -33 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 20 213 -38 20 213 -34 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 212 -32 20 213 -29 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 202 -26 39 203 -23 minecraft:tuff
execute if score #zs room matches 4 run fill 39 201 -35 39 204 -35 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 212 -40 39 212 -37 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 205 -24 39 208 -24 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 213 -29 39 213 -27 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 213 -38 39 213 -36 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 24 204 -21 25 206 -21 minecraft:andesite
execute if score #zs room matches 4 run fill 35 203 -21 37 203 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill 33 212 -21 34 213 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill 27 211 -21 27 211 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 21 201 -21 24 201 -21 minecraft:andesite
execute if score #zs room matches 4 run fill 59 201 -56 59 204 -54 minecraft:moss_block
execute if score #zs room matches 4 run fill 59 206 -50 59 206 -47 minecraft:moss_block
execute if score #zs room matches 4 run fill 59 213 -42 59 213 -42 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 212 -53 59 213 -48 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 210 -53 59 212 -48 minecraft:andesite
execute if score #zs room matches 4 run fill 59 212 -45 59 213 -44 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 40 204 -60 44 205 -60 minecraft:andesite
execute if score #zs room matches 4 run fill 41 211 -60 46 213 -60 minecraft:andesite
execute if score #zs room matches 4 run fill 53 212 -60 55 213 -60 minecraft:andesite
execute if score #zs room matches 4 run fill 41 202 -41 43 203 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 55 202 -41 55 204 -41 minecraft:granite
execute if score #zs room matches 4 run fill 41 202 -41 45 204 -41 minecraft:moss_block
execute if score #zs room matches 4 run fill 53 204 -41 53 205 -41 minecraft:tuff
execute if score #zs room matches 4 run fill 46 208 -41 46 208 -41 minecraft:moss_block
execute if score #zs room matches 4 run fill 41 208 -41 43 211 -41 minecraft:andesite
execute if score #zs room matches 4 run fill 20 213 -60 20 213 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 213 -60 39 213 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 213 -59 39 213 -41 minecraft:air
execute if score #zs room matches 4 run fill 20 213 -40 20 213 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 39 213 -40 39 213 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 213 -21 38 213 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 213 -40 38 213 -22 minecraft:air
execute if score #zs room matches 4 run fill 59 213 -60 59 213 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 213 -60 58 213 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 213 -41 58 213 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 213 -59 58 213 -42 minecraft:air
execute if score #zs room matches 4 run fill 21 201 -59 38 202 -58 minecraft:dirt
execute if score #zs room matches 4 run fill 21 203 -59 38 203 -58 minecraft:podzol
execute if score #zs room matches 4 run fill 43 201 -59 46 202 -50 minecraft:dirt
execute if score #zs room matches 5 run fill 43 203 -59 46 203 -50 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 -59 58 202 -43 minecraft:dirt
execute if score #zs room matches 5 run fill 53 203 -59 58 203 -43 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -57 23 202 -22 minecraft:dirt
execute if score #zs room matches 5 run fill 21 203 -57 23 203 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 -57 33 202 -35 minecraft:dirt
execute if score #zs room matches 6 run fill 26 203 -57 33 203 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 -57 38 202 -47 minecraft:dirt
execute if score #zs room matches 6 run fill 36 203 -57 38 203 -47 minecraft:podzol
execute if score #zs room matches 6 run fill 47 201 -57 52 202 -51 minecraft:dirt
execute if score #zs room matches 6 run fill 47 203 -57 52 203 -51 minecraft:podzol
execute if score #zs room matches 6 run fill 39 201 -56 42 202 -47 minecraft:dirt
execute if score #zs room matches 6 run fill 39 203 -56 42 203 -47 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 -55 25 202 -22 minecraft:dirt
execute if score #zs room matches 6 run fill 24 203 -55 25 203 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 -55 35 202 -34 minecraft:dirt
execute if score #zs room matches 7 run fill 34 203 -55 35 203 -34 minecraft:podzol
execute if score #zs room matches 7 run fill 47 201 -50 47 202 -50 minecraft:dirt
execute if score #zs room matches 7 run fill 47 203 -50 47 203 -50 minecraft:podzol
execute if score #zs room matches 7 run fill 51 201 -50 52 202 -50 minecraft:dirt
execute if score #zs room matches 7 run fill 51 203 -50 52 203 -50 minecraft:podzol
execute if score #zs room matches 7 run fill 43 201 -49 45 202 -49 minecraft:dirt
execute if score #zs room matches 7 run fill 43 203 -49 45 203 -49 minecraft:podzol
execute if score #zs room matches 7 run fill 52 201 -49 52 202 -43 minecraft:dirt
execute if score #zs room matches 7 run fill 52 203 -49 52 203 -43 minecraft:podzol
execute if score #zs room matches 7 run fill 43 201 -48 44 202 -48 minecraft:dirt
execute if score #zs room matches 7 run fill 43 203 -48 44 203 -48 minecraft:podzol
execute if score #zs room matches 7 run fill 43 201 -47 43 202 -46 minecraft:dirt
execute if score #zs room matches 7 run fill 43 203 -47 43 203 -46 minecraft:podzol
execute if score #zs room matches 7 run fill 36 201 -46 36 202 -46 minecraft:dirt
execute if score #zs room matches 7 run fill 36 203 -46 36 203 -46 minecraft:podzol
execute if score #zs room matches 7 run fill 42 201 -46 42 202 -46 minecraft:dirt
execute if score #zs room matches 7 run fill 42 203 -46 42 203 -46 minecraft:podzol
execute if score #zs room matches 7 run fill 43 201 -42 43 202 -42 minecraft:dirt
execute if score #zs room matches 7 run fill 43 203 -42 43 203 -42 minecraft:podzol
execute if score #zs room matches 7 run fill 55 201 -42 58 202 -42 minecraft:dirt
execute if score #zs room matches 7 run fill 55 203 -42 58 203 -42 minecraft:podzol
execute if score #zs room matches 7 run fill 36 201 -40 36 202 -34 minecraft:dirt
execute if score #zs room matches 7 run fill 36 203 -40 36 203 -34 minecraft:podzol
execute if score #zs room matches 7 run fill 37 201 -39 38 202 -34 minecraft:dirt
execute if score #zs room matches 7 run fill 37 203 -39 38 203 -34 minecraft:podzol
execute if score #zs room matches 7 run fill 26 201 -34 29 202 -34 minecraft:dirt
execute if score #zs room matches 7 run fill 26 203 -34 29 203 -34 minecraft:podzol
execute if score #zs room matches 7 run fill 33 201 -34 33 202 -34 minecraft:dirt
execute if score #zs room matches 7 run fill 33 203 -34 33 203 -34 minecraft:podzol
execute if score #zs room matches 7 run fill 26 201 -33 27 202 -32 minecraft:dirt
execute if score #zs room matches 7 run fill 26 203 -33 27 203 -32 minecraft:podzol
execute if score #zs room matches 7 run fill 38 201 -33 38 202 -33 minecraft:dirt
execute if score #zs room matches 7 run fill 38 203 -33 38 203 -33 minecraft:podzol
execute if score #zs room matches 7 run fill 26 201 -31 26 202 -22 minecraft:dirt
execute if score #zs room matches 7 run fill 26 203 -31 26 203 -22 minecraft:podzol
execute if score #zs room matches 7 run fill 27 201 -28 27 202 -22 minecraft:dirt
execute if score #zs room matches 7 run fill 27 203 -28 27 203 -22 minecraft:podzol
execute if score #zs room matches 7 run fill 28 201 -26 35 202 -22 minecraft:dirt
execute if score #zs room matches 7 run fill 28 203 -26 35 203 -22 minecraft:podzol
execute if score #zs room matches 7 run fill 48 201 -50 50 203 -42 minecraft:dirt
execute if score #zs room matches 7 run fill 48 204 -50 50 204 -42 minecraft:podzol
execute if score #zs room matches 7 run fill 46 201 -49 47 203 -42 minecraft:dirt
execute if score #zs room matches 7 run fill 46 204 -49 47 204 -42 minecraft:podzol
execute if score #zs room matches 7 run fill 51 201 -49 51 203 -42 minecraft:dirt
execute if score #zs room matches 7 run fill 51 204 -49 51 204 -42 minecraft:podzol
execute if score #zs room matches 7 run fill 45 201 -48 45 203 -42 minecraft:dirt
execute if score #zs room matches 7 run fill 45 204 -48 45 204 -42 minecraft:podzol
execute if score #zs room matches 7 run fill 44 201 -47 44 203 -42 minecraft:dirt
execute if score #zs room matches 7 run fill 44 204 -47 44 204 -42 minecraft:podzol
execute if score #zs room matches 7 run fill 37 201 -46 41 203 -46 minecraft:dirt
execute if score #zs room matches 7 run fill 37 204 -46 41 204 -46 minecraft:podzol
execute if score #zs room matches 7 run fill 36 201 -45 37 203 -45 minecraft:dirt
execute if score #zs room matches 7 run fill 36 204 -45 37 204 -45 minecraft:podzol
execute if score #zs room matches 7 run fill 41 201 -45 43 203 -45 minecraft:dirt
execute if score #zs room matches 7 run fill 41 204 -45 43 204 -45 minecraft:podzol
execute if score #zs room matches 7 run fill 36 201 -44 36 203 -41 minecraft:dirt
execute if score #zs room matches 7 run fill 36 204 -44 36 204 -41 minecraft:podzol
execute if score #zs room matches 7 run fill 42 201 -44 43 203 -43 minecraft:dirt
execute if score #zs room matches 7 run fill 42 204 -44 43 204 -43 minecraft:podzol
execute if score #zs room matches 7 run fill 42 201 -42 42 203 -42 minecraft:dirt
execute if score #zs room matches 7 run fill 42 204 -42 42 204 -42 minecraft:podzol
execute if score #zs room matches 7 run fill 52 201 -42 54 203 -42 minecraft:dirt
execute if score #zs room matches 7 run fill 52 204 -42 54 204 -42 minecraft:podzol
execute if score #zs room matches 7 run fill 37 201 -41 37 203 -40 minecraft:dirt
execute if score #zs room matches 7 run fill 37 204 -41 37 204 -40 minecraft:podzol
execute if score #zs room matches 7 run fill 38 201 -40 38 203 -40 minecraft:dirt
execute if score #zs room matches 7 run fill 38 204 -40 38 204 -40 minecraft:podzol
execute if score #zs room matches 7 run fill 30 201 -34 32 203 -34 minecraft:dirt
execute if score #zs room matches 7 run fill 30 204 -34 32 204 -34 minecraft:podzol
execute if score #zs room matches 7 run fill 28 201 -33 29 203 -33 minecraft:dirt
execute if score #zs room matches 7 run fill 28 204 -33 29 204 -33 minecraft:podzol
execute if score #zs room matches 7 run fill 33 201 -33 37 203 -33 minecraft:dirt
execute if score #zs room matches 7 run fill 33 204 -33 37 204 -33 minecraft:podzol
execute if score #zs room matches 7 run fill 28 201 -32 28 203 -32 minecraft:dirt
execute if score #zs room matches 7 run fill 28 204 -32 28 204 -32 minecraft:podzol
execute if score #zs room matches 7 run fill 34 201 -32 38 203 -32 minecraft:dirt
execute if score #zs room matches 7 run fill 34 204 -32 38 204 -32 minecraft:podzol
execute if score #zs room matches 7 run fill 27 201 -31 27 203 -29 minecraft:dirt
execute if score #zs room matches 7 run fill 27 204 -31 27 204 -29 minecraft:podzol
execute if score #zs room matches 7 run fill 37 201 -31 38 203 -31 minecraft:dirt
execute if score #zs room matches 7 run fill 37 204 -31 38 204 -31 minecraft:podzol
execute if score #zs room matches 7 run fill 28 201 -28 28 203 -27 minecraft:dirt
execute if score #zs room matches 7 run fill 28 204 -28 28 204 -27 minecraft:podzol
execute if score #zs room matches 7 run fill 29 201 -27 35 203 -27 minecraft:dirt
execute if score #zs room matches 7 run fill 29 204 -27 35 204 -27 minecraft:podzol
execute if score #zs room matches 7 run fill 36 201 -26 36 203 -22 minecraft:dirt
execute if score #zs room matches 7 run fill 36 204 -26 36 204 -22 minecraft:podzol
execute if score #zs room matches 7 run fill 37 201 -23 38 203 -22 minecraft:dirt
execute if score #zs room matches 7 run fill 37 204 -23 38 204 -22 minecraft:podzol
execute if score #zs room matches 7 run fill 38 201 -45 40 204 -42 minecraft:dirt
execute if score #zs room matches 8 run fill 38 205 -45 40 205 -42 minecraft:podzol
execute if score #zs room matches 8 run fill 37 201 -44 37 204 -42 minecraft:dirt
execute if score #zs room matches 8 run fill 37 205 -44 37 205 -42 minecraft:podzol
execute if score #zs room matches 8 run fill 41 201 -44 41 204 -42 minecraft:dirt
execute if score #zs room matches 8 run fill 41 205 -44 41 205 -42 minecraft:podzol
execute if score #zs room matches 8 run fill 38 201 -41 39 204 -41 minecraft:dirt
execute if score #zs room matches 8 run fill 38 205 -41 39 205 -41 minecraft:podzol
execute if score #zs room matches 8 run fill 30 201 -33 32 204 -33 minecraft:dirt
execute if score #zs room matches 8 run fill 30 205 -33 32 205 -33 minecraft:podzol
execute if score #zs room matches 8 run fill 29 201 -32 30 204 -32 minecraft:dirt
execute if score #zs room matches 8 run fill 29 205 -32 30 205 -32 minecraft:podzol
execute if score #zs room matches 8 run fill 32 201 -32 33 204 -32 minecraft:dirt
execute if score #zs room matches 8 run fill 32 205 -32 33 205 -32 minecraft:podzol
execute if score #zs room matches 8 run fill 28 201 -31 29 204 -31 minecraft:dirt
execute if score #zs room matches 8 run fill 28 205 -31 29 205 -31 minecraft:podzol
execute if score #zs room matches 8 run fill 33 201 -31 36 204 -31 minecraft:dirt
execute if score #zs room matches 8 run fill 33 205 -31 36 205 -31 minecraft:podzol
execute if score #zs room matches 8 run fill 28 201 -30 28 204 -29 minecraft:dirt
execute if score #zs room matches 8 run fill 28 205 -30 28 205 -29 minecraft:podzol
execute if score #zs room matches 8 run fill 34 201 -30 38 204 -30 minecraft:dirt
execute if score #zs room matches 8 run fill 34 205 -30 38 205 -30 minecraft:podzol
execute if score #zs room matches 8 run fill 29 201 -29 29 204 -28 minecraft:dirt
execute if score #zs room matches 8 run fill 29 205 -29 29 205 -28 minecraft:podzol
execute if score #zs room matches 8 run fill 33 201 -29 37 204 -28 minecraft:dirt
execute if score #zs room matches 8 run fill 33 205 -29 37 205 -28 minecraft:podzol
execute if score #zs room matches 8 run fill 30 201 -28 32 204 -28 minecraft:dirt
execute if score #zs room matches 8 run fill 30 205 -28 32 205 -28 minecraft:podzol
execute if score #zs room matches 8 run fill 36 201 -27 37 204 -27 minecraft:dirt
execute if score #zs room matches 8 run fill 36 205 -27 37 205 -27 minecraft:podzol
execute if score #zs room matches 8 run fill 37 201 -26 37 204 -24 minecraft:dirt
execute if score #zs room matches 8 run fill 37 205 -26 37 205 -24 minecraft:podzol
execute if score #zs room matches 8 run fill 31 201 -32 31 205 -29 minecraft:dirt
execute if score #zs room matches 8 run fill 31 206 -32 31 206 -29 minecraft:podzol
execute if score #zs room matches 8 run fill 30 201 -31 30 205 -29 minecraft:dirt
execute if score #zs room matches 8 run fill 30 206 -31 30 206 -29 minecraft:podzol
execute if score #zs room matches 8 run fill 32 201 -31 32 205 -29 minecraft:dirt
execute if score #zs room matches 8 run fill 32 206 -31 32 206 -29 minecraft:podzol
execute if score #zs room matches 8 run fill 29 201 -30 29 205 -30 minecraft:dirt
execute if score #zs room matches 8 run fill 29 206 -30 29 206 -30 minecraft:podzol
execute if score #zs room matches 8 run fill 33 201 -30 33 205 -30 minecraft:dirt
execute if score #zs room matches 8 run fill 33 206 -30 33 206 -30 minecraft:podzol
execute if score #zs room matches 8 run fill 34 201 -57 35 208 -56 minecraft:stone
execute if score #zs room matches 8 run fill 34 209 -57 35 209 -56 minecraft:podzol
execute if score #zs room matches 8 run fill 39 201 -59 42 209 -57 minecraft:andesite
execute if score #zs room matches 8 run fill 39 210 -59 42 210 -57 minecraft:podzol
execute if score #zs room matches 8 run fill 47 201 -59 50 210 -59 minecraft:andesite
execute if score #zs room matches 8 run fill 47 211 -59 50 211 -59 minecraft:podzol
execute if score #zs room matches 8 run fill 48 201 -58 52 210 -58 minecraft:andesite
execute if score #zs room matches 8 run fill 48 211 -58 52 211 -58 minecraft:podzol
execute if score #zs room matches 8 run fill 24 201 -57 25 210 -57 minecraft:andesite
execute if score #zs room matches 8 run fill 24 211 -57 25 211 -57 minecraft:podzol
execute if score #zs room matches 8 run fill 51 201 -59 52 210 -59 minecraft:stone
execute if score #zs room matches 8 run fill 51 211 -59 52 211 -59 minecraft:podzol
execute if score #zs room matches 8 run fill 47 201 -58 47 210 -58 minecraft:stone
execute if score #zs room matches 8 run fill 47 211 -58 47 211 -58 minecraft:podzol
execute if score #zs room matches 8 run fill 24 201 -56 25 210 -56 minecraft:stone
execute if score #zs room matches 8 run fill 24 211 -56 25 211 -56 minecraft:podzol
execute if score #zs room matches 8 run fill 38 201 -29 38 210 -24 minecraft:stone
execute if score #zs room matches 8 run fill 38 211 -29 38 211 -24 minecraft:podzol
execute if score #zs room matches 8 positioned 29 204 -38 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 8 positioned 55 204 -48 run function rlk:room/prop/p_hay
execute if score #zs room matches 8 positioned 26 204 -43 run function rlk:room/prop/p_lantern
execute if score #zs room matches 8 positioned 23 204 -30 run function rlk:room/prop/p_crates
execute if score #zs room matches 8 positioned 25 204 -41 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 8 positioned 21 204 -52 run function rlk:room/prop/p_boulder
execute if score #zs room matches 8 positioned 30 206 -33 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 36 204 -46 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned 30 204 -54 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 31 207 -31 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 44 205 -45 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 38 205 -32 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned 35 204 -39 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 22 204 -37 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 58 204 -43 run function rlk:room/prop/p_litter
execute if score #zs room matches 8 positioned 39 204 -48 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned 30 204 -53 run function rlk:room/prop/p_litter
execute if score #zs room matches 8 positioned 51 204 -51 run function rlk:room/prop/p_litter
execute if score #zs room matches 8 positioned 41 204 -52 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 58 204 -48 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned 43 204 -58 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 32 204 -43 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned 21 204 -29 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned 54 204 -55 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned 41 205 -46 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 35 204 -43 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 46 204 -51 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 35 204 -50 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 31 204 -44 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 run setblock 24 212 -57 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 24 212 -56 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 25 212 -57 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 25 212 -56 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 34 210 -57 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 34 210 -56 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 35 210 -56 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 38 212 -26 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 38 212 -24 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 39 211 -59 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 39 211 -58 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 39 211 -57 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 40 211 -59 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 40 211 -57 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 41 211 -59 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 41 211 -57 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 42 211 -59 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 42 211 -58 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 42 211 -57 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 47 212 -59 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 48 212 -59 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 48 212 -58 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 49 212 -59 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 49 212 -58 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 50 212 -58 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 51 212 -58 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 52 212 -59 minecraft:azalea_leaves[persistent=true] keep
return 9
