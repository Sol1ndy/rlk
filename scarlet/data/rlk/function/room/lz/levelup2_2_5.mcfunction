# 구역 건설 (levelup2_2, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:moss_block
execute if score #zs room matches 1 run fill 1 201 -40 19 209 -40 minecraft:moss_block
execute if score #zs room matches 1 run fill 1 201 -21 19 209 -21 minecraft:moss_block
execute if score #zs room matches 1 run fill 1 201 -39 19 208 -22 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -39 19 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill 39 201 -40 39 209 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 201 -40 38 209 -40 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 201 -39 38 208 -21 minecraft:air
execute if score #zs room matches 2 run fill 20 209 -39 38 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill 20 201 -20 20 209 -1 minecraft:moss_block
execute if score #zs room matches 3 run fill 21 201 -1 39 209 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill 21 201 -20 39 208 -2 minecraft:air
execute if score #zs room matches 4 run fill 21 209 -20 39 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 -20 59 200 -1 minecraft:podzol
execute if score #zs room matches 4 run fill 59 201 -20 59 209 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill 40 201 -20 58 209 -20 minecraft:moss_block
execute if score #zs room matches 5 run fill 40 201 -1 58 209 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill 40 201 -19 58 208 -2 minecraft:air
execute if score #zs room matches 5 run fill 40 209 -19 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 5 200 -34 7 200 -33 minecraft:packed_mud
execute if score #zs room matches 5 run fill 49 200 -6 50 200 -4 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 55 200 -4 57 200 -2 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 14 200 -26 18 200 -25 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 0 209 -27 0 210 -23 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 0 210 -27 0 210 -26 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 210 -27 0 210 -22 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 208 -30 0 209 -28 minecraft:mud_bricks
execute if score #zs room matches 5 run fill 0 209 -40 0 210 -38 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 13 202 -40 17 203 -40 minecraft:stone
execute if score #zs room matches 5 run fill 11 210 -40 12 210 -40 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 3 209 -40 3 210 -40 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 7 201 -21 7 210 -21 minecraft:jungle_log
execute if score #zs room matches 5 run fill 11 209 -21 12 210 -21 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill 3 210 -21 4 210 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 16 201 -21 18 204 -21 minecraft:mud_bricks
execute if score #zs room matches 5 run fill 3 209 -21 4 210 -21 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 209 -40 39 209 -35 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 39 203 -27 39 203 -23 minecraft:stone
execute if score #zs room matches 5 run fill 39 210 -31 39 210 -27 minecraft:stone
execute if score #zs room matches 5 run fill 39 202 -34 39 202 -31 minecraft:stone
execute if score #zs room matches 5 run fill 30 210 -40 35 210 -40 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 27 210 -40 29 210 -40 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 209 -40 20 210 -40 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 25 210 -40 27 210 -40 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 36 210 -40 38 210 -40 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 206 -17 20 208 -13 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 20 209 -12 20 210 -7 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 209 -19 20 210 -14 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 201 -20 20 210 -20 minecraft:jungle_log
execute if score #zs room matches 5 run fill 26 207 -1 30 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 24 203 -1 29 205 -1 minecraft:stone
execute if score #zs room matches 5 run fill 26 209 -1 30 210 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 22 210 -1 24 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 32 204 -1 36 206 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 59 209 -11 59 210 -6 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 209 -12 59 210 -7 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 208 -6 59 210 -4 minecraft:stone
execute if score #zs room matches 5 run fill 59 205 -11 59 208 -9 minecraft:stone
execute if score #zs room matches 5 run fill 59 206 -18 59 209 -17 minecraft:mud_bricks
execute if score #zs room matches 5 run fill 43 204 -20 45 206 -20 minecraft:stone
execute if score #zs room matches 5 run fill 40 204 -20 45 205 -20 minecraft:mud_bricks
execute if score #zs room matches 6 run fill 55 210 -20 55 210 -20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill 53 210 -1 55 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill 57 205 -1 59 208 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 52 209 -1 57 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 1 210 -40 19 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 1 210 -21 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 1 210 -39 19 210 -22 minecraft:air
execute if score #zs room matches 6 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 20 210 -40 38 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 20 210 -39 38 210 -21 minecraft:air
execute if score #zs room matches 6 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 21 210 -1 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 21 210 -20 39 210 -2 minecraft:air
execute if score #zs room matches 6 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 210 -20 58 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 210 -19 58 210 -2 minecraft:air
execute if score #zs room matches 6 run fill 32 201 -39 32 201 -38 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 -37 31 201 -37 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -36 32 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -35 34 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -34 35 201 -33 minecraft:podzol
execute if score #zs room matches 6 run fill 37 201 -33 38 201 -33 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 -32 36 201 -32 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 -27 6 201 -27 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -26 36 201 -18 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 -25 34 201 -17 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 -24 3 201 -24 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -24 27 201 -12 minecraft:podzol
execute if score #zs room matches 6 run fill 37 201 -24 37 201 -20 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 -23 3 201 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 -22 26 201 -12 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 -21 23 201 -13 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 -20 22 201 -14 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 -19 21 201 -15 minecraft:podzol
execute if score #zs room matches 6 run fill 57 201 -19 57 201 -18 minecraft:podzol
execute if score #zs room matches 6 run fill 58 201 -18 58 201 -17 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 -17 54 201 -17 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 -16 31 201 -15 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 -16 53 201 -16 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 -15 52 201 -13 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 -14 30 201 -14 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 -13 29 201 -13 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 -12 28 201 -12 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 -12 53 201 -11 minecraft:podzol
execute if score #zs room matches 6 run fill 54 201 -11 54 201 -10 minecraft:podzol
execute if score #zs room matches 6 run fill 58 201 -11 58 201 -10 minecraft:podzol
execute if score #zs room matches 6 run fill 53 201 -10 53 201 -10 minecraft:podzol
execute if score #zs room matches 6 run fill 55 201 -10 57 201 -9 minecraft:podzol
execute if score #zs room matches 6 run fill 38 201 -9 40 201 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 44 201 -9 46 201 -9 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 -8 37 201 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 41 201 -8 42 201 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -7 35 201 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 43 201 -7 43 201 -6 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 -5 34 201 -3 minecraft:podzol
execute if score #zs room matches 6 run fill 43 201 -4 43 201 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 44 201 -3 44 201 -3 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -39 34 201 -39 minecraft:dirt
execute if score #zs room matches 6 run fill 33 202 -39 34 202 -39 minecraft:podzol
execute if score #zs room matches 6 run fill 38 201 -39 38 201 -39 minecraft:dirt
execute if score #zs room matches 6 run fill 38 202 -39 38 202 -39 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -38 33 201 -36 minecraft:dirt
execute if score #zs room matches 6 run fill 33 202 -38 33 202 -36 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -37 32 201 -37 minecraft:dirt
execute if score #zs room matches 6 run fill 32 202 -37 32 202 -37 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 -36 34 201 -36 minecraft:dirt
execute if score #zs room matches 6 run fill 34 202 -36 34 202 -36 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -35 35 201 -35 minecraft:dirt
execute if score #zs room matches 6 run fill 35 202 -35 35 202 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 38 201 -35 38 201 -34 minecraft:dirt
execute if score #zs room matches 6 run fill 38 202 -35 38 202 -34 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 -34 37 201 -34 minecraft:dirt
execute if score #zs room matches 6 run fill 36 202 -34 37 202 -34 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 -33 36 201 -33 minecraft:dirt
execute if score #zs room matches 6 run fill 36 202 -33 36 202 -33 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 -23 2 201 -22 minecraft:dirt
execute if score #zs room matches 6 run fill 1 202 -23 2 202 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 55 201 -17 57 201 -11 minecraft:dirt
execute if score #zs room matches 6 run fill 55 202 -17 57 202 -11 minecraft:podzol
execute if score #zs room matches 6 run fill 54 201 -16 54 201 -12 minecraft:dirt
execute if score #zs room matches 6 run fill 54 202 -16 54 202 -12 minecraft:podzol
execute if score #zs room matches 6 run fill 58 201 -16 58 201 -12 minecraft:dirt
execute if score #zs room matches 6 run fill 58 202 -16 58 202 -12 minecraft:podzol
execute if score #zs room matches 6 run fill 53 201 -15 53 201 -13 minecraft:dirt
execute if score #zs room matches 6 run fill 53 202 -15 53 202 -13 minecraft:podzol
execute if score #zs room matches 6 run fill 41 201 -13 41 201 -13 minecraft:dirt
execute if score #zs room matches 6 run fill 41 202 -13 41 202 -13 minecraft:podzol
execute if score #zs room matches 6 run fill 45 201 -10 45 201 -10 minecraft:dirt
execute if score #zs room matches 6 run fill 45 202 -10 45 202 -10 minecraft:podzol
execute if score #zs room matches 6 run fill 41 201 -12 41 201 -12 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 41 202 -12 41 202 -12 minecraft:podzol
execute if score #zs room matches 6 run fill 44 201 -10 44 201 -10 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 44 202 -10 44 202 -10 minecraft:podzol
execute if score #zs room matches 6 run fill 46 201 -10 46 201 -10 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 46 202 -10 46 202 -10 minecraft:podzol
execute if score #zs room matches 6 run fill 41 201 -14 41 201 -14 minecraft:stone
execute if score #zs room matches 6 run fill 41 202 -14 41 202 -14 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -39 37 202 -36 minecraft:dirt
execute if score #zs room matches 6 run fill 35 203 -39 37 203 -36 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 -38 34 202 -37 minecraft:dirt
execute if score #zs room matches 6 run fill 34 203 -38 34 203 -37 minecraft:podzol
execute if score #zs room matches 6 run fill 38 201 -38 38 202 -36 minecraft:dirt
execute if score #zs room matches 6 run fill 38 203 -38 38 203 -36 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 -35 37 202 -35 minecraft:dirt
execute if score #zs room matches 6 run fill 36 203 -35 37 203 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 40 201 -13 40 202 -13 minecraft:dirt
execute if score #zs room matches 6 run fill 40 203 -13 40 203 -13 minecraft:podzol
execute if score #zs room matches 6 run fill 42 201 -15 44 202 -13 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 42 203 -15 44 203 -13 minecraft:podzol
execute if score #zs room matches 6 run fill 48 201 -15 48 202 -11 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 48 203 -15 48 203 -11 minecraft:podzol
execute if score #zs room matches 6 run fill 40 201 -12 40 202 -12 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 40 203 -12 40 203 -12 minecraft:podzol
execute if score #zs room matches 6 run fill 45 201 -12 47 202 -11 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 45 203 -12 47 203 -11 minecraft:podzol
execute if score #zs room matches 6 run fill 45 201 -15 47 202 -13 minecraft:stone
execute if score #zs room matches 6 run fill 45 203 -15 47 203 -13 minecraft:podzol
execute if score #zs room matches 6 run fill 40 201 -14 40 202 -14 minecraft:stone
execute if score #zs room matches 6 run fill 40 203 -14 40 203 -14 minecraft:podzol
execute if score #zs room matches 6 run fill 42 201 -12 44 202 -11 minecraft:stone
execute if score #zs room matches 6 run fill 42 203 -12 44 203 -11 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 -15 39 203 -15 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill 34 204 -15 39 204 -15 minecraft:podzol
execute if score #zs room matches 7 run fill 34 201 -14 38 203 -13 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill 34 204 -14 38 204 -13 minecraft:podzol
execute if score #zs room matches 7 run fill 39 201 -12 39 203 -12 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill 39 204 -12 39 204 -12 minecraft:podzol
execute if score #zs room matches 7 run fill 39 201 -14 39 203 -13 minecraft:stone
execute if score #zs room matches 7 run fill 39 204 -14 39 204 -13 minecraft:podzol
execute if score #zs room matches 7 run fill 34 201 -12 38 203 -12 minecraft:stone
execute if score #zs room matches 7 run fill 34 204 -12 38 204 -12 minecraft:podzol
execute if score #zs room matches 7 run fill 15 201 -29 16 206 -29 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill 15 207 -29 16 207 -29 minecraft:podzol
execute if score #zs room matches 7 run fill 52 201 -4 52 206 -4 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill 52 207 -4 52 207 -4 minecraft:podzol
execute if score #zs room matches 7 run fill 15 201 -28 16 206 -28 minecraft:stone
execute if score #zs room matches 7 run fill 15 207 -28 16 207 -28 minecraft:podzol
execute if score #zs room matches 7 run fill 52 201 -6 52 206 -5 minecraft:stone
execute if score #zs room matches 7 run fill 52 207 -6 52 207 -5 minecraft:podzol
execute if score #zs room matches 7 run fill 51 201 -5 51 206 -5 minecraft:stone
execute if score #zs room matches 7 run fill 51 207 -5 51 207 -5 minecraft:podzol
execute if score #zs room matches 7 run fill 53 201 -5 53 206 -5 minecraft:stone
execute if score #zs room matches 7 run fill 53 207 -5 53 207 -5 minecraft:podzol
execute if score #zs room matches 7 run fill 54 201 -19 56 207 -18 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill 54 208 -19 56 208 -18 minecraft:podzol
execute if score #zs room matches 7 run fill 52 201 -18 53 207 -18 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill 52 208 -18 53 208 -18 minecraft:podzol
execute if score #zs room matches 7 run fill 44 201 -6 44 207 -5 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill 44 208 -6 44 208 -5 minecraft:podzol
execute if score #zs room matches 7 run fill 43 201 -5 43 207 -5 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill 43 208 -5 43 208 -5 minecraft:podzol
execute if score #zs room matches 7 run fill 52 201 -19 53 207 -19 minecraft:stone
execute if score #zs room matches 7 run fill 52 208 -19 53 208 -19 minecraft:podzol
execute if score #zs room matches 7 run fill 23 201 -11 24 207 -10 minecraft:stone
execute if score #zs room matches 7 run fill 23 208 -11 24 208 -10 minecraft:podzol
execute if score #zs room matches 7 run fill 45 201 -5 45 207 -5 minecraft:stone
execute if score #zs room matches 7 run fill 45 208 -5 45 208 -5 minecraft:podzol
execute if score #zs room matches 7 run fill 44 201 -4 44 207 -4 minecraft:stone
execute if score #zs room matches 7 run fill 44 208 -4 44 208 -4 minecraft:podzol
execute if score #zs room matches 7 positioned 13 201 -31 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 7 positioned 31 201 -10 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 7 positioned 27 201 -7 run function rlk:room/prop/sf_mush_brown
execute if score #zs room matches 7 positioned 55 201 -7 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 7 positioned 32 201 -6 run function rlk:room/prop/sf_rock
execute if score #zs room matches 7 positioned 26 202 -20 run function rlk:room/prop/sf_log_z
execute if score #zs room matches 7 positioned 10 201 -37 run function rlk:room/prop/sf_log_z
execute if score #zs room matches 7 positioned 6 201 -33 run function rlk:room/prop/sf_rock
execute if score #zs room matches 7 positioned 7 201 -28 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 7 positioned 26 201 -35 run function rlk:room/prop/sf_log_x
execute if score #zs room matches 7 positioned 38 205 -15 run function rlk:room/prop/sf_rock
execute if score #zs room matches 7 positioned 19 201 -29 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 7 positioned 22 201 -24 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 7 positioned 14 201 -35 run function rlk:room/prop/sf_bush
execute if score #zs room matches 7 positioned 39 202 -7 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 7 positioned 17 201 -25 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 7 positioned 49 201 -9 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 7 positioned 34 202 -19 run function rlk:room/prop/sf_bush
execute if score #zs room matches 7 positioned 36 202 -5 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 7 positioned 29 201 -4 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 7 positioned 19 201 -24 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 35 202 -4 run function rlk:room/prop/sf_moss
execute if score #zs room matches 7 positioned 23 201 -31 run function rlk:room/prop/sf_flower
execute if score #zs room matches 7 positioned 37 201 -32 run function rlk:room/prop/sf_moss
execute if score #zs room matches 7 positioned 49 201 -14 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 positioned 28 201 -35 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 8 201 -27 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 56 201 -6 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 positioned 37 202 -20 run function rlk:room/prop/sf_flower
execute if score #zs room matches 7 positioned 24 201 -34 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 31 202 -23 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 54 203 -16 run function rlk:room/prop/sf_flower
execute if score #zs room matches 7 positioned 29 202 -17 run function rlk:room/prop/sf_moss
execute if score #zs room matches 7 positioned 43 201 -16 run function rlk:room/prop/sf_moss
execute if score #zs room matches 7 positioned 12 201 -30 run function rlk:room/prop/sf_flower
execute if score #zs room matches 7 positioned 30 201 -33 run function rlk:room/prop/sf_flower
execute if score #zs room matches 7 positioned 43 202 -7 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 positioned 3 201 -28 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 29 201 -3 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 58 203 -12 run function rlk:room/prop/sf_flower
execute if score #zs room matches 7 positioned 50 201 -17 run function rlk:room/prop/sf_moss
execute if score #zs room matches 7 positioned 7 201 -39 run function rlk:room/prop/sf_moss
execute if score #zs room matches 7 positioned 14 201 -26 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 28 201 -31 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 22 202 -20 run function rlk:room/prop/sf_flower
execute if score #zs room matches 7 positioned 39 202 -2 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 52 201 -10 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 22 202 -14 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 positioned 25 201 -8 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 30 201 -5 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 23 202 -21 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 38 201 -20 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 positioned 18 201 -24 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 35 202 -23 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 54 202 -17 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 positioned 27 201 -7 run function rlk:room/prop/sf_moss
execute if score #zs room matches 7 positioned 10 201 -29 run function rlk:room/prop/sf_moss
execute if score #zs room matches 7 positioned 6 201 -26 run function rlk:room/prop/sf_flower
execute if score #zs room matches 7 positioned 8 201 -31 run function rlk:room/prop/sf_moss
execute if score #zs room matches 7 positioned 27 202 -23 run function rlk:room/prop/sf_flower
execute if score #zs room matches 7 positioned 43 201 -17 run function rlk:room/prop/sf_flower
execute if score #zs room matches 7 positioned 39 201 -10 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 3 201 -33 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 22 201 -39 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 34 202 -17 run function rlk:room/prop/sf_flower
execute if score #zs room matches 7 run setblock 15 208 -28 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 16 208 -29 minecraft:fern keep
execute if score #zs room matches 7 run setblock 23 209 -11 minecraft:fern keep
execute if score #zs room matches 7 run setblock 44 209 -5 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 44 209 -4 minecraft:fern keep
execute if score #zs room matches 7 run setblock 45 209 -5 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 51 208 -5 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 52 209 -18 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 52 208 -5 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 52 208 -4 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 53 209 -19 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 54 209 -19 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 55 209 -19 minecraft:fern keep
execute if score #zs room matches 8 positioned 23 201 -36 run function rlk:room/prop/sf_tree
execute if score #zs room matches 8 positioned 24 201 -33 run function rlk:room/prop/sf_tree_b
execute if score #zs room matches 8 positioned 24 201 -6 run function rlk:room/prop/sf_tree
execute if score #zs room matches 8 positioned 25 201 -31 run function rlk:room/prop/sf_tree_b
execute if score #zs room matches 8 positioned 22 201 -32 run function rlk:room/prop/sf_tree
return 8
