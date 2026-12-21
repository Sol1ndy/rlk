# 구역 건설 (normal10_3, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:moss_block
execute if score #zs room matches 1 run fill 1 201 0 19 209 0 minecraft:moss_block
execute if score #zs room matches 1 run fill 1 201 19 19 209 19 minecraft:moss_block
execute if score #zs room matches 1 run fill 1 201 1 19 208 18 minecraft:air
execute if score #zs room matches 1 run fill 1 209 1 19 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 -20 20 209 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 39 201 -20 39 209 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 21 201 -20 38 209 -20 minecraft:moss_block
execute if score #zs room matches 3 run fill 21 201 -19 38 208 -1 minecraft:air
execute if score #zs room matches 3 run fill 21 209 -19 38 209 -1 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill 39 201 0 39 209 19 minecraft:moss_block
execute if score #zs room matches 3 run fill 20 201 0 38 208 19 minecraft:air
execute if score #zs room matches 3 run fill 20 209 0 38 209 19 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 4 run fill 20 201 20 20 209 39 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 201 20 39 209 39 minecraft:moss_block
execute if score #zs room matches 4 run fill 21 201 39 38 209 39 minecraft:moss_block
execute if score #zs room matches 5 run fill 21 201 20 38 208 38 minecraft:air
execute if score #zs room matches 5 run fill 21 209 20 38 209 38 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 23 200 20 27 200 22 minecraft:moss_block
execute if score #zs room matches 5 run fill 34 200 1 37 200 4 minecraft:packed_mud
execute if score #zs room matches 5 run fill 26 200 30 28 200 31 minecraft:moss_block
execute if score #zs room matches 5 run fill 24 200 36 28 200 37 minecraft:moss_block
execute if score #zs room matches 5 run fill 33 200 -5 36 200 -2 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 0 201 16 0 210 16 minecraft:jungle_log
execute if score #zs room matches 5 run fill 0 210 14 0 210 17 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 210 12 0 210 15 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 12 207 0 12 207 0 minecraft:stone
execute if score #zs room matches 5 run fill 0 209 0 3 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 9 210 0 9 210 0 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 13 210 19 13 210 19 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 6 204 19 6 205 19 minecraft:stone
execute if score #zs room matches 5 run fill 10 201 19 10 210 19 minecraft:jungle_log
execute if score #zs room matches 5 run fill 20 205 -15 20 208 -13 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 20 203 -17 20 205 -16 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 20 201 -6 20 210 -6 minecraft:jungle_log
execute if score #zs room matches 5 run fill 39 209 -12 39 210 -7 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 210 -14 39 210 -10 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 203 -11 39 206 -9 minecraft:stone
execute if score #zs room matches 5 run fill 39 201 -9 39 201 -6 minecraft:stone
execute if score #zs room matches 5 run fill 33 201 -20 33 210 -20 minecraft:jungle_log
execute if score #zs room matches 5 run fill 26 209 -20 30 210 -20 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill 23 210 -20 25 210 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 36 210 -20 39 210 -20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 208 13 39 210 13 minecraft:stone
execute if score #zs room matches 5 run fill 39 210 4 39 210 5 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 210 7 39 210 10 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 202 22 20 202 22 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 20 206 28 20 206 30 minecraft:stone
execute if score #zs room matches 5 run fill 20 209 28 20 210 29 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 205 33 20 207 34 minecraft:stone
execute if score #zs room matches 5 run fill 39 209 22 39 209 25 minecraft:mud_bricks
execute if score #zs room matches 5 run fill 39 210 34 39 210 39 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 210 24 39 210 29 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 210 23 39 210 28 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 201 26 39 210 26 minecraft:jungle_log
execute if score #zs room matches 5 run fill 35 202 39 39 205 39 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 22 201 39 24 203 39 minecraft:stone
execute if score #zs room matches 5 run fill 22 208 39 22 210 39 minecraft:mud_bricks
execute if score #zs room matches 5 run fill 28 204 39 30 207 39 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 0 19 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 19 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 1 19 210 18 minecraft:air
execute if score #zs room matches 5 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -20 38 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -19 38 210 -1 minecraft:air
execute if score #zs room matches 5 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 0 38 210 19 minecraft:air
execute if score #zs room matches 5 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 39 38 210 39 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 21 210 20 38 210 38 minecraft:air
execute if score #zs room matches 6 run fill 22 201 -9 23 201 -9 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 -8 21 201 -8 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 -8 31 201 -8 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 -7 31 201 -7 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 -6 31 201 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 -4 28 201 0 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -2 27 201 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 -1 30 201 -1 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 0 29 201 4 minecraft:podzol
execute if score #zs room matches 6 run fill 13 201 4 14 201 5 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 4 28 201 5 minecraft:podzol
execute if score #zs room matches 6 run fill 15 201 5 17 201 5 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 5 27 201 5 minecraft:podzol
execute if score #zs room matches 6 run fill 18 201 6 18 201 14 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 6 25 201 10 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 10 24 201 12 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 12 23 201 13 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 13 22 201 13 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 13 35 201 15 minecraft:podzol
execute if score #zs room matches 6 run fill 19 201 14 21 201 14 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 14 37 201 15 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 15 34 201 15 minecraft:podzol
execute if score #zs room matches 6 run fill 38 201 15 38 201 19 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 16 29 201 17 minecraft:podzol
execute if score #zs room matches 6 run fill 37 201 16 37 201 17 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 17 27 201 17 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 18 29 201 24 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 19 37 201 19 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 20 30 201 24 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 26 30 201 28 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 27 38 201 27 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 28 35 201 28 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 29 34 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 30 35 201 30 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 31 35 201 31 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 32 37 201 32 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 33 38 201 33 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 -8 23 201 -7 minecraft:dirt
execute if score #zs room matches 6 run fill 22 202 -8 23 202 -7 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 -7 21 201 -6 minecraft:dirt
execute if score #zs room matches 6 run fill 21 202 -7 21 202 -6 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 -7 25 201 -7 minecraft:dirt
execute if score #zs room matches 6 run fill 24 202 -7 25 202 -7 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 -6 26 201 -6 minecraft:dirt
execute if score #zs room matches 6 run fill 25 202 -6 26 202 -6 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 -5 26 201 0 minecraft:dirt
execute if score #zs room matches 6 run fill 26 202 -5 26 202 0 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -4 27 201 -3 minecraft:dirt
execute if score #zs room matches 6 run fill 27 202 -4 27 202 -3 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 -2 21 201 -1 minecraft:dirt
execute if score #zs room matches 6 run fill 21 202 -2 21 202 -1 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 -2 25 201 -1 minecraft:dirt
execute if score #zs room matches 6 run fill 25 202 -2 25 202 -1 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -1 27 201 4 minecraft:dirt
execute if score #zs room matches 6 run fill 27 202 -1 27 202 4 minecraft:podzol
execute if score #zs room matches 6 run fill 20 201 0 20 201 0 minecraft:dirt
execute if score #zs room matches 6 run fill 20 202 0 20 202 0 minecraft:podzol
execute if score #zs room matches 6 run fill 18 201 1 19 201 4 minecraft:dirt
execute if score #zs room matches 6 run fill 18 202 1 19 202 4 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 1 28 201 3 minecraft:dirt
execute if score #zs room matches 6 run fill 28 202 1 28 202 3 minecraft:podzol
execute if score #zs room matches 6 run fill 15 201 4 17 201 4 minecraft:dirt
execute if score #zs room matches 6 run fill 15 202 4 17 202 4 minecraft:podzol
execute if score #zs room matches 6 run fill 20 201 4 20 201 4 minecraft:dirt
execute if score #zs room matches 6 run fill 20 202 4 20 202 4 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 4 26 201 4 minecraft:dirt
execute if score #zs room matches 6 run fill 26 202 4 26 202 4 minecraft:podzol
execute if score #zs room matches 6 run fill 18 201 5 18 201 5 minecraft:dirt
execute if score #zs room matches 6 run fill 18 202 5 18 202 5 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 5 21 201 5 minecraft:dirt
execute if score #zs room matches 6 run fill 21 202 5 21 202 5 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 5 25 201 5 minecraft:dirt
execute if score #zs room matches 6 run fill 25 202 5 25 202 5 minecraft:podzol
execute if score #zs room matches 6 run fill 19 201 6 19 201 13 minecraft:dirt
execute if score #zs room matches 6 run fill 19 202 6 19 202 13 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 6 24 201 6 minecraft:dirt
execute if score #zs room matches 6 run fill 22 202 6 24 202 6 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 7 24 201 9 minecraft:dirt
execute if score #zs room matches 6 run fill 23 202 7 24 202 9 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 10 23 201 11 minecraft:dirt
execute if score #zs room matches 6 run fill 22 202 10 23 202 11 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 11 21 201 12 minecraft:dirt
execute if score #zs room matches 6 run fill 21 202 11 21 202 12 minecraft:podzol
execute if score #zs room matches 6 run fill 20 201 12 20 201 13 minecraft:dirt
execute if score #zs room matches 6 run fill 20 202 12 20 202 13 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 12 22 201 12 minecraft:dirt
execute if score #zs room matches 6 run fill 22 202 12 22 202 12 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 16 36 201 18 minecraft:dirt
execute if score #zs room matches 6 run fill 30 202 16 36 202 18 minecraft:podzol
execute if score #zs room matches 6 run fill 37 201 18 37 201 18 minecraft:dirt
execute if score #zs room matches 6 run fill 37 202 18 37 202 18 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 19 30 201 19 minecraft:dirt
execute if score #zs room matches 6 run fill 30 202 19 30 202 19 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 28 38 201 31 minecraft:dirt
execute if score #zs room matches 6 run fill 36 202 28 38 202 31 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 29 35 201 29 minecraft:dirt
execute if score #zs room matches 6 run fill 35 202 29 35 202 29 minecraft:podzol
execute if score #zs room matches 6 run fill 38 201 32 38 201 32 minecraft:dirt
execute if score #zs room matches 6 run fill 38 202 32 38 202 32 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 -6 24 202 5 minecraft:dirt
execute if score #zs room matches 6 run fill 22 203 -6 24 203 5 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 -5 21 202 -3 minecraft:dirt
execute if score #zs room matches 6 run fill 21 203 -5 21 203 -3 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 -5 25 202 -3 minecraft:dirt
execute if score #zs room matches 6 run fill 25 203 -5 25 203 -3 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 0 21 202 4 minecraft:dirt
execute if score #zs room matches 6 run fill 21 203 0 21 203 4 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 0 25 202 4 minecraft:dirt
execute if score #zs room matches 6 run fill 25 203 0 25 203 4 minecraft:podzol
execute if score #zs room matches 6 run fill 20 201 1 20 202 3 minecraft:dirt
execute if score #zs room matches 6 run fill 20 203 1 20 203 3 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 1 26 202 3 minecraft:dirt
execute if score #zs room matches 6 run fill 26 203 1 26 203 3 minecraft:podzol
execute if score #zs room matches 6 run fill 19 201 5 20 202 5 minecraft:dirt
execute if score #zs room matches 6 run fill 19 203 5 20 203 5 minecraft:podzol
execute if score #zs room matches 6 run fill 20 201 6 21 202 10 minecraft:dirt
execute if score #zs room matches 6 run fill 20 203 6 21 203 10 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 7 22 202 9 minecraft:dirt
execute if score #zs room matches 6 run fill 22 203 7 22 203 9 minecraft:podzol
execute if score #zs room matches 6 run fill 20 201 11 20 202 11 minecraft:dirt
execute if score #zs room matches 6 run fill 20 203 11 20 203 11 minecraft:podzol
execute if score #zs room matches 6 run fill 7 201 10 8 205 11 minecraft:stone
execute if score #zs room matches 6 run fill 7 206 10 8 206 11 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 2 33 206 3 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 33 207 2 33 207 3 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 2 32 206 4 minecraft:stone
execute if score #zs room matches 6 run fill 32 207 2 32 207 4 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 3 31 206 4 minecraft:stone
execute if score #zs room matches 6 run fill 31 207 3 31 207 4 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -6 28 207 -5 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 27 208 -6 28 208 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 13 201 1 17 207 1 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 13 208 1 17 208 1 minecraft:podzol
execute if score #zs room matches 6 run fill 15 201 2 17 207 3 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 15 208 2 17 208 3 minecraft:podzol
execute if score #zs room matches 6 run fill 13 201 2 14 207 3 minecraft:stone
execute if score #zs room matches 6 run fill 13 208 2 14 208 3 minecraft:podzol
execute if score #zs room matches 6 run fill 11 186 7 16 199 19 minecraft:stone
execute if score #zs room matches 7 run fill 23 186 19 27 199 23 minecraft:stone
execute if score #zs room matches 8 run fill 23 186 25 27 199 31 minecraft:stone
execute if score #zs room matches 8 run fill 23 186 33 27 199 39 minecraft:stone
execute if score #zs room matches 9 run fill 12 186 8 15 186 18 minecraft:dirt
execute if score #zs room matches 9 run fill 12 187 8 15 188 18 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 9 run fill 12 189 8 15 201 18 minecraft:air
execute if score #zs room matches 9 run fill 24 186 20 26 186 22 minecraft:dirt
execute if score #zs room matches 9 run fill 24 187 20 26 188 22 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 9 run fill 24 189 20 26 201 22 minecraft:air
execute if score #zs room matches 9 run fill 24 186 26 26 186 30 minecraft:dirt
execute if score #zs room matches 9 run fill 24 187 26 26 188 30 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 9 run fill 24 189 26 26 201 30 minecraft:air
execute if score #zs room matches 10 run fill 24 186 34 26 186 38 minecraft:dirt
execute if score #zs room matches 10 run fill 24 187 34 26 188 38 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 10 run fill 24 189 34 26 201 38 minecraft:air
execute if score #zs room matches 10 positioned 21 201 16 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 10 positioned 36 201 -4 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 10 positioned 27 203 -1 run function rlk:room/prop/sf_log_z
execute if score #zs room matches 10 positioned 38 201 24 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 10 positioned 36 201 2 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 10 positioned 35 201 -6 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 10 positioned 30 201 -10 run function rlk:room/prop/sf_bush
execute if score #zs room matches 10 positioned 21 201 25 run function rlk:room/prop/sf_log_z
execute if score #zs room matches 10 positioned 31 201 34 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 10 positioned 33 201 23 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 10 positioned 7 201 7 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 10 positioned 16 201 8 run function rlk:room/prop/sf_rock
execute if score #zs room matches 10 positioned 29 201 37 run function rlk:room/prop/sf_rock
execute if score #zs room matches 10 positioned 24 204 -5 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 10 positioned 29 201 32 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 10 positioned 21 204 9 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 10 positioned 29 202 20 run function rlk:room/prop/sf_rock
execute if score #zs room matches 10 positioned 31 203 17 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 10 positioned 22 204 0 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 10 positioned 8 201 4 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 10 positioned 28 202 15 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 10 positioned 32 201 -4 run function rlk:room/prop/sf_rock
execute if score #zs room matches 10 positioned 34 201 35 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 10 positioned 23 201 19 run function rlk:room/prop/sf_bush
execute if score #zs room matches 10 positioned 35 201 -1 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 10 positioned 21 201 32 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 10 positioned 25 201 15 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 10 positioned 33 201 -11 run function rlk:room/prop/sf_moss
execute if score #zs room matches 10 positioned 27 201 29 run function rlk:room/prop/sf_moss
execute if score #zs room matches 10 positioned 31 201 32 run function rlk:room/prop/sf_moss
execute if score #zs room matches 10 positioned 18 203 2 run function rlk:room/prop/sf_flower
execute if score #zs room matches 10 positioned 10 201 12 run function rlk:room/prop/p_litter
execute if score #zs room matches 10 positioned 6 201 5 run function rlk:room/prop/p_litter
execute if score #zs room matches 10 positioned 21 204 7 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned 12 201 18 run function rlk:room/prop/sf_flower
execute if score #zs room matches 10 positioned 30 201 0 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned 37 201 34 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned 38 203 32 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned 16 201 13 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned 38 201 6 run function rlk:room/prop/sf_moss
execute if score #zs room matches 10 positioned 34 201 34 run function rlk:room/prop/sf_moss
execute if score #zs room matches 10 positioned 3 201 18 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned 27 203 -3 run function rlk:room/prop/sf_moss
execute if score #zs room matches 10 positioned 23 204 -3 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned 29 201 37 run function rlk:room/prop/sf_flower
execute if score #zs room matches 10 positioned 22 201 15 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned 33 201 1 run function rlk:room/prop/sf_flower
execute if score #zs room matches 10 positioned 6 201 18 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned 29 202 -8 run function rlk:room/prop/sf_flower
execute if score #zs room matches 10 positioned 13 201 10 run function rlk:room/prop/sf_moss
execute if score #zs room matches 10 positioned 24 204 3 run function rlk:room/prop/sf_moss
execute if score #zs room matches 10 positioned 30 201 8 run function rlk:room/prop/sf_moss
execute if score #zs room matches 10 positioned 17 201 15 run function rlk:room/prop/p_litter
execute if score #zs room matches 10 positioned 31 201 5 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned 29 201 33 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned 19 203 4 run function rlk:room/prop/p_litter
execute if score #zs room matches 10 positioned 31 201 30 run function rlk:room/prop/sf_moss
execute if score #zs room matches 10 positioned 4 201 13 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned 26 201 15 run function rlk:room/prop/sf_moss
execute if score #zs room matches 10 positioned 7 201 6 run function rlk:room/prop/p_litter
execute if score #zs room matches 10 positioned 32 201 -1 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned 19 203 6 run function rlk:room/prop/sf_moss
execute if score #zs room matches 10 positioned 26 201 27 run function rlk:room/prop/sf_flower
execute if score #zs room matches 10 positioned 17 201 15 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned 31 202 -5 run function rlk:room/prop/sf_moss
execute if score #zs room matches 10 positioned 37 201 -3 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned 29 201 -19 run function rlk:room/prop/sf_flower
execute if score #zs room matches 10 positioned 36 201 -5 run function rlk:room/prop/sf_moss
execute if score #zs room matches 10 positioned 25 201 24 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned 34 202 29 run function rlk:room/prop/sf_moss
execute if score #zs room matches 10 positioned 29 202 16 run function rlk:room/prop/sf_moss
execute if score #zs room matches 10 run setblock 7 207 11 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 8 207 11 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 13 209 2 minecraft:fern keep
execute if score #zs room matches 10 run setblock 13 209 3 minecraft:fern keep
execute if score #zs room matches 10 run setblock 14 209 1 minecraft:fern keep
execute if score #zs room matches 10 run setblock 14 209 2 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 15 209 1 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 15 209 2 minecraft:fern keep
execute if score #zs room matches 10 run setblock 15 209 3 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 16 209 1 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 16 209 3 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 17 209 2 minecraft:fern keep
execute if score #zs room matches 10 run setblock 17 209 3 minecraft:fern keep
execute if score #zs room matches 10 run setblock 27 209 -6 minecraft:fern keep
execute if score #zs room matches 10 run setblock 28 209 -5 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 31 208 3 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 31 208 4 minecraft:fern keep
execute if score #zs room matches 10 run setblock 32 208 3 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 33 208 2 minecraft:fern keep
execute if score #zs room matches 10 run setblock 33 208 3 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 11 positioned 9 201 16 run function rlk:room/prop/sf_tree
execute if score #zs room matches 11 positioned 5 201 3 run function rlk:room/prop/sf_tree
execute if score #zs room matches 11 positioned 7 201 14 run function rlk:room/prop/sf_tree
execute if score #zs room matches 11 positioned 6 201 14 run function rlk:room/prop/sf_fern
return 11
