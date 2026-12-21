# 구역 건설 (normal18_4, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -40 20 209 -21 minecraft:moss_block
execute if score #zs room matches 1 run fill 21 201 -40 39 209 -40 minecraft:moss_block
execute if score #zs room matches 1 run fill 21 201 -39 39 208 -21 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -39 39 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 -20 20 209 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 21 201 -1 39 209 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 21 201 -20 39 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -20 39 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -40 59 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 -40 59 209 -21 minecraft:moss_block
execute if score #zs room matches 3 run fill 40 201 -40 58 209 -40 minecraft:moss_block
execute if score #zs room matches 3 run fill 40 201 -39 58 208 -21 minecraft:air
execute if score #zs room matches 3 run fill 40 209 -39 58 209 -21 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 -20 59 200 -1 minecraft:podzol
execute if score #zs room matches 4 run fill 59 201 -20 59 209 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill 40 201 -1 58 209 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill 40 201 -20 58 208 -2 minecraft:air
execute if score #zs room matches 4 run fill 40 209 -20 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 32 200 -5 36 200 -4 minecraft:packed_mud
execute if score #zs room matches 5 run fill 51 200 -14 54 200 -13 minecraft:moss_block
execute if score #zs room matches 5 run fill 38 200 -22 39 200 -21 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 50 200 -27 51 200 -26 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 23 200 -11 24 200 -10 minecraft:moss_block
execute if score #zs room matches 5 run fill 26 200 -27 29 200 -26 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 22 200 -7 24 200 -5 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 25 200 -16 27 200 -15 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 54 200 -30 58 200 -29 minecraft:packed_mud
execute if score #zs room matches 5 run fill 20 206 -27 20 209 -27 minecraft:stone
execute if score #zs room matches 5 run fill 20 210 -32 20 210 -28 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 205 -39 20 207 -36 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 20 210 -29 20 210 -25 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 201 -35 20 202 -30 minecraft:stone
execute if score #zs room matches 5 run fill 32 209 -40 35 210 -40 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 24 205 -40 25 208 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 20 205 -40 25 207 -40 minecraft:mud_bricks
execute if score #zs room matches 5 run fill 22 201 -40 22 210 -40 minecraft:jungle_log
execute if score #zs room matches 5 run fill 31 201 -40 31 210 -40 minecraft:jungle_log
execute if score #zs room matches 5 run fill 20 204 -17 20 206 -13 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 20 202 -17 20 205 -14 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 20 209 -10 20 210 -6 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 210 -15 20 210 -12 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 210 -3 20 210 -2 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 202 -4 20 205 -1 minecraft:mud_bricks
execute if score #zs room matches 5 run fill 20 207 -1 22 210 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 36 201 -1 36 210 -1 minecraft:jungle_log
execute if score #zs room matches 5 run fill 27 209 -1 29 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 209 -27 59 210 -23 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 202 -37 59 202 -34 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 59 204 -24 59 206 -24 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 45 201 -40 45 210 -40 minecraft:jungle_log
execute if score #zs room matches 5 run fill 48 201 -40 48 210 -40 minecraft:jungle_log
execute if score #zs room matches 5 run fill 42 201 -40 44 203 -40 minecraft:stone
execute if score #zs room matches 5 run fill 53 209 -40 54 210 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 53 205 -40 54 208 -40 minecraft:mud_bricks
execute if score #zs room matches 5 run fill 59 206 -7 59 207 -4 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 59 201 -12 59 210 -12 minecraft:jungle_log
execute if score #zs room matches 5 run fill 59 210 -7 59 210 -5 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 209 -20 59 210 -18 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 209 -19 59 210 -15 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 209 -13 59 210 -8 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 49 201 -1 49 210 -1 minecraft:jungle_log
execute if score #zs room matches 5 run fill 51 209 -1 55 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 53 207 -1 58 209 -1 minecraft:stone
execute if score #zs room matches 5 run fill 51 210 -1 54 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -40 39 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -39 39 210 -21 minecraft:air
execute if score #zs room matches 5 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -1 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -20 39 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 59 210 -40 59 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -40 58 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -39 58 210 -21 minecraft:air
execute if score #zs room matches 5 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -20 58 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 21 201 -39 27 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -39 29 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 -39 37 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -37 30 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -37 36 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -36 31 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -36 35 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -32 30 201 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 -31 48 201 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 49 201 -30 49 201 -19 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 -29 42 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 -29 48 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 -28 41 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 -25 44 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 -25 48 201 -19 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 -24 45 201 -19 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 -24 47 201 -19 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -23 46 201 -19 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 -21 35 201 -21 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -20 35 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -15 43 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 -14 43 201 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -13 34 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -12 33 201 -12 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 -12 41 201 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 44 201 -12 46 201 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -11 32 201 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 -11 40 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 -11 48 201 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -10 31 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 -10 39 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 -10 42 201 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 -10 48 201 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -9 30 201 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -9 39 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill 49 201 -9 49 201 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -8 38 201 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -6 37 201 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 43 201 -6 47 201 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -39 30 201 -38 minecraft:dirt
execute if score #zs room matches 5 run fill 30 202 -39 30 202 -38 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -39 36 201 -38 minecraft:dirt
execute if score #zs room matches 5 run fill 36 202 -39 36 202 -38 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -37 31 201 -37 minecraft:dirt
execute if score #zs room matches 5 run fill 31 202 -37 31 202 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -37 35 201 -37 minecraft:dirt
execute if score #zs room matches 5 run fill 35 202 -37 35 202 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -36 34 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill 32 202 -36 34 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -31 31 201 -31 minecraft:dirt
execute if score #zs room matches 5 run fill 31 202 -31 31 202 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 43 201 -29 47 201 -26 minecraft:dirt
execute if score #zs room matches 5 run fill 43 202 -29 47 202 -26 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 -28 42 201 -26 minecraft:dirt
execute if score #zs room matches 5 run fill 42 202 -28 42 202 -26 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 -28 48 201 -26 minecraft:dirt
execute if score #zs room matches 5 run fill 48 202 -28 48 202 -26 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 -25 47 201 -25 minecraft:dirt
execute if score #zs room matches 5 run fill 45 202 -25 47 202 -25 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -24 46 201 -24 minecraft:dirt
execute if score #zs room matches 5 run fill 46 202 -24 46 202 -24 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -14 41 201 -13 minecraft:dirt
execute if score #zs room matches 5 run fill 36 202 -14 41 202 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -13 35 201 -7 minecraft:dirt
execute if score #zs room matches 5 run fill 35 202 -13 35 202 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 -12 34 201 -7 minecraft:dirt
execute if score #zs room matches 5 run fill 34 202 -12 34 202 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -12 40 201 -12 minecraft:dirt
execute if score #zs room matches 5 run fill 36 202 -12 40 202 -12 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -11 33 201 -7 minecraft:dirt
execute if score #zs room matches 5 run fill 33 202 -11 33 202 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -11 39 201 -11 minecraft:dirt
execute if score #zs room matches 5 run fill 36 202 -11 39 202 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -10 32 201 -7 minecraft:dirt
execute if score #zs room matches 6 run fill 32 202 -10 32 202 -7 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 -10 36 201 -7 minecraft:dirt
execute if score #zs room matches 6 run fill 36 202 -10 36 202 -7 minecraft:podzol
execute if score #zs room matches 6 run fill 43 201 -10 47 201 -9 minecraft:dirt
execute if score #zs room matches 6 run fill 43 202 -10 47 202 -9 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 -9 31 201 -7 minecraft:dirt
execute if score #zs room matches 6 run fill 31 202 -9 31 202 -7 minecraft:podzol
execute if score #zs room matches 6 run fill 37 201 -9 37 201 -7 minecraft:dirt
execute if score #zs room matches 6 run fill 37 202 -9 37 202 -7 minecraft:podzol
execute if score #zs room matches 6 run fill 43 201 -8 45 201 -7 minecraft:dirt
execute if score #zs room matches 6 run fill 43 202 -8 45 202 -7 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 -32 31 201 -32 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 31 202 -32 31 202 -32 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 -30 31 201 -30 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 31 202 -30 31 202 -30 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 -39 35 202 -38 minecraft:dirt
execute if score #zs room matches 6 run fill 31 203 -39 35 203 -38 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -37 34 202 -37 minecraft:dirt
execute if score #zs room matches 6 run fill 32 203 -37 34 203 -37 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -35 38 202 -35 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 32 203 -35 38 203 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -34 35 202 -33 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 32 203 -34 35 203 -33 minecraft:podzol
execute if score #zs room matches 6 run fill 42 201 -34 46 202 -33 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 42 203 -34 46 203 -33 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -32 32 202 -30 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 32 203 -32 32 203 -30 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 -32 44 202 -31 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 36 203 -32 44 203 -31 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 -30 38 202 -30 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 36 203 -30 38 203 -30 minecraft:podzol
execute if score #zs room matches 6 run fill 42 201 -30 44 202 -30 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 42 203 -30 44 203 -30 minecraft:podzol
execute if score #zs room matches 6 run fill 39 201 -35 39 202 -33 minecraft:stone
execute if score #zs room matches 6 run fill 39 203 -35 39 203 -33 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 -34 38 202 -33 minecraft:stone
execute if score #zs room matches 6 run fill 36 203 -34 38 203 -33 minecraft:podzol
execute if score #zs room matches 6 run fill 40 201 -34 41 202 -33 minecraft:stone
execute if score #zs room matches 6 run fill 40 203 -34 41 203 -33 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -32 35 202 -30 minecraft:stone
execute if score #zs room matches 6 run fill 33 203 -32 35 203 -30 minecraft:podzol
execute if score #zs room matches 6 run fill 45 201 -32 46 202 -30 minecraft:stone
execute if score #zs room matches 6 run fill 45 203 -32 46 203 -30 minecraft:podzol
execute if score #zs room matches 6 run fill 39 201 -30 41 202 -30 minecraft:stone
execute if score #zs room matches 6 run fill 39 203 -30 41 203 -30 minecraft:podzol
execute if score #zs room matches 6 run fill 49 201 -16 50 206 -15 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 49 207 -16 50 207 -15 minecraft:podzol
execute if score #zs room matches 6 run fill 48 201 -15 48 206 -14 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 48 207 -15 48 207 -14 minecraft:podzol
execute if score #zs room matches 6 run fill 49 201 -14 49 206 -14 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 49 207 -14 49 207 -14 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 -25 29 207 -24 minecraft:stone
execute if score #zs room matches 6 run fill 28 208 -25 29 208 -24 minecraft:podzol
execute if score #zs room matches 6 run fill 46 201 -8 47 207 -7 minecraft:stone
execute if score #zs room matches 6 run fill 46 208 -8 47 208 -7 minecraft:podzol
execute if score #zs room matches 6 run fill 51 186 -40 59 199 -36 minecraft:stone
execute if score #zs room matches 7 run fill 52 186 -37 59 199 -31 minecraft:stone
execute if score #zs room matches 7 run fill 51 186 -34 53 199 -27 minecraft:stone
execute if score #zs room matches 7 run fill 52 186 -32 56 199 -27 minecraft:stone
execute if score #zs room matches 7 run fill 51 186 -25 56 199 -20 minecraft:stone
execute if score #zs room matches 8 run fill 52 186 -39 58 186 -37 minecraft:dirt
execute if score #zs room matches 8 run fill 52 187 -39 58 188 -37 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 8 run fill 52 189 -39 58 201 -37 minecraft:air
execute if score #zs room matches 8 run fill 53 186 -36 58 186 -32 minecraft:dirt
execute if score #zs room matches 8 run fill 53 187 -36 58 188 -32 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 8 run fill 53 189 -36 58 201 -32 minecraft:air
execute if score #zs room matches 8 run fill 52 186 -33 52 186 -28 minecraft:dirt
execute if score #zs room matches 8 run fill 52 187 -33 52 188 -28 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 8 run fill 52 189 -33 52 201 -28 minecraft:air
execute if score #zs room matches 9 run fill 53 186 -31 55 186 -28 minecraft:dirt
execute if score #zs room matches 9 run fill 53 187 -31 55 188 -28 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 9 run fill 53 189 -31 55 201 -28 minecraft:air
execute if score #zs room matches 9 run fill 52 186 -24 55 186 -21 minecraft:dirt
execute if score #zs room matches 9 run fill 52 187 -24 55 188 -21 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 9 run fill 52 189 -24 55 201 -21 minecraft:air
execute if score #zs room matches 9 positioned 39 201 -29 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 9 positioned 27 201 -12 run function rlk:room/prop/sf_rock
execute if score #zs room matches 9 positioned 38 201 -25 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 9 positioned 24 201 -28 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 9 positioned 27 201 -36 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 9 positioned 36 203 -13 run function rlk:room/prop/sf_log_x
execute if score #zs room matches 9 positioned 32 201 -23 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 9 positioned 50 201 -4 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 9 positioned 31 201 -26 run function rlk:room/prop/sf_log_x
execute if score #zs room matches 9 positioned 41 202 -15 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 9 positioned 27 201 -15 run function rlk:room/prop/sf_mush_brown
execute if score #zs room matches 9 positioned 25 201 -35 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 9 positioned 50 201 -12 run function rlk:room/prop/sf_bush
execute if score #zs room matches 9 positioned 27 201 -28 run function rlk:room/prop/sf_bush
execute if score #zs room matches 9 positioned 31 203 -9 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 9 positioned 23 201 -33 run function rlk:room/prop/sf_rock
execute if score #zs room matches 9 positioned 45 201 -37 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 9 positioned 56 201 -11 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 9 positioned 41 201 -37 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 9 positioned 48 202 -25 run function rlk:room/prop/sf_log_z
execute if score #zs room matches 9 positioned 53 201 -17 run function rlk:room/prop/sf_rock
execute if score #zs room matches 9 positioned 30 201 -22 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 9 positioned 24 201 -19 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 9 positioned 56 201 -15 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 9 positioned 36 201 -2 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 26 201 -35 run function rlk:room/prop/p_litter
execute if score #zs room matches 9 positioned 44 201 -35 run function rlk:room/prop/sf_flower
execute if score #zs room matches 9 positioned 37 203 -8 run function rlk:room/prop/sf_flower
execute if score #zs room matches 9 positioned 28 201 -23 run function rlk:room/prop/sf_flower
execute if score #zs room matches 9 positioned 36 201 -20 run function rlk:room/prop/sf_flower
execute if score #zs room matches 9 positioned 36 201 -16 run function rlk:room/prop/sf_flower
execute if score #zs room matches 9 positioned 39 201 -28 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 21 201 -31 run function rlk:room/prop/sf_flower
execute if score #zs room matches 9 positioned 44 203 -9 run function rlk:room/prop/sf_moss
execute if score #zs room matches 9 positioned 26 201 -27 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 46 203 -29 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 38 202 -15 run function rlk:room/prop/sf_moss
execute if score #zs room matches 9 positioned 23 201 -4 run function rlk:room/prop/sf_moss
execute if score #zs room matches 9 positioned 25 201 -35 run function rlk:room/prop/sf_moss
execute if score #zs room matches 9 positioned 44 204 -31 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 37 202 -38 run function rlk:room/prop/p_litter
execute if score #zs room matches 9 positioned 57 201 -33 run function rlk:room/prop/p_litter
execute if score #zs room matches 9 positioned 26 201 -2 run function rlk:room/prop/sf_moss
execute if score #zs room matches 9 positioned 35 201 -29 run function rlk:room/prop/sf_flower
execute if score #zs room matches 9 positioned 32 202 -11 run function rlk:room/prop/p_litter
execute if score #zs room matches 9 positioned 35 202 -14 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 34 203 -8 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 30 201 -15 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 23 201 -27 run function rlk:room/prop/sf_flower
execute if score #zs room matches 9 positioned 23 201 -27 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 58 201 -28 run function rlk:room/prop/p_litter
execute if score #zs room matches 9 positioned 50 201 -32 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 45 204 -30 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 21 201 -36 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 33 201 -23 run function rlk:room/prop/sf_flower
execute if score #zs room matches 9 positioned 29 201 -20 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 32 201 -5 run function rlk:room/prop/sf_moss
execute if score #zs room matches 9 positioned 28 201 -6 run function rlk:room/prop/sf_moss
execute if score #zs room matches 9 positioned 50 201 -2 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 26 201 -25 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 49 202 -7 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 38 203 -14 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 51 201 -18 run function rlk:room/prop/sf_flower
execute if score #zs room matches 9 positioned 55 201 -8 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 58 201 -37 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 51 201 -19 run function rlk:room/prop/sf_flower
execute if score #zs room matches 9 positioned 53 201 -37 run function rlk:room/prop/sf_moss
execute if score #zs room matches 9 run setblock 29 209 -25 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 29 209 -24 minecraft:fern keep
execute if score #zs room matches 9 run setblock 46 209 -8 minecraft:fern keep
execute if score #zs room matches 9 run setblock 46 209 -7 minecraft:fern keep
execute if score #zs room matches 9 run setblock 47 209 -8 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 47 209 -7 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 48 208 -15 minecraft:fern keep
execute if score #zs room matches 9 run setblock 48 208 -14 minecraft:fern keep
execute if score #zs room matches 9 run setblock 49 208 -16 minecraft:fern keep
execute if score #zs room matches 9 run setblock 49 208 -15 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 49 208 -14 minecraft:fern keep
execute if score #zs room matches 10 positioned 24 201 -23 run function rlk:room/prop/sf_tree_b
execute if score #zs room matches 10 positioned 26 201 -31 run function rlk:room/prop/sf_tree
execute if score #zs room matches 10 positioned 24 201 -23 run function rlk:room/prop/sf_moss
return 10
