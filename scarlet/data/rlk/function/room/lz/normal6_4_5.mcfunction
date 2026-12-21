# 구역 건설 (normal6_4, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:moss_block
execute if score #zs room matches 1 run fill 1 201 -40 19 209 -40 minecraft:moss_block
execute if score #zs room matches 1 run fill 1 201 -39 19 208 -21 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -39 19 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 -20 0 209 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 1 201 -1 19 209 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 1 201 -20 19 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -20 19 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill 39 201 -40 39 209 -21 minecraft:moss_block
execute if score #zs room matches 3 run fill 20 201 -40 38 209 -40 minecraft:moss_block
execute if score #zs room matches 3 run fill 20 201 -39 38 208 -21 minecraft:air
execute if score #zs room matches 3 run fill 20 209 -39 38 209 -21 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 -20 39 209 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 201 -1 38 209 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 201 -20 38 208 -2 minecraft:air
execute if score #zs room matches 4 run fill 20 209 -20 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 18 200 -33 20 200 -31 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 29 200 -20 32 200 -18 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 1 200 -10 3 200 -9 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 18 200 -18 21 200 -17 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 12 200 -33 14 200 -30 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 0 210 -32 0 210 -29 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 207 -25 0 207 -25 minecraft:stone
execute if score #zs room matches 5 run fill 0 210 -35 0 210 -32 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 210 -28 0 210 -28 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 206 -29 0 207 -25 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 10 201 -40 14 203 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 10 204 -40 11 206 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 15 206 -40 18 207 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 5 205 -40 5 206 -40 minecraft:stone
execute if score #zs room matches 5 run fill 8 210 -40 10 210 -40 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill 13 207 -40 13 210 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 0 210 -12 0 210 -7 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 207 -16 0 210 -15 minecraft:stone
execute if score #zs room matches 5 run fill 0 209 -10 0 210 -9 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 201 -11 0 201 -11 minecraft:stone
execute if score #zs room matches 5 run fill 0 210 -4 0 210 -3 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 209 -7 0 210 -2 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill 8 209 -1 12 210 -1 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill 15 209 -1 17 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 202 -36 39 204 -35 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 39 210 -31 39 210 -28 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 209 -39 39 210 -34 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 208 -30 39 208 -27 minecraft:stone
execute if score #zs room matches 5 run fill 39 202 -27 39 203 -27 minecraft:stone
execute if score #zs room matches 5 run fill 39 209 -29 39 210 -24 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 25 205 -40 25 207 -40 minecraft:stone
execute if score #zs room matches 5 run fill 21 210 -40 22 210 -40 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill 30 209 -40 31 210 -40 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill 35 210 -40 39 210 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 23 209 -40 26 210 -40 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 201 -3 39 210 -3 minecraft:jungle_log
execute if score #zs room matches 5 run fill 39 209 -8 39 210 -6 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 201 -19 39 210 -19 minecraft:jungle_log
execute if score #zs room matches 5 run fill 24 202 -1 27 203 -1 minecraft:stone
execute if score #zs room matches 5 run fill 21 203 -1 22 206 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 27 202 -1 30 205 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 26 205 -1 29 206 -1 minecraft:stone
execute if score #zs room matches 5 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -40 19 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -39 19 210 -21 minecraft:air
execute if score #zs room matches 5 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -1 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -20 19 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -40 38 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -39 38 210 -21 minecraft:air
execute if score #zs room matches 5 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -20 38 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 27 201 -39 29 201 -39 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -39 37 201 -39 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -38 28 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -38 37 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -33 35 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -32 34 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -32 36 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -30 8 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -29 3 201 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 -29 9 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -28 2 201 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -28 10 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -27 7 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -26 29 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -24 1 201 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -21 6 201 -18 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -17 5 201 -17 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -16 4 201 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 -8 24 201 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 -7 26 201 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 -6 20 201 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 -6 23 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 -5 19 201 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 -4 7 201 -4 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 -4 18 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -39 34 201 -37 minecraft:dirt
execute if score #zs room matches 5 run fill 30 202 -39 34 202 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -38 29 201 -34 minecraft:dirt
execute if score #zs room matches 5 run fill 29 202 -38 29 202 -34 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -38 35 201 -34 minecraft:dirt
execute if score #zs room matches 5 run fill 35 202 -38 35 202 -34 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -36 30 201 -34 minecraft:dirt
execute if score #zs room matches 5 run fill 30 202 -36 30 202 -34 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -36 34 201 -33 minecraft:dirt
execute if score #zs room matches 5 run fill 33 202 -36 34 202 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -34 32 201 -34 minecraft:dirt
execute if score #zs room matches 5 run fill 31 202 -34 32 202 -34 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -33 32 201 -33 minecraft:dirt
execute if score #zs room matches 5 run fill 32 202 -33 32 202 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -27 28 201 -27 minecraft:dirt
execute if score #zs room matches 5 run fill 28 202 -27 28 202 -27 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -6 22 201 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 21 202 -6 22 202 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -5 6 201 -5 minecraft:dirt
execute if score #zs room matches 5 run fill 6 202 -5 6 202 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 -5 20 201 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 20 202 -5 20 202 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 -4 19 201 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 19 202 -4 19 202 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -27 27 201 -27 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 27 202 -27 27 202 -27 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -27 29 201 -27 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 29 202 -27 29 202 -27 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 -5 5 201 -5 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 5 202 -5 5 202 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 -5 7 201 -5 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 7 202 -5 7 202 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 -33 31 202 -33 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 25 203 -33 31 203 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 -32 26 202 -28 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 25 203 -32 26 203 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -32 31 202 -28 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 30 203 -32 31 203 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -28 29 202 -28 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 27 203 -28 29 203 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -9 8 202 -9 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 4 203 -9 8 203 -9 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -8 5 202 -6 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 4 203 -8 5 203 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 -8 10 202 -6 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 9 203 -8 10 203 -6 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 -6 8 202 -6 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 6 203 -6 8 203 -6 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -32 29 202 -29 minecraft:stone
execute if score #zs room matches 6 run fill 27 203 -32 29 203 -29 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 -9 10 202 -9 minecraft:stone
execute if score #zs room matches 6 run fill 9 203 -9 10 203 -9 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 -8 8 202 -7 minecraft:stone
execute if score #zs room matches 6 run fill 6 203 -8 8 203 -7 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 -33 6 205 -32 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 6 206 -33 6 206 -32 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 -32 5 205 -32 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 5 206 -32 5 206 -32 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 -33 5 205 -33 minecraft:stone
execute if score #zs room matches 6 run fill 5 206 -33 5 206 -33 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -10 28 205 -9 minecraft:stone
execute if score #zs room matches 6 run fill 27 206 -10 28 206 -9 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 -37 24 206 -36 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 24 207 -37 24 207 -36 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 -36 23 206 -36 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 23 207 -36 23 207 -36 minecraft:podzol
execute if score #zs room matches 6 run fill 16 201 -32 17 206 -31 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 16 207 -32 17 207 -31 minecraft:podzol
execute if score #zs room matches 6 run fill 15 201 -31 15 206 -30 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 15 207 -31 15 207 -30 minecraft:podzol
execute if score #zs room matches 6 run fill 16 201 -30 16 206 -30 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 16 207 -30 16 207 -30 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 -37 23 206 -37 minecraft:stone
execute if score #zs room matches 6 run fill 23 207 -37 23 207 -37 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 -36 32 207 -35 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 31 208 -36 32 208 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 38 201 -32 38 207 -30 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 38 208 -32 38 208 -30 minecraft:podzol
execute if score #zs room matches 6 run fill 38 201 -34 38 207 -33 minecraft:stone
execute if score #zs room matches 6 run fill 38 208 -34 38 208 -33 minecraft:podzol
execute if score #zs room matches 6 run fill 10 201 -17 11 207 -16 minecraft:stone
execute if score #zs room matches 6 run fill 10 208 -17 11 208 -16 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 -12 23 207 -11 minecraft:stone
execute if score #zs room matches 6 run fill 22 208 -12 23 208 -11 minecraft:podzol
execute if score #zs room matches 6 positioned 35 201 -21 run function rlk:room/prop/sf_mush_brown
execute if score #zs room matches 6 positioned 27 202 -37 run function rlk:room/prop/sf_bush
execute if score #zs room matches 6 positioned 13 201 -18 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 6 positioned 27 201 -19 run function rlk:room/prop/sf_mush_brown
execute if score #zs room matches 6 positioned 4 202 -22 run function rlk:room/prop/sf_rock
execute if score #zs room matches 6 positioned 29 201 -24 run function rlk:room/prop/sf_log_z
execute if score #zs room matches 6 positioned 12 201 -20 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 6 positioned 15 201 -7 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 6 positioned 9 201 -25 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 6 positioned 25 201 -22 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 6 positioned 11 201 -8 run function rlk:room/prop/sf_bush
execute if score #zs room matches 6 positioned 36 201 -28 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 6 positioned 6 202 -27 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 6 positioned 28 204 -29 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 6 positioned 24 201 -15 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 6 positioned 12 201 -12 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 6 positioned 4 201 -15 run function rlk:room/prop/sf_rock
execute if score #zs room matches 6 positioned 14 201 -5 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 6 positioned 35 201 -26 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 6 positioned 22 201 -27 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 6 positioned 13 201 -17 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 38 201 -26 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 positioned 12 201 -8 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned 12 201 -34 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 positioned 32 201 -11 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned 12 201 -17 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned 5 202 -23 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 20 201 -28 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 positioned 32 201 -6 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 15 201 -19 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 24 201 -20 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 positioned 20 201 -22 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 34 201 -23 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 13 201 -10 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 positioned 27 201 -18 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 positioned 20 201 -36 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 positioned 7 201 -10 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 19 201 -37 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned 12 201 -15 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 positioned 1 201 -4 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 16 201 -36 run function rlk:room/prop/p_litter
execute if score #zs room matches 6 positioned 24 202 -8 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 22 201 -10 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 12 201 -16 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned 11 201 -23 run function rlk:room/prop/p_litter
execute if score #zs room matches 6 positioned 7 201 -39 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned 22 203 -5 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 1 202 -23 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 positioned 14 201 -4 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned 16 201 -13 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned 33 201 -12 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 positioned 9 201 -19 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned 12 201 -35 run function rlk:room/prop/p_litter
execute if score #zs room matches 6 positioned 26 204 -29 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 15 201 -16 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned 26 201 -26 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 28 201 -3 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 11 201 -22 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 positioned 26 201 -6 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 28 201 -7 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 positioned 33 203 -36 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 run setblock 5 207 -32 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 10 209 -17 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 10 209 -16 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 11 209 -16 minecraft:fern keep
execute if score #zs room matches 6 run setblock 16 208 -31 minecraft:fern keep
execute if score #zs room matches 6 run setblock 16 208 -30 minecraft:fern keep
execute if score #zs room matches 6 run setblock 17 208 -32 minecraft:fern keep
execute if score #zs room matches 6 run setblock 17 208 -31 minecraft:fern keep
execute if score #zs room matches 6 run setblock 22 209 -12 minecraft:fern keep
execute if score #zs room matches 6 run setblock 22 209 -11 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 24 208 -37 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 24 208 -36 minecraft:fern keep
execute if score #zs room matches 6 run setblock 27 207 -9 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 28 207 -10 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 32 209 -36 minecraft:fern keep
execute if score #zs room matches 6 run setblock 38 209 -34 minecraft:fern keep
execute if score #zs room matches 6 run setblock 38 209 -30 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 7 positioned 18 201 -36 run function rlk:room/prop/sf_tree
execute if score #zs room matches 7 positioned 14 201 -24 run function rlk:room/prop/sf_tree
execute if score #zs room matches 7 positioned 17 201 -11 run function rlk:room/prop/sf_tree_b
execute if score #zs room matches 7 positioned 31 201 -18 run function rlk:room/prop/sf_giant
execute if score #zs room matches 7 positioned 31 201 -16 run function rlk:room/prop/sf_fern
return 7
