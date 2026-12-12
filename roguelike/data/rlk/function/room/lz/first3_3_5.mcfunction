# 구역 건설 (first3_3, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -60 -1 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -60 -20 209 -41 minecraft:moss_block
execute if score #zs room matches 1 run fill -1 201 -60 -1 209 -41 minecraft:moss_block
execute if score #zs room matches 1 run fill -19 201 -60 -2 209 -60 minecraft:moss_block
execute if score #zs room matches 1 run fill -19 201 -59 -2 208 -41 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -59 -2 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill -20 201 -40 -20 209 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill -19 201 -40 -1 208 -21 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -40 -1 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill -20 201 -20 -20 209 -1 minecraft:moss_block
execute if score #zs room matches 3 run fill -1 201 -20 -1 209 -1 minecraft:moss_block
execute if score #zs room matches 3 run fill -19 201 -1 -2 209 -1 minecraft:moss_block
execute if score #zs room matches 3 run fill -19 201 -20 -2 208 -2 minecraft:air
execute if score #zs room matches 4 run fill -19 209 -20 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 4 run fill 19 201 -40 19 209 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 201 -40 18 209 -40 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 201 -21 18 209 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 201 -39 18 208 -22 minecraft:air
execute if score #zs room matches 5 run fill 0 209 -39 18 209 -22 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 6 200 -37 10 200 -36 minecraft:moss_block
execute if score #zs room matches 5 run fill -6 200 -4 -4 200 -3 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -8 200 -54 -6 200 -51 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -14 200 -34 -12 200 -33 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -10 200 -34 -7 200 -31 minecraft:moss_block
execute if score #zs room matches 5 run fill -9 200 -42 -7 200 -39 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 1 200 -38 2 200 -36 minecraft:packed_mud
execute if score #zs room matches 5 run fill 10 200 -27 14 200 -24 minecraft:packed_mud
execute if score #zs room matches 5 run fill -6 200 -35 -4 200 -34 minecraft:moss_block
execute if score #zs room matches 5 run fill -4 200 -26 -1 200 -23 minecraft:moss_block
execute if score #zs room matches 5 run fill -19 200 -42 -17 200 -40 minecraft:packed_mud
execute if score #zs room matches 5 run fill 12 200 -25 15 200 -24 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -20 204 -58 -20 205 -54 minecraft:stone
execute if score #zs room matches 5 run fill -20 203 -53 -20 204 -53 minecraft:stone
execute if score #zs room matches 5 run fill -20 209 -46 -20 210 -43 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 209 -56 -1 210 -52 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 209 -53 -1 210 -49 minecraft:stone
execute if score #zs room matches 5 run fill -1 202 -51 -1 203 -50 minecraft:stone
execute if score #zs room matches 5 run fill -1 209 -52 -1 210 -48 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill -7 208 -60 -4 208 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -8 210 -60 -3 210 -60 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill -12 210 -60 -8 210 -60 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 210 -40 -20 210 -37 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 205 -31 -20 207 -27 minecraft:stone
execute if score #zs room matches 5 run fill -20 205 -37 -20 208 -37 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -20 210 -28 -20 210 -23 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 209 -3 -20 210 -3 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 203 -16 -20 206 -16 minecraft:stone
execute if score #zs room matches 5 run fill -20 201 -20 -20 210 -20 minecraft:jungle_log
execute if score #zs room matches 5 run fill -20 210 -16 -20 210 -12 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 201 -20 -1 202 -19 minecraft:stone
execute if score #zs room matches 5 run fill -1 207 -5 -1 207 -2 minecraft:mud_bricks
execute if score #zs room matches 5 run fill -1 209 -6 -1 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 210 -13 -1 210 -12 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 210 -17 -1 210 -14 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -8 210 -1 -4 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -9 209 -1 -5 210 -1 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill -19 201 -1 -19 210 -1 minecraft:jungle_log
execute if score #zs room matches 5 run fill 19 209 -24 19 210 -22 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 210 -27 19 210 -27 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 207 -33 19 207 -32 minecraft:mud_bricks
execute if score #zs room matches 5 run fill 19 209 -38 19 210 -35 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 11 204 -40 14 206 -40 minecraft:stone
execute if score #zs room matches 5 run fill 17 203 -40 17 205 -40 minecraft:stone
execute if score #zs room matches 5 run fill 10 201 -40 15 203 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 13 209 -40 13 210 -40 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 4 203 -40 5 205 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 12 201 -40 12 210 -40 minecraft:jungle_log
execute if score #zs room matches 5 run fill 14 205 -21 18 206 -21 minecraft:mud_bricks
execute if score #zs room matches 5 run fill 8 209 -21 8 210 -21 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 9 203 -21 13 203 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 7 201 -21 7 210 -21 minecraft:jungle_log
execute if score #zs room matches 5 run fill 8 209 -21 12 210 -21 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 210 -60 -20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -19 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -19 210 -59 -2 210 -41 minecraft:air
execute if score #zs room matches 6 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -19 210 -40 -1 210 -21 minecraft:air
execute if score #zs room matches 6 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -19 210 -20 -2 210 -2 minecraft:air
execute if score #zs room matches 6 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 0 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 0 210 -21 18 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 0 210 -39 18 210 -22 minecraft:air
execute if score #zs room matches 6 run fill -19 201 -59 -13 201 -57 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 -58 -12 201 -57 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 -56 -14 201 -56 minecraft:podzol
execute if score #zs room matches 6 run fill -11 201 -56 -11 201 -54 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 -55 -14 201 -55 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 -54 -12 201 -53 minecraft:podzol
execute if score #zs room matches 6 run fill -14 201 -52 -12 201 -52 minecraft:podzol
execute if score #zs room matches 6 run fill -14 201 -51 -13 201 -49 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 -49 -15 201 -46 minecraft:podzol
execute if score #zs room matches 6 run fill -14 201 -48 -14 201 -47 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 -47 -16 201 -46 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 -46 -18 201 -45 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 -45 -17 201 -45 minecraft:podzol
execute if score #zs room matches 6 run fill -16 201 -39 -14 201 -39 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 -38 -17 201 -38 minecraft:podzol
execute if score #zs room matches 6 run fill -13 201 -38 -12 201 -38 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 -37 -19 201 -36 minecraft:podzol
execute if score #zs room matches 6 run fill -11 201 -37 -11 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 0 201 -37 0 201 -33 minecraft:podzol
execute if score #zs room matches 6 run fill -2 201 -36 -1 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -14 201 -35 -12 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -10 201 -35 -10 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -3 201 -35 -3 201 -29 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 -34 -15 201 -29 minecraft:podzol
execute if score #zs room matches 6 run fill -2 201 -34 -2 201 -34 minecraft:podzol
execute if score #zs room matches 6 run fill -4 201 -33 -4 201 -31 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 -32 -19 201 -31 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 -32 6 201 -32 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 -31 6 201 -31 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 -30 -17 201 -30 minecraft:podzol
execute if score #zs room matches 6 run fill -2 201 -30 -2 201 -28 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 -30 5 201 -29 minecraft:podzol
execute if score #zs room matches 6 run fill -16 201 -29 -16 201 -29 minecraft:podzol
execute if score #zs room matches 6 run fill -1 201 -29 -1 201 -28 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 -29 3 201 -28 minecraft:podzol
execute if score #zs room matches 6 run fill 0 201 -28 2 201 -27 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 -28 4 201 -28 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 -27 -15 201 -26 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 -26 -18 201 -25 minecraft:podzol
execute if score #zs room matches 6 run fill -14 201 -25 -12 201 -25 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 -24 -19 201 -24 minecraft:podzol
execute if score #zs room matches 6 run fill -13 201 -24 -12 201 -24 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 -23 -8 201 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -7 201 -22 -6 201 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 -21 -12 201 -21 minecraft:podzol
execute if score #zs room matches 6 run fill -6 201 -21 -5 201 -21 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 -20 -19 201 -19 minecraft:podzol
execute if score #zs room matches 6 run fill -13 201 -20 -13 201 -20 minecraft:podzol
execute if score #zs room matches 6 run fill -5 201 -20 -4 201 -20 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 -19 -16 201 -19 minecraft:podzol
execute if score #zs room matches 6 run fill -14 201 -19 -14 201 -14 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 -18 -15 201 -18 minecraft:podzol
execute if score #zs room matches 6 run fill -13 201 -14 -13 201 -13 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 -13 -12 201 -12 minecraft:podzol
execute if score #zs room matches 6 run fill -7 201 -13 -5 201 -13 minecraft:podzol
execute if score #zs room matches 6 run fill -11 201 -12 -9 201 -12 minecraft:podzol
execute if score #zs room matches 6 run fill -10 201 -11 -8 201 -11 minecraft:podzol
execute if score #zs room matches 6 run fill -8 201 -10 -8 201 -9 minecraft:podzol
execute if score #zs room matches 6 run fill -7 201 -8 -7 201 -8 minecraft:podzol
execute if score #zs room matches 6 run fill -6 201 -7 -4 201 -7 minecraft:podzol
execute if score #zs room matches 6 run fill -2 201 -7 -2 201 -6 minecraft:podzol
execute if score #zs room matches 6 run fill -4 201 -6 -3 201 -6 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 -55 -18 201 -54 minecraft:dirt
execute if score #zs room matches 6 run fill -19 202 -55 -18 202 -54 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 -54 -16 201 -48 minecraft:dirt
execute if score #zs room matches 6 run fill -17 202 -54 -16 202 -48 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 -53 -18 201 -47 minecraft:dirt
execute if score #zs room matches 6 run fill -18 202 -53 -18 202 -47 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 -52 -15 201 -50 minecraft:dirt
execute if score #zs room matches 6 run fill -15 202 -52 -15 202 -50 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 -49 -19 201 -47 minecraft:dirt
execute if score #zs room matches 6 run fill -19 202 -49 -19 202 -47 minecraft:podzol
execute if score #zs room matches 6 run fill -16 201 -38 -14 201 -37 minecraft:dirt
execute if score #zs room matches 6 run fill -16 202 -38 -14 202 -37 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 -37 -17 201 -36 minecraft:dirt
execute if score #zs room matches 6 run fill -18 202 -37 -17 202 -36 minecraft:podzol
execute if score #zs room matches 6 run fill -13 201 -37 -12 201 -36 minecraft:dirt
execute if score #zs room matches 6 run fill -13 202 -37 -12 202 -36 minecraft:podzol
execute if score #zs room matches 6 run fill -14 201 -36 -14 201 -36 minecraft:dirt
execute if score #zs room matches 6 run fill -14 202 -36 -14 202 -36 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 -35 -18 201 -33 minecraft:dirt
execute if score #zs room matches 6 run fill -19 202 -35 -18 202 -33 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 -35 -15 201 -35 minecraft:dirt
execute if score #zs room matches 6 run fill -15 202 -35 -15 202 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -16 201 -34 -16 201 -30 minecraft:dirt
execute if score #zs room matches 6 run fill -16 202 -34 -16 202 -30 minecraft:podzol
execute if score #zs room matches 6 run fill -1 201 -34 -1 201 -30 minecraft:dirt
execute if score #zs room matches 6 run fill -1 202 -34 -1 202 -30 minecraft:podzol
execute if score #zs room matches 6 run fill -2 201 -33 -2 201 -31 minecraft:dirt
execute if score #zs room matches 6 run fill -2 202 -33 -2 202 -31 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 -32 -17 201 -31 minecraft:dirt
execute if score #zs room matches 6 run fill -18 202 -32 -17 202 -31 minecraft:podzol
execute if score #zs room matches 6 run fill 0 201 -32 0 201 -29 minecraft:dirt
execute if score #zs room matches 6 run fill 0 202 -32 0 202 -29 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 -31 4 201 -31 minecraft:dirt
execute if score #zs room matches 6 run fill 1 202 -31 4 202 -31 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 -30 3 201 -30 minecraft:dirt
execute if score #zs room matches 6 run fill 1 202 -30 3 202 -30 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 -29 2 201 -29 minecraft:dirt
execute if score #zs room matches 6 run fill 1 202 -29 2 202 -29 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 -25 -15 201 -20 minecraft:dirt
execute if score #zs room matches 6 run fill -17 202 -25 -15 202 -20 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 -24 -18 201 -20 minecraft:dirt
execute if score #zs room matches 6 run fill -18 202 -24 -18 202 -20 minecraft:podzol
execute if score #zs room matches 6 run fill -14 201 -24 -14 201 -20 minecraft:dirt
execute if score #zs room matches 6 run fill -14 202 -24 -14 202 -20 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 -23 -19 201 -21 minecraft:dirt
execute if score #zs room matches 6 run fill -19 202 -23 -19 202 -21 minecraft:podzol
execute if score #zs room matches 6 run fill -13 201 -23 -13 201 -21 minecraft:dirt
execute if score #zs room matches 6 run fill -13 202 -23 -13 202 -21 minecraft:podzol
execute if score #zs room matches 6 run fill -11 201 -21 -7 201 -21 minecraft:dirt
execute if score #zs room matches 6 run fill -11 202 -21 -7 202 -21 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 -20 -11 201 -20 minecraft:dirt
execute if score #zs room matches 6 run fill -12 202 -20 -11 202 -20 minecraft:podzol
execute if score #zs room matches 6 run fill -7 201 -20 -6 201 -20 minecraft:dirt
execute if score #zs room matches 6 run fill -7 202 -20 -6 202 -20 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 -19 -15 201 -19 minecraft:dirt
execute if score #zs room matches 6 run fill -15 202 -19 -15 202 -19 minecraft:podzol
execute if score #zs room matches 6 run fill -13 201 -19 -12 201 -19 minecraft:dirt
execute if score #zs room matches 6 run fill -13 202 -19 -12 202 -19 minecraft:podzol
execute if score #zs room matches 6 run fill -13 201 -18 -13 201 -17 minecraft:dirt
execute if score #zs room matches 6 run fill -13 202 -18 -13 202 -17 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 -14 -11 201 -14 minecraft:dirt
execute if score #zs room matches 6 run fill -12 202 -14 -11 202 -14 minecraft:podzol
execute if score #zs room matches 6 run fill -7 201 -14 -5 201 -14 minecraft:dirt
execute if score #zs room matches 6 run fill -7 202 -14 -5 202 -14 minecraft:podzol
execute if score #zs room matches 6 run fill -11 201 -13 -8 201 -13 minecraft:dirt
execute if score #zs room matches 6 run fill -11 202 -13 -8 202 -13 minecraft:podzol
execute if score #zs room matches 6 run fill -8 201 -12 -7 201 -12 minecraft:dirt
execute if score #zs room matches 6 run fill -8 202 -12 -7 202 -12 minecraft:podzol
execute if score #zs room matches 6 run fill -7 201 -11 -7 201 -9 minecraft:dirt
execute if score #zs room matches 6 run fill -7 202 -11 -7 202 -9 minecraft:podzol
execute if score #zs room matches 6 run fill -6 201 -10 -6 201 -8 minecraft:dirt
execute if score #zs room matches 6 run fill -6 202 -10 -6 202 -8 minecraft:podzol
execute if score #zs room matches 6 run fill -5 201 -9 -5 201 -8 minecraft:dirt
execute if score #zs room matches 6 run fill -5 202 -9 -5 202 -8 minecraft:podzol
execute if score #zs room matches 6 run fill -4 201 -8 -2 201 -8 minecraft:dirt
execute if score #zs room matches 6 run fill -4 202 -8 -2 202 -8 minecraft:podzol
execute if score #zs room matches 6 run fill -3 201 -7 -3 201 -7 minecraft:dirt
execute if score #zs room matches 6 run fill -3 202 -7 -3 202 -7 minecraft:podzol
execute if score #zs room matches 6 run fill -16 201 -36 -15 202 -36 minecraft:dirt
execute if score #zs room matches 6 run fill -16 203 -36 -15 203 -36 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 -35 -16 202 -35 minecraft:dirt
execute if score #zs room matches 6 run fill -17 203 -35 -16 203 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 -34 -17 202 -33 minecraft:dirt
execute if score #zs room matches 6 run fill -17 203 -34 -17 203 -33 minecraft:podzol
execute if score #zs room matches 6 run fill -10 201 -20 -8 202 -14 minecraft:dirt
execute if score #zs room matches 6 run fill -10 203 -20 -8 203 -14 minecraft:podzol
execute if score #zs room matches 7 run fill -11 201 -19 -11 202 -18 minecraft:dirt
execute if score #zs room matches 7 run fill -11 203 -19 -11 203 -18 minecraft:podzol
execute if score #zs room matches 7 run fill -12 201 -18 -12 202 -18 minecraft:dirt
execute if score #zs room matches 7 run fill -12 203 -18 -12 203 -18 minecraft:podzol
execute if score #zs room matches 7 run fill -11 201 -15 -11 202 -15 minecraft:dirt
execute if score #zs room matches 7 run fill -11 203 -15 -11 203 -15 minecraft:podzol
execute if score #zs room matches 7 run fill -4 201 -14 -2 202 -14 minecraft:dirt
execute if score #zs room matches 7 run fill -4 203 -14 -2 203 -14 minecraft:podzol
execute if score #zs room matches 7 run fill -3 201 -13 -2 202 -9 minecraft:dirt
execute if score #zs room matches 7 run fill -3 203 -13 -2 203 -9 minecraft:podzol
execute if score #zs room matches 7 run fill -4 201 -12 -4 202 -9 minecraft:dirt
execute if score #zs room matches 7 run fill -4 203 -12 -4 203 -9 minecraft:podzol
execute if score #zs room matches 7 run fill -6 201 -11 -5 202 -11 minecraft:dirt
execute if score #zs room matches 7 run fill -6 203 -11 -5 203 -11 minecraft:podzol
execute if score #zs room matches 7 run fill -5 201 -10 -5 202 -10 minecraft:dirt
execute if score #zs room matches 7 run fill -5 203 -10 -5 203 -10 minecraft:podzol
execute if score #zs room matches 7 run fill -6 201 -19 -2 202 -15 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill -6 203 -19 -2 203 -15 minecraft:podzol
execute if score #zs room matches 7 run fill -7 201 -18 -7 202 -15 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill -7 203 -18 -7 203 -15 minecraft:podzol
execute if score #zs room matches 7 run fill -4 201 -13 -4 202 -13 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill -4 203 -13 -4 203 -13 minecraft:podzol
execute if score #zs room matches 7 run fill -6 201 -12 -5 202 -12 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill -6 203 -12 -5 203 -12 minecraft:podzol
execute if score #zs room matches 7 run fill -7 201 -19 -7 202 -19 minecraft:stone
execute if score #zs room matches 7 run fill -7 203 -19 -7 203 -19 minecraft:podzol
execute if score #zs room matches 7 run fill -14 201 -46 -13 205 -45 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill -14 206 -46 -13 206 -45 minecraft:podzol
execute if score #zs room matches 7 run fill 8 201 -30 9 205 -29 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill 8 206 -30 9 206 -29 minecraft:podzol
execute if score #zs room matches 7 run fill 3 201 -26 4 205 -25 minecraft:stone
execute if score #zs room matches 7 run fill 3 206 -26 4 206 -25 minecraft:podzol
execute if score #zs room matches 7 run fill -13 201 -56 -12 207 -55 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill -13 208 -56 -12 208 -55 minecraft:podzol
execute if score #zs room matches 7 run fill -19 201 -53 -19 207 -53 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill -19 208 -53 -19 208 -53 minecraft:podzol
execute if score #zs room matches 7 run fill -19 201 -50 -19 207 -50 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill -19 208 -50 -19 208 -50 minecraft:podzol
execute if score #zs room matches 7 run fill -12 201 -17 -11 207 -16 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill -12 208 -17 -11 208 -16 minecraft:podzol
execute if score #zs room matches 7 run fill -12 201 -15 -12 207 -15 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill -12 208 -15 -12 208 -15 minecraft:podzol
execute if score #zs room matches 7 run fill -19 201 -52 -19 207 -51 minecraft:stone
execute if score #zs room matches 7 run fill -19 208 -52 -19 208 -51 minecraft:podzol
execute if score #zs room matches 7 run fill -13 201 -16 -13 207 -15 minecraft:stone
execute if score #zs room matches 7 run fill -13 208 -16 -13 208 -15 minecraft:podzol
execute if score #zs room matches 7 run fill -7 186 -60 -1 199 -53 minecraft:stone
execute if score #zs room matches 8 run fill 12 186 -40 16 199 -30 minecraft:stone
execute if score #zs room matches 8 run fill 12 186 -28 16 199 -21 minecraft:stone
execute if score #zs room matches 9 run fill -6 186 -59 -2 186 -54 minecraft:dirt
execute if score #zs room matches 9 run fill -6 187 -59 -2 188 -54 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 9 run fill -6 189 -59 -2 201 -54 minecraft:air
execute if score #zs room matches 9 run fill 13 186 -39 15 186 -31 minecraft:dirt
execute if score #zs room matches 9 run fill 13 187 -39 15 188 -31 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 9 run fill 13 189 -39 15 201 -31 minecraft:air
execute if score #zs room matches 10 run fill 13 186 -27 15 186 -22 minecraft:dirt
execute if score #zs room matches 10 run fill 13 187 -27 15 188 -22 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 10 run fill 13 189 -27 15 201 -22 minecraft:air
execute if score #zs room matches 10 positioned 10 201 -24 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 10 positioned -8 201 -41 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 10 positioned -4 204 -19 run function rlk:room/prop/sf_log_z
execute if score #zs room matches 10 positioned -11 201 -25 run function rlk:room/prop/sf_bush
execute if score #zs room matches 10 positioned 4 201 -34 run function rlk:room/prop/sf_log_x
execute if score #zs room matches 10 positioned -12 202 -35 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 10 positioned -5 201 -30 run function rlk:room/prop/sf_log_z
execute if score #zs room matches 10 positioned 12 201 -34 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 10 positioned -6 201 -46 run function rlk:room/prop/sf_mush_brown
execute if score #zs room matches 10 positioned -11 201 -48 run function rlk:room/prop/sf_rock
execute if score #zs room matches 10 positioned -16 201 -12 run function rlk:room/prop/sf_rock
execute if score #zs room matches 10 positioned 2 201 -36 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 10 positioned -19 202 -59 run function rlk:room/prop/sf_bush
execute if score #zs room matches 10 positioned -5 201 -42 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 10 positioned -5 201 -49 run function rlk:room/prop/sf_rock
execute if score #zs room matches 10 positioned -17 203 -25 run function rlk:room/prop/sf_rock
execute if score #zs room matches 10 positioned 7 201 -25 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 10 positioned 4 201 -37 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 10 positioned -7 201 -35 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 10 positioned -9 204 -19 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 10 positioned -15 201 -42 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 10 positioned -15 202 -57 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 10 positioned -6 204 -12 run function rlk:room/prop/sf_rock
execute if score #zs room matches 10 positioned -15 201 -7 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 10 positioned -1 203 -33 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned -13 203 -37 run function rlk:room/prop/sf_moss
execute if score #zs room matches 10 positioned 8 201 -34 run function rlk:room/prop/p_litter
execute if score #zs room matches 10 positioned 6 201 -36 run function rlk:room/prop/sf_moss
execute if score #zs room matches 10 positioned 6 201 -39 run function rlk:room/prop/sf_flower
execute if score #zs room matches 10 positioned -6 201 -3 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned 15 201 -36 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned -13 203 -17 run function rlk:room/prop/p_litter
execute if score #zs room matches 10 positioned -10 201 -25 run function rlk:room/prop/sf_moss
execute if score #zs room matches 10 positioned -5 201 -24 run function rlk:room/prop/sf_moss
execute if score #zs room matches 10 positioned 18 201 -27 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned 3 201 -33 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned -16 203 -25 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned 7 201 -37 run function rlk:room/prop/p_litter
execute if score #zs room matches 10 positioned 16 201 -38 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned 18 201 -29 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned -7 201 -53 run function rlk:room/prop/sf_flower
execute if score #zs room matches 10 positioned -2 201 -43 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned -3 201 -49 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned -11 202 -12 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned -17 204 -33 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned -7 201 -36 run function rlk:room/prop/p_litter
execute if score #zs room matches 10 positioned -11 201 -41 run function rlk:room/prop/sf_flower
execute if score #zs room matches 10 positioned -4 201 -50 run function rlk:room/prop/sf_flower
execute if score #zs room matches 10 positioned -2 202 -34 run function rlk:room/prop/sf_moss
execute if score #zs room matches 10 positioned 4 201 -36 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned -5 204 -16 run function rlk:room/prop/p_litter
execute if score #zs room matches 10 positioned 15 201 -39 run function rlk:room/prop/sf_flower
execute if score #zs room matches 10 positioned -15 203 -38 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned 11 201 -24 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned -19 202 -59 run function rlk:room/prop/sf_moss
execute if score #zs room matches 10 positioned 15 201 -37 run function rlk:room/prop/sf_flower
execute if score #zs room matches 10 positioned -11 201 -32 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned -6 201 -47 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned -4 204 -19 run function rlk:room/prop/sf_moss
execute if score #zs room matches 10 positioned -4 201 -2 run function rlk:room/prop/sf_flower
execute if score #zs room matches 10 positioned -8 201 -55 run function rlk:room/prop/sf_moss
execute if score #zs room matches 10 positioned -12 201 -59 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned -14 202 -14 run function rlk:room/prop/p_litter
execute if score #zs room matches 10 positioned -8 203 -13 run function rlk:room/prop/sf_flower
execute if score #zs room matches 10 positioned -2 202 -34 run function rlk:room/prop/sf_moss
execute if score #zs room matches 10 positioned -17 201 -2 run function rlk:room/prop/sf_flower
execute if score #zs room matches 10 run setblock -19 209 -53 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -19 209 -52 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -14 207 -46 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -13 209 -56 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -13 207 -45 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -12 209 -17 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -12 209 -16 minecraft:fern keep
execute if score #zs room matches 10 run setblock -12 209 -15 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 3 207 -26 minecraft:fern keep
execute if score #zs room matches 10 run setblock 4 207 -26 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 4 207 -25 minecraft:fern keep
execute if score #zs room matches 10 run setblock 8 207 -30 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 9 207 -29 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 11 positioned -7 204 -17 run function rlk:room/prop/sf_tree
execute if score #zs room matches 11 positioned -4 201 -40 run function rlk:room/prop/sf_tree
execute if score #zs room matches 11 positioned -10 201 -44 run function rlk:room/prop/sf_tree
return 11
