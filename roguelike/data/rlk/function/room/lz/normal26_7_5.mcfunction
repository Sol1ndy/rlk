# 구역 건설 (normal26_7, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 3 run fill 21 201 -20 38 208 -2 minecraft:air
execute if score #zs room matches 3 run fill 21 209 -20 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -60 59 200 -41 minecraft:podzol
execute if score #zs room matches 3 run fill 40 201 -60 40 209 -41 minecraft:moss_block
execute if score #zs room matches 3 run fill 59 201 -60 59 209 -41 minecraft:moss_block
execute if score #zs room matches 4 run fill 41 201 -60 58 209 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill 41 201 -59 58 208 -41 minecraft:air
execute if score #zs room matches 4 run fill 41 209 -59 58 209 -41 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 -40 59 200 -21 minecraft:podzol
execute if score #zs room matches 5 run fill 59 201 -40 59 209 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill 40 201 -21 58 209 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill 40 201 -40 58 208 -22 minecraft:air
execute if score #zs room matches 5 run fill 40 209 -40 58 209 -22 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 31 200 -34 34 200 -33 minecraft:moss_block
execute if score #zs room matches 5 run fill 25 200 -21 27 200 -18 minecraft:packed_mud
execute if score #zs room matches 5 run fill 44 200 -52 45 200 -51 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 49 200 -36 53 200 -34 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 54 200 -59 55 200 -56 minecraft:packed_mud
execute if score #zs room matches 5 run fill 33 200 -22 34 200 -20 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 54 200 -54 55 200 -51 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 29 200 -15 33 200 -13 minecraft:packed_mud
execute if score #zs room matches 5 run fill 30 200 -6 33 200 -3 minecraft:moss_block
execute if score #zs room matches 5 run fill 30 200 -13 33 200 -11 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 209 -28 20 210 -28 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 201 -28 20 210 -28 minecraft:jungle_log
execute if score #zs room matches 6 run fill 20 204 -32 20 206 -29 minecraft:stone
execute if score #zs room matches 6 run fill 32 210 -40 36 210 -40 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill 28 201 -40 33 202 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 30 201 -40 30 210 -40 minecraft:jungle_log
execute if score #zs room matches 6 run fill 37 210 -40 38 210 -40 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill 28 210 -40 29 210 -40 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill 20 202 -12 20 204 -12 minecraft:stone
execute if score #zs room matches 6 run fill 20 201 -9 20 210 -9 minecraft:jungle_log
execute if score #zs room matches 6 run fill 20 205 -10 20 208 -10 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 39 209 -13 39 210 -12 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill 39 209 -7 39 209 -6 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 39 210 -6 39 210 -6 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill 39 209 -15 39 210 -10 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 6 run fill 39 210 -8 39 210 -3 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 6 run fill 23 201 -1 25 201 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 21 209 -1 26 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill 28 210 -1 30 210 -1 minecraft:mud_bricks
execute if score #zs room matches 6 run fill 30 209 -1 30 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill 23 209 -1 24 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill 33 209 -1 37 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill 40 209 -58 40 210 -54 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill 40 201 -46 40 210 -46 minecraft:jungle_log
execute if score #zs room matches 6 run fill 40 201 -41 40 210 -41 minecraft:jungle_log
execute if score #zs room matches 6 run fill 40 210 -49 40 210 -49 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill 40 210 -45 40 210 -41 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 6 run fill 59 207 -60 59 208 -59 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 59 210 -47 59 210 -45 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill 59 202 -56 59 205 -53 minecraft:mud_bricks
execute if score #zs room matches 6 run fill 55 210 -60 59 210 -60 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill 45 209 -60 47 209 -60 minecraft:stone
execute if score #zs room matches 6 run fill 48 209 -60 53 210 -60 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 6 run fill 40 201 -60 42 201 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 59 205 -33 59 206 -29 minecraft:stone
execute if score #zs room matches 6 run fill 59 202 -32 59 205 -29 minecraft:stone
execute if score #zs room matches 6 run fill 59 209 -37 59 210 -33 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill 54 210 -21 55 210 -21 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill 42 206 -21 43 206 -21 minecraft:stone
execute if score #zs room matches 6 run fill 47 202 -21 51 204 -21 minecraft:mud_bricks
execute if score #zs room matches 6 run fill 57 209 -21 58 210 -21 minecraft:stone
execute if score #zs room matches 6 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 21 210 -40 39 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 21 210 -39 39 210 -21 minecraft:air
execute if score #zs room matches 6 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 21 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 21 210 -20 38 210 -2 minecraft:air
execute if score #zs room matches 6 run fill 40 210 -60 40 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 59 210 -60 59 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 41 210 -60 58 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 41 210 -59 58 210 -41 minecraft:air
execute if score #zs room matches 6 run fill 59 210 -40 59 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 210 -21 58 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 210 -40 58 210 -22 minecraft:air
execute if score #zs room matches 6 run fill 52 201 -46 53 201 -45 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 -45 51 201 -44 minecraft:podzol
execute if score #zs room matches 6 run fill 54 201 -45 55 201 -45 minecraft:podzol
execute if score #zs room matches 6 run fill 50 201 -44 50 201 -40 minecraft:podzol
execute if score #zs room matches 6 run fill 55 201 -44 56 201 -44 minecraft:podzol
execute if score #zs room matches 6 run fill 49 201 -43 49 201 -41 minecraft:podzol
execute if score #zs room matches 6 run fill 56 201 -43 57 201 -41 minecraft:podzol
execute if score #zs room matches 6 run fill 40 201 -40 41 201 -39 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 -40 51 201 -39 minecraft:podzol
execute if score #zs room matches 6 run fill 55 201 -40 56 201 -40 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -39 34 201 -39 minecraft:podzol
execute if score #zs room matches 6 run fill 42 201 -39 42 201 -39 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 -39 55 201 -39 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 -38 33 201 -38 minecraft:podzol
execute if score #zs room matches 6 run fill 39 201 -38 39 201 -23 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 -38 54 201 -38 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -37 32 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 -35 31 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -35 34 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -34 37 201 -34 minecraft:podzol
execute if score #zs room matches 6 run fill 38 201 -33 38 201 -24 minecraft:podzol
execute if score #zs room matches 6 run fill 47 201 -33 47 201 -31 minecraft:podzol
execute if score #zs room matches 6 run fill 48 201 -32 48 201 -30 minecraft:podzol
execute if score #zs room matches 6 run fill 49 201 -31 49 201 -23 minecraft:podzol
execute if score #zs room matches 6 run fill 40 201 -30 46 201 -30 minecraft:podzol
execute if score #zs room matches 6 run fill 50 201 -30 50 201 -24 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 -27 51 201 -27 minecraft:podzol
execute if score #zs room matches 6 run fill 40 201 -24 40 201 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 48 201 -24 48 201 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 41 201 -23 41 201 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 47 201 -23 47 201 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 42 201 -22 46 201 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 -12 22 201 -12 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -12 36 201 -12 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 -11 24 201 -11 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 -11 35 201 -11 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 -10 24 201 -10 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 -10 34 201 -7 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 -9 25 201 -7 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -7 35 201 -6 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 -6 24 201 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 -6 38 201 -6 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 -5 23 201 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 -4 22 201 -4 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 -44 54 201 -40 minecraft:dirt
execute if score #zs room matches 6 run fill 52 202 -44 54 202 -40 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 -43 51 201 -41 minecraft:dirt
execute if score #zs room matches 6 run fill 51 202 -43 51 202 -41 minecraft:podzol
execute if score #zs room matches 6 run fill 55 201 -43 55 201 -41 minecraft:dirt
execute if score #zs room matches 6 run fill 55 202 -43 55 202 -41 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -39 39 201 -39 minecraft:dirt
execute if score #zs room matches 6 run fill 35 202 -39 39 202 -39 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 -38 38 201 -36 minecraft:dirt
execute if score #zs room matches 6 run fill 34 202 -38 38 202 -36 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -37 33 201 -36 minecraft:dirt
execute if score #zs room matches 6 run fill 33 202 -37 33 202 -36 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -35 38 201 -35 minecraft:dirt
execute if score #zs room matches 6 run fill 35 202 -35 38 202 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 38 201 -34 38 201 -34 minecraft:dirt
execute if score #zs room matches 6 run fill 38 202 -34 38 202 -34 minecraft:podzol
execute if score #zs room matches 6 run fill 47 201 -30 47 201 -24 minecraft:dirt
execute if score #zs room matches 6 run fill 47 202 -30 47 202 -24 minecraft:podzol
execute if score #zs room matches 6 run fill 40 201 -29 46 201 -25 minecraft:dirt
execute if score #zs room matches 6 run fill 40 202 -29 46 202 -25 minecraft:podzol
execute if score #zs room matches 7 run fill 48 201 -29 48 201 -25 minecraft:dirt
execute if score #zs room matches 7 run fill 48 202 -29 48 202 -25 minecraft:podzol
execute if score #zs room matches 7 run fill 41 201 -24 46 201 -24 minecraft:dirt
execute if score #zs room matches 7 run fill 41 202 -24 46 202 -24 minecraft:podzol
execute if score #zs room matches 7 run fill 42 201 -23 46 201 -23 minecraft:dirt
execute if score #zs room matches 7 run fill 42 202 -23 46 202 -23 minecraft:podzol
execute if score #zs room matches 7 run fill 21 201 -11 22 201 -11 minecraft:dirt
execute if score #zs room matches 7 run fill 21 202 -11 22 202 -11 minecraft:podzol
execute if score #zs room matches 7 run fill 36 201 -11 36 201 -7 minecraft:dirt
execute if score #zs room matches 7 run fill 36 202 -11 36 202 -7 minecraft:podzol
execute if score #zs room matches 7 run fill 23 201 -10 23 201 -10 minecraft:dirt
execute if score #zs room matches 7 run fill 23 202 -10 23 202 -10 minecraft:podzol
execute if score #zs room matches 7 run fill 35 201 -10 35 201 -8 minecraft:dirt
execute if score #zs room matches 7 run fill 35 202 -10 35 202 -8 minecraft:podzol
execute if score #zs room matches 7 run fill 37 201 -10 38 201 -7 minecraft:dirt
execute if score #zs room matches 7 run fill 37 202 -10 38 202 -7 minecraft:podzol
execute if score #zs room matches 7 run fill 24 201 -9 24 201 -7 minecraft:dirt
execute if score #zs room matches 7 run fill 24 202 -9 24 202 -7 minecraft:podzol
execute if score #zs room matches 7 run fill 23 201 -6 23 201 -6 minecraft:dirt
execute if score #zs room matches 7 run fill 23 202 -6 23 202 -6 minecraft:podzol
execute if score #zs room matches 7 run fill 21 201 -5 22 201 -5 minecraft:dirt
execute if score #zs room matches 7 run fill 21 202 -5 22 202 -5 minecraft:podzol
execute if score #zs room matches 7 run fill 21 201 -10 22 202 -6 minecraft:dirt
execute if score #zs room matches 7 run fill 21 203 -10 22 203 -6 minecraft:podzol
execute if score #zs room matches 7 run fill 23 201 -9 23 202 -7 minecraft:dirt
execute if score #zs room matches 7 run fill 23 203 -9 23 203 -7 minecraft:podzol
execute if score #zs room matches 7 run fill 52 201 -23 56 205 -23 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill 52 206 -23 56 206 -23 minecraft:podzol
execute if score #zs room matches 7 run fill 54 201 -22 56 205 -22 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill 54 206 -22 56 206 -22 minecraft:podzol
execute if score #zs room matches 7 run fill 52 201 -22 53 205 -22 minecraft:stone
execute if score #zs room matches 7 run fill 52 206 -22 53 206 -22 minecraft:podzol
execute if score #zs room matches 7 run fill 49 201 -48 50 206 -48 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill 49 207 -48 50 207 -48 minecraft:podzol
execute if score #zs room matches 7 run fill 30 201 -37 31 206 -36 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill 30 207 -37 31 207 -36 minecraft:podzol
execute if score #zs room matches 7 run fill 49 201 -49 50 206 -49 minecraft:stone
execute if score #zs room matches 7 run fill 49 207 -49 50 207 -49 minecraft:podzol
execute if score #zs room matches 7 run fill 28 201 -9 29 206 -8 minecraft:stone
execute if score #zs room matches 7 run fill 28 207 -9 29 207 -8 minecraft:podzol
execute if score #zs room matches 7 run fill 54 201 -48 54 207 -46 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill 54 208 -48 54 208 -46 minecraft:podzol
execute if score #zs room matches 7 run fill 53 201 -47 53 207 -47 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill 53 208 -47 53 208 -47 minecraft:podzol
execute if score #zs room matches 7 run fill 55 201 -47 55 207 -47 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill 55 208 -47 55 208 -47 minecraft:podzol
execute if score #zs room matches 7 run fill 37 201 -14 38 207 -13 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill 37 208 -14 38 208 -13 minecraft:podzol
execute if score #zs room matches 7 run fill 37 201 -12 38 207 -11 minecraft:stone
execute if score #zs room matches 7 run fill 37 208 -12 38 208 -11 minecraft:podzol
execute if score #zs room matches 7 positioned 52 203 -41 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 7 positioned 44 203 -29 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 7 positioned 27 201 -17 run function rlk:room/prop/sf_mush_brown
execute if score #zs room matches 7 positioned 48 201 -41 run function rlk:room/prop/sf_log_z
execute if score #zs room matches 7 positioned 32 201 -6 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 7 positioned 31 201 -19 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 7 positioned 26 201 -24 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 7 positioned 53 201 -32 run function rlk:room/prop/sf_bush
execute if score #zs room matches 7 positioned 28 201 -20 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 7 positioned 26 201 -14 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 7 positioned 57 201 -29 run function rlk:room/prop/sf_rock
execute if score #zs room matches 7 positioned 55 201 -55 run function rlk:room/prop/sf_moss
execute if score #zs room matches 7 positioned 24 201 -23 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 45 201 -55 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 25 201 -33 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 58 201 -28 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 37 201 -19 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 49 201 -38 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 positioned 32 201 -12 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 21 201 -20 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 33 202 -35 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 43 201 -58 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 37 201 -29 run function rlk:room/prop/sf_moss
execute if score #zs room matches 7 positioned 57 201 -36 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 41 201 -32 run function rlk:room/prop/sf_moss
execute if score #zs room matches 7 positioned 26 201 -20 run function rlk:room/prop/sf_flower
execute if score #zs room matches 7 positioned 52 201 -34 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 positioned 23 201 -13 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 36 203 -11 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 53 201 -51 run function rlk:room/prop/sf_flower
execute if score #zs room matches 7 positioned 37 201 -25 run function rlk:room/prop/sf_flower
execute if score #zs room matches 7 positioned 36 201 -22 run function rlk:room/prop/sf_flower
execute if score #zs room matches 7 positioned 37 201 -17 run function rlk:room/prop/sf_moss
execute if score #zs room matches 7 positioned 37 203 -35 run function rlk:room/prop/sf_flower
execute if score #zs room matches 7 positioned 41 201 -47 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 34 201 -24 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 positioned 56 201 -55 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 42 201 -44 run function rlk:room/prop/sf_moss
execute if score #zs room matches 7 positioned 31 201 -11 run function rlk:room/prop/sf_flower
execute if score #zs room matches 7 positioned 32 201 -34 run function rlk:room/prop/sf_flower
execute if score #zs room matches 7 positioned 49 202 -25 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 34 202 -35 run function rlk:room/prop/sf_flower
execute if score #zs room matches 7 positioned 22 201 -22 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 57 201 -35 run function rlk:room/prop/sf_moss
execute if score #zs room matches 7 positioned 46 201 -31 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 28 201 -12 run function rlk:room/prop/sf_moss
execute if score #zs room matches 7 positioned 25 201 -30 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 32 202 -39 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 50 201 -52 run function rlk:room/prop/sf_moss
execute if score #zs room matches 7 positioned 27 201 -19 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 43 201 -55 run function rlk:room/prop/sf_flower
execute if score #zs room matches 7 positioned 54 201 -25 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 56 201 -30 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 45 203 -23 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 run setblock 28 208 -8 minecraft:fern keep
execute if score #zs room matches 7 run setblock 29 208 -9 minecraft:fern keep
execute if score #zs room matches 7 run setblock 30 208 -37 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 30 208 -36 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 37 209 -11 minecraft:fern keep
execute if score #zs room matches 7 run setblock 38 209 -14 minecraft:fern keep
execute if score #zs room matches 7 run setblock 38 209 -13 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 38 209 -11 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 49 208 -48 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 52 207 -23 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 52 207 -22 minecraft:fern keep
execute if score #zs room matches 7 run setblock 53 209 -47 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 53 207 -23 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 53 207 -22 minecraft:fern keep
execute if score #zs room matches 7 run setblock 54 209 -47 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 54 209 -46 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 54 207 -23 minecraft:fern keep
execute if score #zs room matches 7 run setblock 54 207 -22 minecraft:fern keep
execute if score #zs room matches 7 run setblock 55 209 -47 minecraft:fern keep
execute if score #zs room matches 7 run setblock 55 207 -23 minecraft:fern keep
execute if score #zs room matches 7 run setblock 56 207 -22 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 8 positioned 44 201 -43 run function rlk:room/prop/sf_tree_b
return 8
