# 구역 건설 (normal29_7, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 12 run fill 11 205 -26 12 205 -25 minecraft:packed_mud
execute if score #zs room matches 13 run fill 28 205 -36 29 205 -33 minecraft:moss_block
execute if score #zs room matches 14 run fill 14 205 -28 15 205 -27 minecraft:moss_block
execute if score #zs room matches 15 run fill 4 205 -28 6 205 -25 minecraft:coarse_dirt
execute if score #zs room matches 16 run fill 7 205 -24 8 205 -23 minecraft:gravel
execute if score #zs room matches 16 run fill 3 205 -26 5 205 -23 minecraft:moss_block
execute if score #zs room matches 16 run fill 1 205 -48 4 205 -46 minecraft:packed_mud
execute if score #zs room matches 16 run fill 0 201 -56 0 215 -56 minecraft:stripped_dark_oak_log
execute if score #zs room matches 16 run fill 0 208 -55 0 208 -51 minecraft:calcite
execute if score #zs room matches 16 run fill 0 212 -44 0 213 -41 minecraft:calcite
execute if score #zs room matches 16 run fill 0 201 -57 0 215 -57 minecraft:stripped_dark_oak_log
execute if score #zs room matches 16 run fill 19 201 -55 19 203 -55 minecraft:tuff
execute if score #zs room matches 16 run fill 19 212 -53 19 214 -50 minecraft:cobblestone
execute if score #zs room matches 16 run fill 19 201 -60 19 215 -60 minecraft:stripped_dark_oak_log
execute if score #zs room matches 16 run fill 19 212 -41 19 212 -41 minecraft:moss_block
execute if score #zs room matches 16 run fill 3 215 -60 4 215 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 16 run fill 6 205 -60 11 207 -60 minecraft:cobblestone
execute if score #zs room matches 16 run fill 5 201 -60 5 215 -60 minecraft:stripped_dark_oak_log
execute if score #zs room matches 16 run fill 10 215 -60 13 215 -60 minecraft:cobblestone
execute if score #zs room matches 16 run fill 0 209 -35 0 212 -31 minecraft:tuff
execute if score #zs room matches 16 run fill 0 214 -25 0 215 -24 minecraft:cobblestone
execute if score #zs room matches 16 run fill 0 214 -21 0 215 -21 minecraft:calcite
execute if score #zs room matches 16 run fill 0 214 -33 0 215 -28 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 16 run fill 0 201 -38 0 215 -38 minecraft:stripped_dark_oak_log
execute if score #zs room matches 16 run fill 8 209 -21 13 209 -21 minecraft:andesite
execute if score #zs room matches 16 run fill 8 215 -21 8 215 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 16 run fill 15 214 -21 17 215 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 16 run fill 2 215 -21 3 215 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 16 run fill 39 205 -31 39 205 -29 minecraft:andesite
execute if score #zs room matches 16 run fill 39 201 -30 39 215 -30 minecraft:stripped_dark_oak_log
execute if score #zs room matches 16 run fill 39 205 -34 39 208 -31 minecraft:tuff
execute if score #zs room matches 16 run fill 39 214 -28 39 215 -28 minecraft:moss_block
execute if score #zs room matches 16 run fill 39 203 -21 39 204 -21 minecraft:moss_block
execute if score #zs room matches 16 run fill 39 211 -22 39 213 -21 minecraft:moss_block
execute if score #zs room matches 16 run fill 26 201 -40 26 215 -40 minecraft:stripped_dark_oak_log
execute if score #zs room matches 16 run fill 28 206 -40 32 209 -40 minecraft:cobblestone
execute if score #zs room matches 16 run fill 24 214 -40 28 215 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 16 run fill 23 210 -40 28 213 -40 minecraft:andesite
execute if score #zs room matches 16 run fill 30 214 -40 30 215 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 16 run fill 32 203 -21 33 206 -21 minecraft:calcite
execute if score #zs room matches 16 run fill 34 202 -21 36 202 -21 minecraft:moss_block
execute if score #zs room matches 16 run fill 23 206 -21 28 206 -21 minecraft:cobblestone
execute if score #zs room matches 16 run fill 1 201 -59 9 204 -59 minecraft:dirt
execute if score #zs room matches 16 run fill 1 205 -59 9 205 -59 minecraft:podzol
execute if score #zs room matches 16 run fill 17 201 -59 18 204 -59 minecraft:dirt
execute if score #zs room matches 16 run fill 17 205 -59 18 205 -59 minecraft:podzol
execute if score #zs room matches 16 run fill 1 201 -58 8 204 -57 minecraft:dirt
execute if score #zs room matches 16 run fill 1 205 -58 8 205 -57 minecraft:podzol
execute if score #zs room matches 16 run fill 18 201 -58 18 204 -57 minecraft:dirt
execute if score #zs room matches 16 run fill 18 205 -58 18 205 -57 minecraft:podzol
execute if score #zs room matches 16 run fill 1 201 -56 7 204 -39 minecraft:dirt
execute if score #zs room matches 16 run fill 1 205 -56 7 205 -39 minecraft:podzol
execute if score #zs room matches 16 run fill 8 201 -53 8 204 -40 minecraft:dirt
execute if score #zs room matches 16 run fill 8 205 -53 8 205 -40 minecraft:podzol
execute if score #zs room matches 16 run fill 18 201 -53 18 204 -49 minecraft:dirt
execute if score #zs room matches 16 run fill 18 205 -53 18 205 -49 minecraft:podzol
execute if score #zs room matches 16 run fill 9 201 -51 9 204 -46 minecraft:dirt
execute if score #zs room matches 16 run fill 9 205 -51 9 205 -46 minecraft:podzol
execute if score #zs room matches 16 run fill 17 201 -51 17 204 -50 minecraft:dirt
execute if score #zs room matches 16 run fill 17 205 -51 17 205 -50 minecraft:podzol
execute if score #zs room matches 16 run fill 10 201 -50 11 204 -50 minecraft:dirt
execute if score #zs room matches 16 run fill 10 205 -50 11 205 -50 minecraft:podzol
execute if score #zs room matches 16 run fill 16 201 -50 16 204 -50 minecraft:dirt
execute if score #zs room matches 16 run fill 16 205 -50 16 205 -50 minecraft:podzol
execute if score #zs room matches 16 run fill 10 201 -49 10 204 -48 minecraft:dirt
execute if score #zs room matches 16 run fill 10 205 -49 10 205 -48 minecraft:podzol
execute if score #zs room matches 16 run fill 9 201 -44 9 204 -40 minecraft:dirt
execute if score #zs room matches 16 run fill 9 205 -44 9 205 -40 minecraft:podzol
execute if score #zs room matches 16 run fill 10 201 -43 10 204 -41 minecraft:dirt
execute if score #zs room matches 16 run fill 10 205 -43 10 205 -41 minecraft:podzol
execute if score #zs room matches 16 run fill 18 201 -43 18 204 -39 minecraft:dirt
execute if score #zs room matches 16 run fill 18 205 -43 18 205 -39 minecraft:podzol
execute if score #zs room matches 16 run fill 11 201 -42 12 204 -41 minecraft:dirt
execute if score #zs room matches 16 run fill 11 205 -42 12 205 -41 minecraft:podzol
execute if score #zs room matches 16 run fill 16 201 -42 17 204 -41 minecraft:dirt
execute if score #zs room matches 16 run fill 16 205 -42 17 205 -41 minecraft:podzol
execute if score #zs room matches 16 run fill 13 201 -41 15 204 -41 minecraft:dirt
execute if score #zs room matches 16 run fill 13 205 -41 15 205 -41 minecraft:podzol
execute if score #zs room matches 16 run fill 17 201 -40 17 204 -38 minecraft:dirt
execute if score #zs room matches 16 run fill 17 205 -40 17 205 -38 minecraft:podzol
execute if score #zs room matches 16 run fill 19 201 -40 19 204 -40 minecraft:dirt
execute if score #zs room matches 16 run fill 19 205 -40 19 205 -40 minecraft:podzol
execute if score #zs room matches 16 run fill 22 201 -39 31 204 -39 minecraft:dirt
execute if score #zs room matches 16 run fill 22 205 -39 31 205 -39 minecraft:podzol
execute if score #zs room matches 16 run fill 1 201 -38 1 204 -38 minecraft:dirt
execute if score #zs room matches 16 run fill 1 205 -38 1 205 -38 minecraft:podzol
execute if score #zs room matches 16 run fill 22 201 -38 30 204 -33 minecraft:dirt
execute if score #zs room matches 16 run fill 22 205 -38 30 205 -33 minecraft:podzol
execute if score #zs room matches 16 run fill 31 201 -37 31 204 -23 minecraft:dirt
execute if score #zs room matches 16 run fill 31 205 -37 31 205 -23 minecraft:podzol
execute if score #zs room matches 16 run fill 9 201 -36 16 204 -22 minecraft:dirt
execute if score #zs room matches 16 run fill 9 205 -36 16 205 -22 minecraft:podzol
execute if score #zs room matches 16 run fill 34 201 -36 38 204 -22 minecraft:dirt
execute if score #zs room matches 16 run fill 34 205 -36 38 205 -22 minecraft:podzol
execute if score #zs room matches 16 run fill 32 201 -35 32 204 -23 minecraft:dirt
execute if score #zs room matches 16 run fill 32 205 -35 32 205 -23 minecraft:podzol
execute if score #zs room matches 16 run fill 6 201 -34 8 204 -22 minecraft:dirt
execute if score #zs room matches 17 run fill 6 205 -34 8 205 -22 minecraft:podzol
execute if score #zs room matches 18 run fill 33 201 -34 33 204 -22 minecraft:dirt
execute if score #zs room matches 19 run fill 33 205 -34 33 205 -22 minecraft:podzol
execute if score #zs room matches 20 run fill 3 201 -33 5 204 -22 minecraft:dirt
execute if score #zs room matches 21 run fill 3 205 -33 5 205 -22 minecraft:podzol
execute if score #zs room matches 22 run fill 17 201 -33 17 204 -22 minecraft:dirt
execute if score #zs room matches 23 run fill 17 205 -33 17 205 -22 minecraft:podzol
execute if score #zs room matches 24 run fill 1 201 -32 1 204 -22 minecraft:dirt
execute if score #zs room matches 25 run fill 1 205 -32 1 205 -22 minecraft:podzol
execute if score #zs room matches 26 run fill 25 201 -32 30 204 -32 minecraft:dirt
execute if score #zs room matches 27 run fill 25 205 -32 30 205 -32 minecraft:podzol
execute if score #zs room matches 28 run fill 2 201 -31 2 204 -22 minecraft:dirt
execute if score #zs room matches 29 run fill 2 205 -31 2 205 -22 minecraft:podzol
execute if score #zs room matches 30 run fill 18 201 -31 18 204 -22 minecraft:dirt
execute if score #zs room matches 31 run fill 18 205 -31 18 205 -22 minecraft:podzol
execute if score #zs room matches 32 run fill 26 201 -31 30 204 -23 minecraft:dirt
execute if score #zs room matches 33 run fill 26 205 -31 30 205 -23 minecraft:podzol
execute if score #zs room matches 34 run fill 19 201 -30 22 204 -22 minecraft:dirt
execute if score #zs room matches 34 run fill 19 205 -30 22 205 -22 minecraft:podzol
execute if score #zs room matches 34 run fill 25 201 -29 25 204 -22 minecraft:dirt
execute if score #zs room matches 34 run fill 25 205 -29 25 205 -22 minecraft:podzol
execute if score #zs room matches 34 run fill 23 201 -28 24 204 -22 minecraft:dirt
execute if score #zs room matches 34 run fill 23 205 -28 24 205 -22 minecraft:podzol
execute if score #zs room matches 34 run fill 26 201 -22 29 204 -22 minecraft:dirt
execute if score #zs room matches 34 run fill 26 205 -22 29 205 -22 minecraft:podzol
execute if score #zs room matches 34 run fill 10 201 -59 16 205 -59 minecraft:dirt
execute if score #zs room matches 34 run fill 10 206 -59 16 206 -59 minecraft:podzol
execute if score #zs room matches 34 run fill 9 201 -58 11 205 -58 minecraft:dirt
execute if score #zs room matches 34 run fill 9 206 -58 11 206 -58 minecraft:podzol
execute if score #zs room matches 34 run fill 15 201 -58 17 205 -58 minecraft:dirt
execute if score #zs room matches 34 run fill 15 206 -58 17 206 -58 minecraft:podzol
execute if score #zs room matches 34 run fill 9 201 -57 10 205 -57 minecraft:dirt
execute if score #zs room matches 34 run fill 9 206 -57 10 206 -57 minecraft:podzol
execute if score #zs room matches 34 run fill 16 201 -57 17 205 -57 minecraft:dirt
execute if score #zs room matches 34 run fill 16 206 -57 17 206 -57 minecraft:podzol
execute if score #zs room matches 34 run fill 8 201 -56 9 205 -54 minecraft:dirt
execute if score #zs room matches 34 run fill 8 206 -56 9 206 -54 minecraft:podzol
execute if score #zs room matches 34 run fill 17 201 -56 18 205 -54 minecraft:dirt
execute if score #zs room matches 34 run fill 17 206 -56 18 206 -54 minecraft:podzol
execute if score #zs room matches 34 run fill 9 201 -53 10 205 -52 minecraft:dirt
execute if score #zs room matches 34 run fill 9 206 -53 10 206 -52 minecraft:podzol
execute if score #zs room matches 34 run fill 16 201 -53 17 205 -52 minecraft:dirt
execute if score #zs room matches 34 run fill 16 206 -53 17 206 -52 minecraft:podzol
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
execute if score #zs room matches 36 run fill 9 201 -39 9 206 -39 minecraft:mossy_stone_bricks
execute if score #zs room matches 36 run fill 9 207 -39 9 207 -39 minecraft:podzol
execute if score #zs room matches 36 run fill 9 201 -37 9 206 -37 minecraft:mossy_stone_bricks
execute if score #zs room matches 36 run fill 9 207 -37 9 207 -37 minecraft:podzol
execute if score #zs room matches 36 run fill 10 201 -40 11 207 -37 minecraft:mossy_stone_bricks
execute if score #zs room matches 36 run fill 10 208 -40 11 208 -37 minecraft:podzol
execute if score #zs room matches 36 run fill 15 201 -40 16 207 -39 minecraft:mossy_stone_bricks
execute if score #zs room matches 36 run fill 15 208 -40 16 208 -39 minecraft:podzol
execute if score #zs room matches 36 run fill 12 201 -38 14 207 -37 minecraft:mossy_stone_bricks
execute if score #zs room matches 36 run fill 12 208 -38 14 208 -37 minecraft:podzol
execute if score #zs room matches 36 run fill 12 201 -40 14 207 -39 minecraft:stone_bricks
execute if score #zs room matches 36 run fill 12 208 -40 14 208 -39 minecraft:podzol
execute if score #zs room matches 36 run fill 15 201 -38 16 207 -37 minecraft:stone_bricks
execute if score #zs room matches 36 run fill 15 208 -38 16 208 -37 minecraft:podzol
execute if score #zs room matches 36 run fill 10 201 -46 10 211 -45 minecraft:mossy_stone_bricks
execute if score #zs room matches 36 run fill 10 212 -46 10 212 -45 minecraft:podzol
execute if score #zs room matches 36 run fill 9 201 -45 9 211 -45 minecraft:mossy_stone_bricks
execute if score #zs room matches 36 run fill 9 212 -45 9 212 -45 minecraft:podzol
execute if score #zs room matches 36 run fill 11 201 -45 11 211 -45 minecraft:mossy_stone_bricks
execute if score #zs room matches 36 run fill 11 212 -45 11 212 -45 minecraft:podzol
execute if score #zs room matches 36 run fill 10 201 -44 10 211 -44 minecraft:stone_bricks
execute if score #zs room matches 36 run fill 10 212 -44 10 212 -44 minecraft:podzol
execute if score #zs room matches 36 run fill 17 201 -48 17 212 -47 minecraft:mossy_stone_bricks
execute if score #zs room matches 36 run fill 17 213 -48 17 213 -47 minecraft:podzol
execute if score #zs room matches 36 run fill 23 201 -30 23 212 -29 minecraft:mossy_stone_bricks
execute if score #zs room matches 36 run fill 23 213 -30 23 213 -29 minecraft:podzol
execute if score #zs room matches 36 run fill 18 201 -48 18 212 -44 minecraft:stone_bricks
execute if score #zs room matches 36 run fill 18 213 -48 18 213 -44 minecraft:podzol
execute if score #zs room matches 36 run fill 17 201 -46 17 212 -44 minecraft:stone_bricks
execute if score #zs room matches 36 run fill 17 213 -46 17 213 -44 minecraft:podzol
execute if score #zs room matches 36 run fill 24 201 -31 25 212 -30 minecraft:stone_bricks
execute if score #zs room matches 36 run fill 24 213 -31 25 213 -30 minecraft:podzol
execute if score #zs room matches 36 run fill 24 201 -29 24 212 -29 minecraft:stone_bricks
execute if score #zs room matches 36 run fill 24 213 -29 24 213 -29 minecraft:podzol
execute if score #zs room matches 36 run fill 30 201 -22 32 212 -22 minecraft:stone_bricks
execute if score #zs room matches 36 run fill 30 213 -22 32 213 -22 minecraft:podzol
execute if score #zs room matches 36 positioned 32 206 -26 run function rlk:room/prop/i_lantern
execute if score #zs room matches 36 positioned 16 206 -50 run function rlk:room/prop/i_pillar
execute if score #zs room matches 36 positioned 8 206 -50 run function rlk:room/prop/i_rock
execute if score #zs room matches 36 positioned 2 206 -48 run function rlk:room/prop/i_flower
execute if score #zs room matches 36 positioned 16 207 -43 run function rlk:room/prop/i_flower
execute if score #zs room matches 36 positioned 9 207 -57 run function rlk:room/prop/i_petal
execute if score #zs room matches 36 positioned 12 207 -49 run function rlk:room/prop/i_grass
execute if score #zs room matches 36 positioned 6 206 -53 run function rlk:room/prop/i_petal
execute if score #zs room matches 36 positioned 5 206 -47 run function rlk:room/prop/i_petal
execute if score #zs room matches 36 positioned 12 207 -44 run function rlk:room/prop/i_grass
execute if score #zs room matches 36 positioned 5 206 -48 run function rlk:room/prop/i_grass
execute if score #zs room matches 36 positioned 20 206 -23 run function rlk:room/prop/i_petal
execute if score #zs room matches 36 positioned 7 206 -43 run function rlk:room/prop/i_petal
execute if score #zs room matches 36 positioned 31 206 -31 run function rlk:room/prop/i_petal
execute if score #zs room matches 36 positioned 4 206 -48 run function rlk:room/prop/i_flower
execute if score #zs room matches 36 positioned 2 206 -30 run function rlk:room/prop/i_flower
execute if score #zs room matches 36 positioned 2 206 -28 run function rlk:room/prop/i_flower
execute if score #zs room matches 36 positioned 12 207 -50 run function rlk:room/prop/i_petal
execute if score #zs room matches 36 positioned 15 208 -45 run function rlk:room/prop/i_petal
execute if score #zs room matches 36 positioned 16 206 -28 run function rlk:room/prop/i_grass
execute if score #zs room matches 36 positioned 6 206 -42 run function rlk:room/prop/i_grass
execute if score #zs room matches 36 positioned 15 206 -26 run function rlk:room/prop/i_grass
execute if score #zs room matches 36 positioned 10 209 -38 run function rlk:room/prop/i_flower
execute if score #zs room matches 36 positioned 19 206 -28 run function rlk:room/prop/i_petal
execute if score #zs room matches 36 positioned 10 207 -57 run function rlk:room/prop/i_petal
execute if score #zs room matches 36 positioned 38 206 -25 run function rlk:room/prop/i_petal
execute if score #zs room matches 36 positioned 17 207 -52 run function rlk:room/prop/i_flower
execute if score #zs room matches 36 run setblock 18 214 -47 minecraft:short_grass keep
execute if score #zs room matches 36 run setblock 24 214 -31 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 36 run setblock 9 213 -45 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 36 run setblock 17 214 -44 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 36 run setblock 18 214 -44 minecraft:short_grass keep
execute if score #zs room matches 36 run setblock 10 213 -44 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 36 run setblock 17 214 -46 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 36 run setblock 10 213 -46 minecraft:short_grass keep
execute if score #zs room matches 36 run setblock 24 214 -30 minecraft:short_grass keep
execute if score #zs room matches 36 run setblock 17 214 -48 minecraft:short_grass keep
execute if score #zs room matches 36 run setblock 23 214 -29 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 36 run setblock 17 214 -45 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 36 run setblock 24 214 -29 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 36 run setblock 25 214 -30 minecraft:short_grass keep
execute if score #zs room matches 36 run setblock 32 214 -22 minecraft:short_grass keep
execute if score #zs room matches 36 run setblock 10 213 -45 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 36 run setblock 10 209 -40 minecraft:dark_oak_fence[east=true] keep
execute if score #zs room matches 36 run setblock 11 209 -40 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 36 run setblock 11 209 -37 minecraft:dark_oak_fence[east=true] keep
execute if score #zs room matches 36 run setblock 12 209 -40 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 36 run setblock 12 209 -37 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 36 run setblock 13 209 -40 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 36 run setblock 13 209 -37 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 36 run setblock 14 209 -40 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 36 run setblock 14 209 -37 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 36 run setblock 15 209 -40 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 36 run setblock 15 209 -37 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 36 run setblock 16 209 -40 minecraft:dark_oak_fence[west=true,south=true] keep
execute if score #zs room matches 36 run setblock 16 209 -39 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 36 run setblock 16 209 -38 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 36 run setblock 16 209 -37 minecraft:dark_oak_fence[west=true,north=true] keep
execute if score #zs room matches 37 positioned 29 206 -36 run function rlk:room/prop/i_shop_r2
execute if score #zs room matches 37 positioned 29 206 -30 run function rlk:room/prop/i_sakura
execute if score #zs room matches 37 positioned 3 207 -35 run function rlk:room/prop/i_torii_x
execute if score #zs room matches 37 positioned 25 206 -25 run function rlk:room/prop/i_sakura
execute if score #zs room matches 37 positioned 13 208 -52 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 37 positioned 3 206 -24 run function rlk:room/prop/i_sakura
execute if score #zs room matches 37 positioned 26 206 -39 run function rlk:room/prop/i_petal
execute if score #zs room matches 37 positioned 3 207 -36 run function rlk:room/prop/i_petal
execute if score #zs room matches 37 positioned 29 206 -35 run function rlk:room/prop/i_petal
execute if score #zs room matches 37 positioned 31 206 -36 run function rlk:room/prop/i_flower
return 37
