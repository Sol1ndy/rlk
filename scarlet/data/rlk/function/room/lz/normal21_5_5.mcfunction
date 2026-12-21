# 구역 건설 (normal21_5, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -40 20 209 -21 minecraft:moss_block
execute if score #zs room matches 1 run fill 21 201 -40 39 209 -40 minecraft:moss_block
execute if score #zs room matches 1 run fill 21 201 -39 39 208 -21 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -39 39 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 -20 20 209 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 39 201 -20 39 209 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 21 201 -1 38 209 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 21 201 -20 38 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -20 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -60 59 200 -41 minecraft:podzol
execute if score #zs room matches 3 run fill 40 201 -60 40 209 -41 minecraft:moss_block
execute if score #zs room matches 3 run fill 59 201 -60 59 209 -41 minecraft:moss_block
execute if score #zs room matches 3 run fill 41 201 -60 58 209 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill 41 201 -59 58 208 -41 minecraft:air
execute if score #zs room matches 4 run fill 41 209 -59 58 209 -41 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 -40 59 200 -21 minecraft:podzol
execute if score #zs room matches 4 run fill 59 201 -40 59 209 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill 40 201 -21 58 209 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill 40 201 -40 58 208 -22 minecraft:air
execute if score #zs room matches 5 run fill 40 209 -40 58 209 -22 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 56 200 -54 57 200 -53 minecraft:packed_mud
execute if score #zs room matches 5 run fill 53 200 -34 57 200 -32 minecraft:moss_block
execute if score #zs room matches 5 run fill 36 200 -25 40 200 -24 minecraft:moss_block
execute if score #zs room matches 5 run fill 48 200 -41 52 200 -40 minecraft:moss_block
execute if score #zs room matches 5 run fill 51 200 -59 55 200 -57 minecraft:moss_block
execute if score #zs room matches 5 run fill 29 200 -35 32 200 -34 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 50 200 -59 52 200 -56 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 50 200 -30 52 200 -27 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 20 201 -27 20 210 -27 minecraft:jungle_log
execute if score #zs room matches 5 run fill 20 210 -33 20 210 -28 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 20 205 -37 20 207 -36 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 20 208 -25 20 210 -23 minecraft:mud_bricks
execute if score #zs room matches 5 run fill 20 210 -36 20 210 -31 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 35 201 -40 35 210 -40 minecraft:jungle_log
execute if score #zs room matches 5 run fill 26 210 -40 27 210 -40 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill 25 210 -40 30 210 -40 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 21 209 -40 25 210 -40 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill 30 209 -40 32 210 -40 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 209 -8 20 210 -6 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 201 -16 20 210 -16 minecraft:jungle_log
execute if score #zs room matches 5 run fill 20 209 -16 20 210 -13 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 210 -8 20 210 -3 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 209 -15 20 210 -15 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 209 -18 39 210 -15 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 201 -12 39 210 -12 minecraft:jungle_log
execute if score #zs room matches 5 run fill 39 201 -19 39 210 -19 minecraft:jungle_log
execute if score #zs room matches 5 run fill 39 210 -20 39 210 -15 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 209 -1 25 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 28 209 -1 31 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 209 -1 22 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 22 209 -1 27 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 30 205 -1 30 206 -1 minecraft:mud_bricks
execute if score #zs room matches 5 run fill 40 209 -60 40 210 -60 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill 40 201 -59 40 201 -55 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 40 201 -55 40 203 -51 minecraft:stone
execute if score #zs room matches 5 run fill 59 201 -60 59 210 -60 minecraft:jungle_log
execute if score #zs room matches 5 run fill 59 201 -49 59 202 -49 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 46 210 -60 48 210 -60 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 44 210 -60 49 210 -60 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 54 210 -60 59 210 -60 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 201 -32 59 210 -32 minecraft:jungle_log
execute if score #zs room matches 5 run fill 59 201 -35 59 210 -35 minecraft:jungle_log
execute if score #zs room matches 5 run fill 59 210 -35 59 210 -30 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 49 209 -21 54 210 -21 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 56 210 -21 56 210 -21 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 46 210 -21 51 210 -21 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 52 209 -21 53 210 -21 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill 50 201 -21 50 210 -21 minecraft:jungle_log
execute if score #zs room matches 5 run fill 47 202 -21 52 204 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -40 39 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -39 39 210 -21 minecraft:air
execute if score #zs room matches 5 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -20 38 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 40 210 -60 40 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 59 210 -60 59 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 41 210 -60 58 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 41 210 -59 58 210 -41 minecraft:air
execute if score #zs room matches 5 run fill 59 210 -40 59 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 210 -21 58 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 210 -40 58 210 -22 minecraft:air
execute if score #zs room matches 6 run fill 44 201 -53 46 201 -53 minecraft:podzol
execute if score #zs room matches 6 run fill 48 201 -51 52 201 -51 minecraft:podzol
execute if score #zs room matches 6 run fill 47 201 -50 49 201 -50 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 -50 53 201 -50 minecraft:podzol
execute if score #zs room matches 6 run fill 47 201 -49 47 201 -48 minecraft:podzol
execute if score #zs room matches 6 run fill 53 201 -49 54 201 -48 minecraft:podzol
execute if score #zs room matches 6 run fill 54 201 -47 54 201 -45 minecraft:podzol
execute if score #zs room matches 6 run fill 47 201 -46 47 201 -44 minecraft:podzol
execute if score #zs room matches 6 run fill 53 201 -46 53 201 -44 minecraft:podzol
execute if score #zs room matches 6 run fill 48 201 -44 49 201 -43 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 -44 52 201 -43 minecraft:podzol
execute if score #zs room matches 6 run fill 50 201 -43 50 201 -43 minecraft:podzol
execute if score #zs room matches 6 run fill 41 201 -41 42 201 -41 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 -39 37 201 -39 minecraft:podzol
execute if score #zs room matches 6 run fill 39 201 -39 39 201 -34 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -36 34 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -34 35 201 -30 minecraft:podzol
execute if score #zs room matches 6 run fill 40 201 -33 45 201 -33 minecraft:podzol
execute if score #zs room matches 6 run fill 43 201 -32 45 201 -32 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 -31 37 201 -29 minecraft:podzol
execute if score #zs room matches 6 run fill 41 201 -31 44 201 -31 minecraft:podzol
execute if score #zs room matches 6 run fill 38 201 -30 40 201 -30 minecraft:podzol
execute if score #zs room matches 6 run fill 44 201 -30 45 201 -30 minecraft:podzol
execute if score #zs room matches 6 run fill 38 201 -29 39 201 -28 minecraft:podzol
execute if score #zs room matches 6 run fill 45 201 -29 45 201 -28 minecraft:podzol
execute if score #zs room matches 6 run fill 40 201 -28 44 201 -28 minecraft:podzol
execute if score #zs room matches 6 run fill 46 201 -28 46 201 -28 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 -21 31 201 -21 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 -20 32 201 -20 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 -19 28 201 -13 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 -19 33 201 -19 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -18 34 201 -18 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -17 34 201 -12 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 -12 27 201 -11 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 -11 33 201 -11 minecraft:podzol
execute if score #zs room matches 6 run fill 45 201 -52 45 201 -52 minecraft:dirt
execute if score #zs room matches 6 run fill 45 202 -52 45 202 -52 minecraft:podzol
execute if score #zs room matches 6 run fill 50 201 -50 50 201 -44 minecraft:dirt
execute if score #zs room matches 6 run fill 50 202 -50 50 202 -44 minecraft:podzol
execute if score #zs room matches 6 run fill 48 201 -49 49 201 -45 minecraft:dirt
execute if score #zs room matches 6 run fill 48 202 -49 49 202 -45 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 -49 52 201 -45 minecraft:dirt
execute if score #zs room matches 6 run fill 51 202 -49 52 202 -45 minecraft:podzol
execute if score #zs room matches 6 run fill 47 201 -47 47 201 -47 minecraft:dirt
execute if score #zs room matches 6 run fill 47 202 -47 47 202 -47 minecraft:podzol
execute if score #zs room matches 6 run fill 53 201 -47 53 201 -47 minecraft:dirt
execute if score #zs room matches 6 run fill 53 202 -47 53 202 -47 minecraft:podzol
execute if score #zs room matches 6 run fill 38 201 -39 38 201 -31 minecraft:dirt
execute if score #zs room matches 6 run fill 38 202 -39 38 202 -31 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 -38 37 201 -32 minecraft:dirt
execute if score #zs room matches 6 run fill 36 202 -38 37 202 -32 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -36 35 201 -35 minecraft:dirt
execute if score #zs room matches 6 run fill 35 202 -36 35 202 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 39 201 -33 39 201 -31 minecraft:dirt
execute if score #zs room matches 6 run fill 39 202 -33 39 202 -31 minecraft:podzol
execute if score #zs room matches 6 run fill 40 201 -32 42 201 -32 minecraft:dirt
execute if score #zs room matches 6 run fill 40 202 -32 42 202 -32 minecraft:podzol
execute if score #zs room matches 6 run fill 40 201 -31 40 201 -31 minecraft:dirt
execute if score #zs room matches 6 run fill 40 202 -31 40 202 -31 minecraft:podzol
execute if score #zs room matches 6 run fill 41 201 -30 43 201 -29 minecraft:dirt
execute if score #zs room matches 6 run fill 41 202 -30 43 202 -29 minecraft:podzol
execute if score #zs room matches 6 run fill 40 201 -29 40 201 -29 minecraft:dirt
execute if score #zs room matches 6 run fill 40 202 -29 40 202 -29 minecraft:podzol
execute if score #zs room matches 6 run fill 44 201 -29 44 201 -29 minecraft:dirt
execute if score #zs room matches 6 run fill 44 202 -29 44 202 -29 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 -19 30 201 -16 minecraft:dirt
execute if score #zs room matches 6 run fill 29 202 -19 30 202 -16 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 -18 31 201 -12 minecraft:dirt
execute if score #zs room matches 6 run fill 31 202 -18 31 202 -12 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -17 32 201 -12 minecraft:dirt
execute if score #zs room matches 6 run fill 32 202 -17 32 202 -12 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 -13 29 201 -12 minecraft:dirt
execute if score #zs room matches 6 run fill 29 202 -13 29 202 -12 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 -12 28 201 -12 minecraft:dirt
execute if score #zs room matches 6 run fill 28 202 -12 28 202 -12 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 -12 30 201 -12 minecraft:dirt
execute if score #zs room matches 6 run fill 30 202 -12 30 202 -12 minecraft:podzol
execute if score #zs room matches 6 run fill 44 201 -52 44 201 -52 minecraft:stone
execute if score #zs room matches 6 run fill 44 202 -52 44 202 -52 minecraft:podzol
execute if score #zs room matches 6 run fill 46 201 -52 46 201 -52 minecraft:stone
execute if score #zs room matches 6 run fill 46 202 -52 46 202 -52 minecraft:podzol
execute if score #zs room matches 6 run fill 45 201 -51 45 202 -51 minecraft:dirt
execute if score #zs room matches 6 run fill 45 203 -51 45 203 -51 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 -13 30 202 -13 minecraft:dirt
execute if score #zs room matches 6 run fill 30 203 -13 30 203 -13 minecraft:podzol
execute if score #zs room matches 6 run fill 44 201 -51 44 202 -51 minecraft:stone
execute if score #zs room matches 6 run fill 44 203 -51 44 203 -51 minecraft:podzol
execute if score #zs room matches 6 run fill 46 201 -51 46 202 -51 minecraft:stone
execute if score #zs room matches 6 run fill 46 203 -51 46 203 -51 minecraft:podzol
execute if score #zs room matches 6 run fill 42 201 -50 46 203 -47 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 42 204 -50 46 204 -47 minecraft:podzol
execute if score #zs room matches 6 run fill 41 201 -48 41 203 -45 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 41 204 -48 41 204 -45 minecraft:podzol
execute if score #zs room matches 6 run fill 42 201 -46 44 203 -45 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 42 204 -46 44 204 -45 minecraft:podzol
execute if score #zs room matches 6 run fill 41 201 -50 41 203 -49 minecraft:stone
execute if score #zs room matches 6 run fill 41 204 -50 41 204 -49 minecraft:podzol
execute if score #zs room matches 6 run fill 45 201 -46 46 203 -45 minecraft:stone
execute if score #zs room matches 6 run fill 45 204 -46 46 204 -45 minecraft:podzol
execute if score #zs room matches 6 run fill 46 201 -32 46 205 -30 minecraft:stone
execute if score #zs room matches 6 run fill 46 206 -32 46 206 -30 minecraft:podzol
execute if score #zs room matches 6 run fill 45 201 -31 45 205 -31 minecraft:stone
execute if score #zs room matches 6 run fill 45 206 -31 45 206 -31 minecraft:podzol
execute if score #zs room matches 6 run fill 47 201 -31 47 205 -31 minecraft:stone
execute if score #zs room matches 6 run fill 47 206 -31 47 206 -31 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 -39 32 206 -37 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 30 207 -39 32 207 -37 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -38 35 206 -37 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 33 207 -38 35 207 -37 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -39 35 206 -39 minecraft:stone
execute if score #zs room matches 6 run fill 33 207 -39 35 207 -39 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 -15 30 207 -14 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 30 208 -15 30 208 -14 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 -14 29 207 -14 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 29 208 -14 29 208 -14 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 -15 29 207 -15 minecraft:stone
execute if score #zs room matches 6 run fill 29 208 -15 29 208 -15 minecraft:podzol
execute if score #zs room matches 6 run fill 51 186 -41 57 199 -32 minecraft:stone
execute if score #zs room matches 7 run fill 51 186 -30 57 199 -21 minecraft:stone
execute if score #zs room matches 8 run fill 39 186 -26 46 199 -21 minecraft:stone
execute if score #zs room matches 9 run fill 20 186 -9 25 199 -5 minecraft:stone
execute if score #zs room matches 9 run fill 27 186 -9 39 199 -5 minecraft:stone
execute if score #zs room matches 10 run fill 52 186 -40 56 186 -33 minecraft:dirt
execute if score #zs room matches 10 run fill 52 187 -40 56 188 -33 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 10 run fill 52 189 -40 56 201 -33 minecraft:air
execute if score #zs room matches 10 run fill 52 186 -29 56 186 -22 minecraft:dirt
execute if score #zs room matches 10 run fill 52 187 -29 56 188 -22 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 10 run fill 52 189 -29 56 201 -22 minecraft:air
execute if score #zs room matches 11 run fill 40 186 -25 45 186 -22 minecraft:dirt
execute if score #zs room matches 11 run fill 40 187 -25 45 188 -22 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 11 run fill 40 189 -25 45 201 -22 minecraft:air
execute if score #zs room matches 11 run fill 21 186 -8 24 186 -6 minecraft:dirt
execute if score #zs room matches 11 run fill 21 187 -8 24 188 -6 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 11 run fill 21 189 -8 24 201 -6 minecraft:air
execute if score #zs room matches 11 run fill 28 186 -8 38 186 -6 minecraft:dirt
execute if score #zs room matches 11 run fill 28 187 -8 38 188 -6 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 11 run fill 28 189 -8 38 201 -6 minecraft:air
execute if score #zs room matches 12 positioned 48 201 -40 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 12 positioned 29 202 -21 run function rlk:room/prop/sf_rock
execute if score #zs room matches 12 positioned 24 201 -17 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 12 positioned 34 201 -24 run function rlk:room/prop/sf_bush
execute if score #zs room matches 12 positioned 44 201 -40 run function rlk:room/prop/sf_bush
execute if score #zs room matches 12 positioned 45 201 -55 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 12 positioned 36 201 -28 run function rlk:room/prop/sf_rock
execute if score #zs room matches 12 positioned 28 202 -11 run function rlk:room/prop/sf_log_x
execute if score #zs room matches 12 positioned 23 201 -20 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 12 positioned 50 201 -32 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 12 positioned 54 201 -59 run function rlk:room/prop/sf_rock
execute if score #zs room matches 12 positioned 36 201 -16 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 12 positioned 54 201 -53 run function rlk:room/prop/sf_rock
execute if score #zs room matches 12 positioned 26 201 -24 run function rlk:room/prop/sf_bush
execute if score #zs room matches 12 positioned 41 201 -36 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 12 positioned 50 201 -55 run function rlk:room/prop/sf_rock
execute if score #zs room matches 12 positioned 25 201 -5 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 12 positioned 47 202 -50 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 12 positioned 44 205 -47 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 12 positioned 45 201 -36 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 12 positioned 26 201 -35 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 12 positioned 23 201 -15 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 12 positioned 50 201 -29 run function rlk:room/prop/sf_rock
execute if score #zs room matches 12 positioned 49 203 -47 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 12 positioned 39 201 -26 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 12 positioned 36 201 -21 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 12 positioned 41 201 -55 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 12 positioned 23 201 -24 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 12 positioned 56 201 -36 run function rlk:room/prop/sf_fern
execute if score #zs room matches 12 positioned 42 201 -39 run function rlk:room/prop/sf_fern
execute if score #zs room matches 12 positioned 23 201 -15 run function rlk:room/prop/sf_moss
execute if score #zs room matches 12 positioned 49 201 -39 run function rlk:room/prop/sf_fern
execute if score #zs room matches 12 positioned 54 201 -52 run function rlk:room/prop/sf_fern
execute if score #zs room matches 12 positioned 25 201 -25 run function rlk:room/prop/sf_flower
execute if score #zs room matches 12 positioned 31 201 -24 run function rlk:room/prop/sf_fern
execute if score #zs room matches 12 positioned 41 201 -36 run function rlk:room/prop/sf_fern
execute if score #zs room matches 12 positioned 27 201 -19 run function rlk:room/prop/sf_fern
execute if score #zs room matches 12 positioned 54 202 -49 run function rlk:room/prop/sf_fern
execute if score #zs room matches 12 positioned 45 202 -53 run function rlk:room/prop/sf_fern
execute if score #zs room matches 12 positioned 49 201 -31 run function rlk:room/prop/sf_fern
execute if score #zs room matches 12 positioned 37 201 -8 run function rlk:room/prop/sf_fern
execute if score #zs room matches 12 positioned 48 203 -49 run function rlk:room/prop/sf_flower
execute if score #zs room matches 12 positioned 55 201 -30 run function rlk:room/prop/sf_fern
execute if score #zs room matches 12 positioned 43 201 -36 run function rlk:room/prop/sf_fern
execute if score #zs room matches 12 positioned 44 201 -42 run function rlk:room/prop/p_litter
execute if score #zs room matches 12 positioned 43 201 -40 run function rlk:room/prop/sf_moss
execute if score #zs room matches 12 positioned 23 201 -34 run function rlk:room/prop/sf_fern
execute if score #zs room matches 12 positioned 32 203 -17 run function rlk:room/prop/sf_moss
execute if score #zs room matches 12 positioned 32 201 -27 run function rlk:room/prop/sf_moss
execute if score #zs room matches 12 positioned 57 201 -56 run function rlk:room/prop/sf_fern
execute if score #zs room matches 12 positioned 58 201 -30 run function rlk:room/prop/sf_fern
execute if score #zs room matches 12 positioned 56 201 -26 run function rlk:room/prop/sf_moss
execute if score #zs room matches 12 positioned 37 203 -36 run function rlk:room/prop/sf_fern
execute if score #zs room matches 12 positioned 53 201 -28 run function rlk:room/prop/sf_fern
execute if score #zs room matches 12 positioned 24 201 -23 run function rlk:room/prop/sf_fern
execute if score #zs room matches 12 positioned 21 201 -2 run function rlk:room/prop/sf_moss
execute if score #zs room matches 12 positioned 54 201 -34 run function rlk:room/prop/sf_fern
execute if score #zs room matches 12 positioned 47 201 -26 run function rlk:room/prop/p_litter
execute if score #zs room matches 12 positioned 48 201 -24 run function rlk:room/prop/sf_moss
execute if score #zs room matches 12 positioned 38 201 -25 run function rlk:room/prop/sf_moss
execute if score #zs room matches 12 positioned 28 202 -14 run function rlk:room/prop/sf_moss
execute if score #zs room matches 12 positioned 47 202 -46 run function rlk:room/prop/sf_flower
execute if score #zs room matches 12 positioned 48 201 -54 run function rlk:room/prop/sf_fern
execute if score #zs room matches 12 positioned 51 203 -49 run function rlk:room/prop/sf_fern
execute if score #zs room matches 12 positioned 54 201 -50 run function rlk:room/prop/sf_moss
execute if score #zs room matches 12 positioned 42 201 -56 run function rlk:room/prop/sf_fern
execute if score #zs room matches 12 run setblock 29 209 -14 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 12 run setblock 30 208 -39 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 12 run setblock 30 208 -38 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 12 run setblock 30 209 -15 minecraft:fern keep
execute if score #zs room matches 12 run setblock 30 209 -14 minecraft:fern keep
execute if score #zs room matches 12 run setblock 31 208 -39 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 12 run setblock 31 208 -38 minecraft:fern keep
execute if score #zs room matches 12 run setblock 31 208 -37 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 12 run setblock 32 208 -37 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 12 run setblock 33 208 -38 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 12 run setblock 33 208 -37 minecraft:fern keep
execute if score #zs room matches 12 run setblock 34 208 -39 minecraft:fern keep
execute if score #zs room matches 12 run setblock 35 208 -39 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 12 run setblock 35 208 -37 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 12 run setblock 45 207 -31 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 12 run setblock 46 207 -30 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 12 run setblock 47 207 -31 minecraft:jungle_leaves[persistent=true] keep
return 13
