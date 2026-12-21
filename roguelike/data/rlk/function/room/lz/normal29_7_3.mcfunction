# 구역 건설 (normal29_7, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -60 19 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -60 19 215 -41 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -59 18 215 -41 minecraft:air
execute if score #zs room matches 3 run fill 1 214 -59 18 214 -41 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 5 run fill 0 201 -40 19 215 -21 minecraft:stone
execute if score #zs room matches 6 run fill 1 201 -40 19 215 -22 minecraft:air
execute if score #zs room matches 7 run fill 1 214 -40 19 214 -22 minecraft:light[level=15]
execute if score #zs room matches 8 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 9 run fill 20 201 -40 39 215 -21 minecraft:stone
execute if score #zs room matches 10 run fill 20 201 -39 38 215 -22 minecraft:air
execute if score #zs room matches 11 run fill 20 214 -39 38 214 -22 minecraft:light[level=15]
execute if score #zs room matches 12 run fill 4 205 -47 7 205 -44 minecraft:gravel
execute if score #zs room matches 12 run fill 21 205 -27 25 205 -24 minecraft:gravel
execute if score #zs room matches 12 run fill 28 205 -30 31 205 -29 minecraft:gravel
execute if score #zs room matches 12 run fill 30 205 -25 31 205 -24 minecraft:rooted_dirt
execute if score #zs room matches 12 run fill 25 205 -39 27 205 -36 minecraft:coarse_dirt
execute if score #zs room matches 12 run fill 27 205 -34 29 205 -32 minecraft:rooted_dirt
execute if score #zs room matches 12 run fill 7 205 -50 8 205 -49 minecraft:coarse_dirt
execute if score #zs room matches 12 run fill 0 202 -56 0 204 -53 minecraft:moss_block
execute if score #zs room matches 12 run fill 0 201 -53 0 201 -49 minecraft:andesite
execute if score #zs room matches 12 run fill 0 212 -48 0 214 -48 minecraft:granite
execute if score #zs room matches 12 run fill 0 208 -58 0 210 -55 minecraft:mossy_cobblestone
execute if score #zs room matches 12 run fill 0 213 -48 0 215 -47 minecraft:tuff
execute if score #zs room matches 12 run fill 0 215 -60 0 215 -55 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 12 run fill 19 205 -45 19 207 -42 minecraft:cobblestone
execute if score #zs room matches 12 run fill 19 214 -49 19 215 -48 minecraft:andesite
execute if score #zs room matches 12 run fill 19 209 -56 19 212 -51 minecraft:andesite
execute if score #zs room matches 12 run fill 19 201 -52 19 204 -47 minecraft:tuff
execute if score #zs room matches 12 run fill 19 209 -52 19 210 -51 minecraft:moss_block
execute if score #zs room matches 12 run fill 19 214 -45 19 215 -42 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 12 run fill 7 214 -60 12 215 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 12 run fill 11 208 -60 15 211 -60 minecraft:moss_block
execute if score #zs room matches 12 run fill 15 202 -60 19 202 -60 minecraft:cobblestone
execute if score #zs room matches 12 run fill 13 213 -60 14 215 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 12 run fill 9 205 -60 12 206 -60 minecraft:tuff
execute if score #zs room matches 12 run fill 0 208 -60 4 211 -60 minecraft:moss_block
execute if score #zs room matches 12 run fill 0 203 -35 0 206 -35 minecraft:mossy_cobblestone
execute if score #zs room matches 12 run fill 0 209 -33 0 212 -32 minecraft:andesite
execute if score #zs room matches 12 run fill 0 215 -32 0 215 -32 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 12 run fill 0 206 -34 0 208 -29 minecraft:moss_block
execute if score #zs room matches 12 run fill 0 211 -24 0 211 -22 minecraft:andesite
execute if score #zs room matches 12 run fill 0 211 -35 0 211 -31 minecraft:mossy_cobblestone
execute if score #zs room matches 12 run fill 8 210 -21 10 212 -21 minecraft:moss_block
execute if score #zs room matches 12 run fill 12 214 -21 15 215 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 12 run fill 13 205 -21 18 205 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 12 run fill 11 213 -21 15 215 -21 minecraft:moss_block
execute if score #zs room matches 12 run fill 11 213 -21 16 215 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 12 run fill 39 215 -28 39 215 -28 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 12 run fill 39 201 -34 39 202 -30 minecraft:andesite
execute if score #zs room matches 12 run fill 39 207 -39 39 210 -34 minecraft:granite
execute if score #zs room matches 12 run fill 39 205 -29 39 205 -28 minecraft:andesite
execute if score #zs room matches 12 run fill 21 213 -40 21 214 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 12 run fill 30 208 -40 35 211 -40 minecraft:moss_block
execute if score #zs room matches 12 run fill 31 204 -40 35 207 -40 minecraft:moss_block
execute if score #zs room matches 12 run fill 26 214 -21 29 215 -21 minecraft:andesite
execute if score #zs room matches 12 run fill 28 210 -21 29 212 -21 minecraft:cobblestone
execute if score #zs room matches 12 run fill 23 213 -21 27 215 -21 minecraft:granite
execute if score #zs room matches 12 run fill 35 210 -21 38 210 -21 minecraft:moss_block
execute if score #zs room matches 12 run fill 34 214 -21 39 215 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 12 run fill 1 201 -59 9 204 -59 minecraft:dirt
execute if score #zs room matches 12 run fill 1 205 -59 9 205 -59 minecraft:podzol
execute if score #zs room matches 12 run fill 17 201 -59 18 204 -59 minecraft:dirt
execute if score #zs room matches 12 run fill 17 205 -59 18 205 -59 minecraft:podzol
execute if score #zs room matches 12 run fill 1 201 -58 8 204 -57 minecraft:dirt
execute if score #zs room matches 12 run fill 1 205 -58 8 205 -57 minecraft:podzol
execute if score #zs room matches 12 run fill 18 201 -58 18 204 -57 minecraft:dirt
execute if score #zs room matches 12 run fill 18 205 -58 18 205 -57 minecraft:podzol
execute if score #zs room matches 12 run fill 1 201 -56 7 204 -39 minecraft:dirt
execute if score #zs room matches 12 run fill 1 205 -56 7 205 -39 minecraft:podzol
execute if score #zs room matches 12 run fill 8 201 -53 8 204 -40 minecraft:dirt
execute if score #zs room matches 12 run fill 8 205 -53 8 205 -40 minecraft:podzol
execute if score #zs room matches 12 run fill 18 201 -53 18 204 -49 minecraft:dirt
execute if score #zs room matches 12 run fill 18 205 -53 18 205 -49 minecraft:podzol
execute if score #zs room matches 12 run fill 9 201 -51 9 204 -46 minecraft:dirt
execute if score #zs room matches 12 run fill 9 205 -51 9 205 -46 minecraft:podzol
execute if score #zs room matches 12 run fill 17 201 -51 17 204 -50 minecraft:dirt
execute if score #zs room matches 12 run fill 17 205 -51 17 205 -50 minecraft:podzol
execute if score #zs room matches 12 run fill 10 201 -50 11 204 -50 minecraft:dirt
execute if score #zs room matches 12 run fill 10 205 -50 11 205 -50 minecraft:podzol
execute if score #zs room matches 12 run fill 16 201 -50 16 204 -50 minecraft:dirt
execute if score #zs room matches 12 run fill 16 205 -50 16 205 -50 minecraft:podzol
execute if score #zs room matches 12 run fill 10 201 -49 10 204 -48 minecraft:dirt
execute if score #zs room matches 12 run fill 10 205 -49 10 205 -48 minecraft:podzol
execute if score #zs room matches 12 run fill 9 201 -44 9 204 -40 minecraft:dirt
execute if score #zs room matches 12 run fill 9 205 -44 9 205 -40 minecraft:podzol
execute if score #zs room matches 12 run fill 10 201 -43 10 204 -41 minecraft:dirt
execute if score #zs room matches 12 run fill 10 205 -43 10 205 -41 minecraft:podzol
execute if score #zs room matches 12 run fill 18 201 -43 18 204 -39 minecraft:dirt
execute if score #zs room matches 12 run fill 18 205 -43 18 205 -39 minecraft:podzol
execute if score #zs room matches 12 run fill 11 201 -42 12 204 -41 minecraft:dirt
execute if score #zs room matches 12 run fill 11 205 -42 12 205 -41 minecraft:podzol
execute if score #zs room matches 12 run fill 16 201 -42 17 204 -41 minecraft:dirt
execute if score #zs room matches 12 run fill 16 205 -42 17 205 -41 minecraft:podzol
execute if score #zs room matches 12 run fill 13 201 -41 15 204 -41 minecraft:dirt
execute if score #zs room matches 12 run fill 13 205 -41 15 205 -41 minecraft:podzol
execute if score #zs room matches 12 run fill 17 201 -40 17 204 -38 minecraft:dirt
execute if score #zs room matches 12 run fill 17 205 -40 17 205 -38 minecraft:podzol
execute if score #zs room matches 12 run fill 19 201 -40 19 204 -40 minecraft:dirt
execute if score #zs room matches 12 run fill 19 205 -40 19 205 -40 minecraft:podzol
execute if score #zs room matches 12 run fill 22 201 -39 31 204 -39 minecraft:dirt
execute if score #zs room matches 12 run fill 22 205 -39 31 205 -39 minecraft:podzol
execute if score #zs room matches 12 run fill 1 201 -38 1 204 -38 minecraft:dirt
execute if score #zs room matches 12 run fill 1 205 -38 1 205 -38 minecraft:podzol
execute if score #zs room matches 12 run fill 22 201 -38 30 204 -33 minecraft:dirt
execute if score #zs room matches 12 run fill 22 205 -38 30 205 -33 minecraft:podzol
execute if score #zs room matches 12 run fill 31 201 -37 31 204 -23 minecraft:dirt
execute if score #zs room matches 12 run fill 31 205 -37 31 205 -23 minecraft:podzol
execute if score #zs room matches 12 run fill 9 201 -36 16 204 -22 minecraft:dirt
execute if score #zs room matches 12 run fill 9 205 -36 16 205 -22 minecraft:podzol
execute if score #zs room matches 12 run fill 34 201 -36 38 204 -22 minecraft:dirt
execute if score #zs room matches 12 run fill 34 205 -36 38 205 -22 minecraft:podzol
execute if score #zs room matches 12 run fill 32 201 -35 32 204 -23 minecraft:dirt
execute if score #zs room matches 12 run fill 32 205 -35 32 205 -23 minecraft:podzol
execute if score #zs room matches 12 run fill 6 201 -34 8 204 -22 minecraft:dirt
execute if score #zs room matches 12 run fill 6 205 -34 8 205 -22 minecraft:podzol
execute if score #zs room matches 12 run fill 33 201 -34 33 204 -22 minecraft:dirt
execute if score #zs room matches 12 run fill 33 205 -34 33 205 -22 minecraft:podzol
execute if score #zs room matches 12 run fill 3 201 -33 5 204 -22 minecraft:dirt
execute if score #zs room matches 12 run fill 3 205 -33 5 205 -22 minecraft:podzol
execute if score #zs room matches 12 run fill 17 201 -33 17 204 -22 minecraft:dirt
execute if score #zs room matches 12 run fill 17 205 -33 17 205 -22 minecraft:podzol
execute if score #zs room matches 12 run fill 1 201 -32 1 204 -22 minecraft:dirt
execute if score #zs room matches 12 run fill 1 205 -32 1 205 -22 minecraft:podzol
execute if score #zs room matches 12 run fill 25 201 -32 30 204 -32 minecraft:dirt
execute if score #zs room matches 12 run fill 25 205 -32 30 205 -32 minecraft:podzol
execute if score #zs room matches 12 run fill 2 201 -31 2 204 -22 minecraft:dirt
execute if score #zs room matches 12 run fill 2 205 -31 2 205 -22 minecraft:podzol
execute if score #zs room matches 12 run fill 18 201 -31 18 204 -22 minecraft:dirt
execute if score #zs room matches 12 run fill 18 205 -31 18 205 -22 minecraft:podzol
execute if score #zs room matches 12 run fill 26 201 -31 30 204 -23 minecraft:dirt
execute if score #zs room matches 12 run fill 26 205 -31 30 205 -23 minecraft:podzol
execute if score #zs room matches 12 run fill 19 201 -30 22 204 -22 minecraft:dirt
execute if score #zs room matches 12 run fill 19 205 -30 22 205 -22 minecraft:podzol
execute if score #zs room matches 12 run fill 25 201 -29 25 204 -22 minecraft:dirt
execute if score #zs room matches 12 run fill 25 205 -29 25 205 -22 minecraft:podzol
execute if score #zs room matches 12 run fill 23 201 -28 24 204 -22 minecraft:dirt
execute if score #zs room matches 13 run fill 23 205 -28 24 205 -22 minecraft:podzol
execute if score #zs room matches 14 run fill 26 201 -22 29 204 -22 minecraft:dirt
execute if score #zs room matches 15 run fill 26 205 -22 29 205 -22 minecraft:podzol
execute if score #zs room matches 16 run fill 10 201 -59 16 205 -59 minecraft:dirt
execute if score #zs room matches 17 run fill 10 206 -59 16 206 -59 minecraft:podzol
execute if score #zs room matches 18 run fill 9 201 -58 11 205 -58 minecraft:dirt
execute if score #zs room matches 19 run fill 9 206 -58 11 206 -58 minecraft:podzol
execute if score #zs room matches 20 run fill 15 201 -58 17 205 -58 minecraft:dirt
execute if score #zs room matches 21 run fill 15 206 -58 17 206 -58 minecraft:podzol
execute if score #zs room matches 22 run fill 9 201 -57 10 205 -57 minecraft:dirt
execute if score #zs room matches 23 run fill 9 206 -57 10 206 -57 minecraft:podzol
execute if score #zs room matches 24 run fill 16 201 -57 17 205 -57 minecraft:dirt
execute if score #zs room matches 25 run fill 16 206 -57 17 206 -57 minecraft:podzol
execute if score #zs room matches 26 run fill 8 201 -56 9 205 -54 minecraft:dirt
execute if score #zs room matches 27 run fill 8 206 -56 9 206 -54 minecraft:podzol
execute if score #zs room matches 28 run fill 17 201 -56 18 205 -54 minecraft:dirt
execute if score #zs room matches 29 run fill 17 206 -56 18 206 -54 minecraft:podzol
execute if score #zs room matches 30 run fill 9 201 -53 10 205 -52 minecraft:dirt
execute if score #zs room matches 31 run fill 9 206 -53 10 206 -52 minecraft:podzol
execute if score #zs room matches 32 run fill 16 201 -53 17 205 -52 minecraft:dirt
execute if score #zs room matches 33 run fill 16 206 -53 17 206 -52 minecraft:podzol
execute if score #zs room matches 34 run fill 11 201 -52 11 205 -51 minecraft:dirt
execute if score #zs room matches 34 run fill 11 206 -52 11 206 -51 minecraft:podzol
execute if score #zs room matches 34 run fill 15 201 -52 15 205 -49 minecraft:dirt
execute if score #zs room matches 35 run fill 15 206 -52 15 206 -49 minecraft:podzol
execute if score #zs room matches 35 run fill 10 201 -51 10 205 -51 minecraft:dirt
execute if score #zs room matches 35 run fill 10 206 -51 10 206 -51 minecraft:podzol
execute if score #zs room matches 35 run fill 12 201 -51 14 205 -49 minecraft:dirt
execute if score #zs room matches 35 run fill 12 206 -51 14 206 -49 minecraft:podzol
execute if score #zs room matches 35 run fill 16 201 -51 16 205 -51 minecraft:dirt
execute if score #zs room matches 35 run fill 16 206 -51 16 206 -51 minecraft:podzol
execute if score #zs room matches 35 run fill 11 201 -49 11 205 -46 minecraft:dirt
execute if score #zs room matches 35 run fill 11 206 -49 11 206 -46 minecraft:podzol
execute if score #zs room matches 35 run fill 16 201 -49 17 205 -49 minecraft:dirt
execute if score #zs room matches 35 run fill 16 206 -49 17 206 -49 minecraft:podzol
execute if score #zs room matches 35 run fill 12 201 -48 12 205 -48 minecraft:dirt
execute if score #zs room matches 35 run fill 12 206 -48 12 206 -48 minecraft:podzol
execute if score #zs room matches 35 run fill 16 201 -48 16 205 -48 minecraft:dirt
execute if score #zs room matches 35 run fill 16 206 -48 16 206 -48 minecraft:podzol
execute if score #zs room matches 35 run fill 10 201 -47 10 205 -47 minecraft:dirt
execute if score #zs room matches 35 run fill 10 206 -47 10 206 -47 minecraft:podzol
execute if score #zs room matches 35 run fill 11 201 -44 12 205 -43 minecraft:dirt
execute if score #zs room matches 35 run fill 11 206 -44 12 206 -43 minecraft:podzol
execute if score #zs room matches 35 run fill 16 201 -44 16 205 -43 minecraft:dirt
execute if score #zs room matches 35 run fill 16 206 -44 16 206 -43 minecraft:podzol
execute if score #zs room matches 35 run fill 13 201 -43 15 205 -42 minecraft:dirt
execute if score #zs room matches 35 run fill 13 206 -43 15 206 -42 minecraft:podzol
execute if score #zs room matches 35 run fill 17 201 -43 17 205 -43 minecraft:dirt
execute if score #zs room matches 35 run fill 17 206 -43 17 206 -43 minecraft:podzol
execute if score #zs room matches 35 run fill 8 201 -39 8 205 -35 minecraft:dirt
execute if score #zs room matches 35 run fill 8 206 -39 8 206 -35 minecraft:podzol
execute if score #zs room matches 35 run fill 19 201 -39 21 205 -39 minecraft:dirt
execute if score #zs room matches 35 run fill 19 206 -39 21 206 -39 minecraft:podzol
execute if score #zs room matches 35 run fill 32 201 -39 38 205 -37 minecraft:dirt
execute if score #zs room matches 35 run fill 32 206 -39 38 206 -37 minecraft:podzol
execute if score #zs room matches 35 run fill 2 201 -38 7 205 -35 minecraft:dirt
execute if score #zs room matches 35 run fill 2 206 -38 7 206 -35 minecraft:podzol
execute if score #zs room matches 35 run fill 18 201 -38 19 205 -38 minecraft:dirt
execute if score #zs room matches 35 run fill 18 206 -38 19 206 -38 minecraft:podzol
execute if score #zs room matches 35 run fill 21 201 -38 21 205 -33 minecraft:dirt
execute if score #zs room matches 35 run fill 21 206 -38 21 206 -33 minecraft:podzol
execute if score #zs room matches 35 run fill 31 201 -38 31 205 -38 minecraft:dirt
execute if score #zs room matches 35 run fill 31 206 -38 31 206 -38 minecraft:podzol
execute if score #zs room matches 35 run fill 1 201 -37 1 205 -33 minecraft:dirt
execute if score #zs room matches 35 run fill 1 206 -37 1 206 -33 minecraft:podzol
execute if score #zs room matches 35 run fill 17 201 -37 18 205 -37 minecraft:dirt
execute if score #zs room matches 35 run fill 17 206 -37 18 206 -37 minecraft:podzol
execute if score #zs room matches 35 run fill 17 201 -36 17 205 -34 minecraft:dirt
execute if score #zs room matches 35 run fill 17 206 -36 17 206 -34 minecraft:podzol
execute if score #zs room matches 35 run fill 32 201 -36 33 205 -36 minecraft:dirt
execute if score #zs room matches 35 run fill 32 206 -36 33 206 -36 minecraft:podzol
execute if score #zs room matches 35 run fill 33 201 -35 33 205 -35 minecraft:dirt
execute if score #zs room matches 35 run fill 33 206 -35 33 206 -35 minecraft:podzol
execute if score #zs room matches 35 run fill 2 201 -34 5 205 -34 minecraft:dirt
execute if score #zs room matches 35 run fill 2 206 -34 5 206 -34 minecraft:podzol
execute if score #zs room matches 35 run fill 2 201 -33 2 205 -32 minecraft:dirt
execute if score #zs room matches 35 run fill 2 206 -33 2 206 -32 minecraft:podzol
execute if score #zs room matches 35 run fill 18 201 -33 18 205 -32 minecraft:dirt
execute if score #zs room matches 35 run fill 18 206 -33 18 206 -32 minecraft:podzol
execute if score #zs room matches 35 run fill 19 201 -32 19 205 -31 minecraft:dirt
execute if score #zs room matches 35 run fill 19 206 -32 19 206 -31 minecraft:podzol
execute if score #zs room matches 35 run fill 22 201 -32 24 205 -32 minecraft:dirt
execute if score #zs room matches 35 run fill 22 206 -32 24 206 -32 minecraft:podzol
execute if score #zs room matches 35 run fill 20 201 -31 23 205 -31 minecraft:dirt
execute if score #zs room matches 35 run fill 20 206 -31 23 206 -31 minecraft:podzol
execute if score #zs room matches 35 run fill 9 201 -39 9 206 -39 minecraft:andesite
execute if score #zs room matches 35 run fill 9 207 -39 9 207 -39 minecraft:podzol
execute if score #zs room matches 35 run fill 9 201 -37 9 206 -37 minecraft:andesite
execute if score #zs room matches 35 run fill 9 207 -37 9 207 -37 minecraft:podzol
execute if score #zs room matches 35 run fill 12 201 -58 14 206 -52 minecraft:dirt
execute if score #zs room matches 35 run fill 12 207 -58 14 207 -52 minecraft:podzol
execute if score #zs room matches 35 run fill 11 201 -57 11 206 -53 minecraft:dirt
execute if score #zs room matches 35 run fill 11 207 -57 11 207 -53 minecraft:podzol
execute if score #zs room matches 35 run fill 15 201 -57 15 206 -53 minecraft:dirt
execute if score #zs room matches 35 run fill 15 207 -57 15 207 -53 minecraft:podzol
execute if score #zs room matches 35 run fill 10 201 -56 10 206 -54 minecraft:dirt
execute if score #zs room matches 35 run fill 10 207 -56 10 207 -54 minecraft:podzol
execute if score #zs room matches 35 run fill 16 201 -56 16 206 -54 minecraft:dirt
execute if score #zs room matches 35 run fill 16 207 -56 16 207 -54 minecraft:podzol
execute if score #zs room matches 35 run fill 13 201 -48 15 206 -44 minecraft:dirt
execute if score #zs room matches 36 run fill 13 207 -48 15 207 -44 minecraft:podzol
execute if score #zs room matches 36 run fill 12 201 -47 12 206 -45 minecraft:dirt
execute if score #zs room matches 36 run fill 12 207 -47 12 207 -45 minecraft:podzol
execute if score #zs room matches 36 run fill 16 201 -47 16 206 -45 minecraft:dirt
execute if score #zs room matches 36 run fill 16 207 -47 16 207 -45 minecraft:podzol
execute if score #zs room matches 36 run fill 9 201 -38 9 206 -38 minecraft:dirt
execute if score #zs room matches 36 run fill 9 207 -38 9 207 -38 minecraft:podzol
execute if score #zs room matches 36 run fill 20 201 -38 20 206 -32 minecraft:dirt
execute if score #zs room matches 36 run fill 20 207 -38 20 207 -32 minecraft:podzol
execute if score #zs room matches 36 run fill 19 201 -37 19 206 -33 minecraft:dirt
execute if score #zs room matches 36 run fill 19 207 -37 19 207 -33 minecraft:podzol
execute if score #zs room matches 36 run fill 18 201 -36 18 206 -34 minecraft:dirt
execute if score #zs room matches 36 run fill 18 207 -36 18 207 -34 minecraft:podzol
execute if score #zs room matches 36 run fill 21 201 -32 21 206 -32 minecraft:dirt
execute if score #zs room matches 36 run fill 21 207 -32 21 207 -32 minecraft:podzol
execute if score #zs room matches 36 run fill 10 201 -40 11 207 -37 minecraft:andesite
execute if score #zs room matches 36 run fill 10 208 -40 11 208 -37 minecraft:podzol
execute if score #zs room matches 36 run fill 15 201 -40 16 207 -39 minecraft:andesite
execute if score #zs room matches 36 run fill 15 208 -40 16 208 -39 minecraft:podzol
execute if score #zs room matches 36 run fill 12 201 -38 14 207 -37 minecraft:andesite
execute if score #zs room matches 36 run fill 12 208 -38 14 208 -37 minecraft:podzol
execute if score #zs room matches 36 run fill 12 201 -40 14 207 -39 minecraft:stone
execute if score #zs room matches 36 run fill 12 208 -40 14 208 -39 minecraft:podzol
execute if score #zs room matches 36 run fill 15 201 -38 16 207 -37 minecraft:stone
execute if score #zs room matches 36 run fill 15 208 -38 16 208 -37 minecraft:podzol
execute if score #zs room matches 36 run fill 10 201 -46 10 211 -45 minecraft:andesite
execute if score #zs room matches 36 run fill 10 212 -46 10 212 -45 minecraft:podzol
execute if score #zs room matches 36 run fill 9 201 -45 9 211 -45 minecraft:andesite
execute if score #zs room matches 36 run fill 9 212 -45 9 212 -45 minecraft:podzol
execute if score #zs room matches 36 run fill 11 201 -45 11 211 -45 minecraft:andesite
execute if score #zs room matches 36 run fill 11 212 -45 11 212 -45 minecraft:podzol
execute if score #zs room matches 36 run fill 10 201 -44 10 211 -44 minecraft:stone
execute if score #zs room matches 36 run fill 10 212 -44 10 212 -44 minecraft:podzol
execute if score #zs room matches 36 run fill 17 201 -48 17 212 -47 minecraft:andesite
execute if score #zs room matches 36 run fill 17 213 -48 17 213 -47 minecraft:podzol
execute if score #zs room matches 36 run fill 23 201 -30 23 212 -29 minecraft:andesite
execute if score #zs room matches 36 run fill 23 213 -30 23 213 -29 minecraft:podzol
execute if score #zs room matches 36 run fill 18 201 -48 18 212 -44 minecraft:stone
execute if score #zs room matches 36 run fill 18 213 -48 18 213 -44 minecraft:podzol
execute if score #zs room matches 36 run fill 17 201 -46 17 212 -44 minecraft:stone
execute if score #zs room matches 36 run fill 17 213 -46 17 213 -44 minecraft:podzol
execute if score #zs room matches 36 run fill 24 201 -31 25 212 -30 minecraft:stone
execute if score #zs room matches 36 run fill 24 213 -31 25 213 -30 minecraft:podzol
execute if score #zs room matches 36 run fill 24 201 -29 24 212 -29 minecraft:stone
execute if score #zs room matches 36 run fill 24 213 -29 24 213 -29 minecraft:podzol
execute if score #zs room matches 36 run fill 30 201 -22 32 212 -22 minecraft:stone
execute if score #zs room matches 36 run fill 30 213 -22 32 213 -22 minecraft:podzol
execute if score #zs room matches 36 positioned 1 207 -37 run function rlk:room/prop/p_boulder
execute if score #zs room matches 36 positioned 1 206 -23 run function rlk:room/prop/p_boulder
execute if score #zs room matches 36 positioned 29 206 -37 run function rlk:room/prop/p_boulder
execute if score #zs room matches 36 positioned 15 207 -52 run function rlk:room/prop/p_hay
execute if score #zs room matches 36 positioned 30 206 -32 run function rlk:room/prop/p_fence_x
execute if score #zs room matches 36 positioned 7 206 -31 run function rlk:room/prop/p_grass
execute if score #zs room matches 36 positioned 14 209 -37 run function rlk:room/prop/p_grass
execute if score #zs room matches 36 positioned 23 206 -25 run function rlk:room/prop/p_litter
execute if score #zs room matches 36 positioned 36 206 -36 run function rlk:room/prop/p_grass
execute if score #zs room matches 36 positioned 18 208 -35 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 36 positioned 1 206 -59 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 36 positioned 20 206 -29 run function rlk:room/prop/p_grass
execute if score #zs room matches 36 positioned 3 206 -23 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 36 positioned 13 207 -43 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 36 positioned 2 207 -35 run function rlk:room/prop/p_grass
execute if score #zs room matches 36 positioned 9 206 -51 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 36 positioned 4 206 -44 run function rlk:room/prop/p_grass
execute if score #zs room matches 36 positioned 37 207 -37 run function rlk:room/prop/p_litter
execute if score #zs room matches 36 positioned 11 207 -44 run function rlk:room/prop/p_grass
execute if score #zs room matches 36 positioned 5 206 -22 run function rlk:room/prop/p_grass
execute if score #zs room matches 36 positioned 7 206 -33 run function rlk:room/prop/p_grass
execute if score #zs room matches 36 positioned 18 206 -57 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 36 positioned 23 206 -27 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 36 positioned 7 207 -36 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 36 positioned 1 206 -58 run function rlk:room/prop/p_grass
execute if score #zs room matches 36 positioned 12 206 -30 run function rlk:room/prop/p_litter
execute if score #zs room matches 36 positioned 8 206 -58 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 36 positioned 3 206 -56 run function rlk:room/prop/p_grass
execute if score #zs room matches 36 positioned 20 208 -34 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 36 positioned 37 206 -29 run function rlk:room/prop/p_grass
execute if score #zs room matches 36 run setblock 18 214 -47 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 36 run setblock 24 214 -31 minecraft:short_grass keep
execute if score #zs room matches 36 run setblock 17 214 -44 minecraft:short_grass keep
execute if score #zs room matches 36 run setblock 18 214 -46 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 36 run setblock 25 214 -31 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 36 run setblock 23 214 -30 minecraft:short_grass keep
execute if score #zs room matches 36 run setblock 17 214 -46 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 36 run setblock 17 214 -48 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 36 run setblock 30 214 -22 minecraft:short_grass keep
execute if score #zs room matches 36 run setblock 23 214 -29 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 36 run setblock 17 214 -45 minecraft:short_grass keep
execute if score #zs room matches 36 run setblock 18 214 -45 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 36 run setblock 32 214 -22 minecraft:short_grass keep
execute if score #zs room matches 37 positioned 17 206 -26 run function rlk:room/prop/p_birch
return 37
