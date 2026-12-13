# 구역 건설 (levelup6_4, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -60 39 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -60 20 209 -41 minecraft:moss_block
execute if score #zs room matches 1 run fill 21 201 -60 39 209 -60 minecraft:moss_block
execute if score #zs room matches 1 run fill 21 201 -59 39 208 -41 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -59 39 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 -40 20 209 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill 39 201 -40 39 209 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill 21 201 -21 38 209 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill 21 201 -40 38 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -40 38 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -60 59 200 -41 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 -60 59 209 -41 minecraft:moss_block
execute if score #zs room matches 3 run fill 40 201 -60 58 209 -60 minecraft:moss_block
execute if score #zs room matches 3 run fill 40 201 -41 58 209 -41 minecraft:moss_block
execute if score #zs room matches 4 run fill 40 201 -59 58 208 -42 minecraft:air
execute if score #zs room matches 4 run fill 40 209 -59 58 209 -42 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 32 200 -32 35 200 -30 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 30 200 -23 32 200 -22 minecraft:packed_mud
execute if score #zs room matches 4 run fill 31 200 -49 33 200 -47 minecraft:moss_block
execute if score #zs room matches 4 run fill 31 200 -59 35 200 -58 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 23 200 -51 25 200 -48 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 20 209 -46 20 210 -45 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 20 210 -42 20 210 -41 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 201 -54 20 204 -51 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 29 209 -60 31 210 -60 minecraft:mud_bricks
execute if score #zs room matches 4 run fill 30 210 -60 31 210 -60 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 28 201 -60 28 210 -60 minecraft:jungle_log
execute if score #zs room matches 4 run fill 31 210 -60 32 210 -60 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 29 209 -60 29 210 -60 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 209 -38 20 210 -35 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 201 -27 20 210 -27 minecraft:jungle_log
execute if score #zs room matches 4 run fill 20 201 -35 20 210 -35 minecraft:jungle_log
execute if score #zs room matches 4 run fill 20 201 -33 20 210 -33 minecraft:jungle_log
execute if score #zs room matches 4 run fill 20 209 -37 20 210 -37 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 208 -32 39 210 -29 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 39 210 -35 39 210 -31 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 206 -32 39 208 -31 minecraft:mud_bricks
execute if score #zs room matches 4 run fill 39 201 -35 39 210 -35 minecraft:jungle_log
execute if score #zs room matches 4 run fill 39 204 -32 39 207 -28 minecraft:stone
execute if score #zs room matches 4 run fill 39 210 -33 39 210 -29 minecraft:stone
execute if score #zs room matches 4 run fill 20 209 -21 25 210 -21 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 4 run fill 26 201 -21 31 204 -21 minecraft:mud_bricks
execute if score #zs room matches 4 run fill 35 201 -21 39 201 -21 minecraft:mud_bricks
execute if score #zs room matches 4 run fill 29 209 -21 34 210 -21 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 201 -55 59 210 -55 minecraft:jungle_log
execute if score #zs room matches 4 run fill 59 210 -59 59 210 -54 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 209 -43 59 210 -43 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 201 -47 59 210 -47 minecraft:jungle_log
execute if score #zs room matches 4 run fill 59 205 -58 59 205 -58 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 45 201 -60 49 201 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 54 210 -60 56 210 -60 minecraft:mud_bricks
execute if score #zs room matches 4 run fill 51 206 -60 55 207 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 50 210 -60 51 210 -60 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 4 run fill 45 210 -60 50 210 -60 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 41 210 -60 43 210 -60 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 46 201 -41 48 201 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 45 209 -41 49 210 -41 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 41 210 -41 46 210 -41 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 4 run fill 43 208 -41 43 208 -41 minecraft:stone
execute if score #zs room matches 4 run fill 52 209 -41 55 210 -41 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 40 202 -41 42 202 -41 minecraft:stone
execute if score #zs room matches 4 run fill 20 210 -60 20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -60 39 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -59 39 210 -41 minecraft:air
execute if score #zs room matches 4 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -21 38 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -40 38 210 -22 minecraft:air
execute if score #zs room matches 4 run fill 59 210 -60 59 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -60 58 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -41 58 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -59 58 210 -42 minecraft:air
execute if score #zs room matches 4 run fill 23 201 -59 29 201 -57 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 -56 28 201 -56 minecraft:podzol
execute if score #zs room matches 4 run fill 36 201 -51 36 201 -51 minecraft:podzol
execute if score #zs room matches 4 run fill 51 201 -51 58 201 -51 minecraft:podzol
execute if score #zs room matches 4 run fill 35 201 -50 35 201 -46 minecraft:podzol
execute if score #zs room matches 4 run fill 37 201 -50 39 201 -50 minecraft:podzol
execute if score #zs room matches 4 run fill 51 201 -50 51 201 -50 minecraft:podzol
execute if score #zs room matches 4 run fill 54 201 -50 58 201 -47 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 -49 39 201 -49 minecraft:podzol
execute if score #zs room matches 4 run fill 40 201 -48 40 201 -47 minecraft:podzol
execute if score #zs room matches 4 run fill 52 201 -48 53 201 -48 minecraft:podzol
execute if score #zs room matches 4 run fill 53 201 -47 53 201 -47 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 -46 41 201 -46 minecraft:podzol
execute if score #zs room matches 4 run fill 56 201 -46 58 201 -46 minecraft:podzol
execute if score #zs room matches 4 run fill 32 201 -45 34 201 -45 minecraft:podzol
execute if score #zs room matches 4 run fill 40 201 -45 40 201 -43 minecraft:podzol
execute if score #zs room matches 4 run fill 56 201 -45 56 201 -42 minecraft:podzol
execute if score #zs room matches 4 run fill 32 201 -44 32 201 -43 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 -43 27 201 -42 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -43 37 201 -43 minecraft:podzol
execute if score #zs room matches 5 run fill 39 201 -43 39 201 -42 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 -42 24 201 -41 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -42 29 201 -41 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -42 38 201 -42 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 -41 22 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -41 30 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 -40 23 201 -40 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -40 29 201 -40 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -39 21 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 -36 23 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -36 29 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -35 28 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 -34 27 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 -33 27 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -28 23 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 -26 23 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -50 36 201 -46 minecraft:dirt
execute if score #zs room matches 5 run fill 36 202 -50 36 202 -46 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 -49 38 201 -49 minecraft:dirt
execute if score #zs room matches 5 run fill 37 202 -49 38 202 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -48 39 201 -48 minecraft:dirt
execute if score #zs room matches 5 run fill 38 202 -48 39 202 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 39 201 -47 39 201 -44 minecraft:dirt
execute if score #zs room matches 5 run fill 39 202 -47 39 202 -44 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 -46 40 201 -46 minecraft:dirt
execute if score #zs room matches 5 run fill 40 202 -46 40 202 -46 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -45 35 201 -44 minecraft:dirt
execute if score #zs room matches 5 run fill 35 202 -45 35 202 -44 minecraft:podzol
execute if score #zs room matches 5 run fill 57 201 -45 58 201 -42 minecraft:dirt
execute if score #zs room matches 5 run fill 57 202 -45 58 202 -42 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -44 34 201 -44 minecraft:dirt
execute if score #zs room matches 5 run fill 33 202 -44 34 202 -44 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -44 38 201 -44 minecraft:dirt
execute if score #zs room matches 5 run fill 36 202 -44 38 202 -44 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -43 38 201 -43 minecraft:dirt
execute if score #zs room matches 5 run fill 38 202 -43 38 202 -43 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 -41 27 201 -38 minecraft:dirt
execute if score #zs room matches 5 run fill 25 202 -41 27 202 -38 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 -40 24 201 -37 minecraft:dirt
execute if score #zs room matches 5 run fill 24 202 -40 24 202 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -40 28 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill 28 202 -40 28 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 -39 23 201 -37 minecraft:dirt
execute if score #zs room matches 5 run fill 23 202 -39 23 202 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -39 29 201 -37 minecraft:dirt
execute if score #zs room matches 5 run fill 29 202 -39 29 202 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -37 27 201 -35 minecraft:dirt
execute if score #zs room matches 5 run fill 27 202 -37 27 202 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 -35 26 201 -35 minecraft:dirt
execute if score #zs room matches 5 run fill 26 202 -35 26 202 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -26 22 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill 21 202 -26 22 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 -48 37 202 -45 minecraft:dirt
execute if score #zs room matches 5 run fill 37 203 -48 37 203 -45 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -47 38 202 -45 minecraft:dirt
execute if score #zs room matches 5 run fill 38 203 -47 38 203 -45 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -45 36 202 -45 minecraft:dirt
execute if score #zs room matches 5 run fill 36 203 -45 36 203 -45 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -57 33 206 -56 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 33 207 -57 33 207 -56 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -56 32 206 -56 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 32 207 -56 32 207 -56 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -57 32 206 -57 minecraft:stone
execute if score #zs room matches 5 run fill 32 207 -57 32 207 -57 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 -37 26 207 -36 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 25 208 -37 26 208 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 -36 24 207 -35 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 24 208 -36 24 208 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 -35 25 207 -35 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 25 208 -35 25 208 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 -32 25 207 -31 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 24 208 -32 25 208 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 -30 24 207 -30 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 24 208 -30 24 208 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 -50 53 207 -49 minecraft:stone
execute if score #zs room matches 5 run fill 52 208 -50 53 208 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 -31 23 207 -30 minecraft:stone
execute if score #zs room matches 5 run fill 23 208 -31 23 208 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 39 186 -57 48 199 -53 minecraft:stone
execute if score #zs room matches 6 run fill 50 186 -57 59 199 -53 minecraft:stone
execute if score #zs room matches 6 run fill 41 186 -54 46 199 -50 minecraft:stone
execute if score #zs room matches 6 run fill 32 186 -41 36 199 -34 minecraft:stone
execute if score #zs room matches 7 run fill 32 186 -32 36 199 -21 minecraft:stone
execute if score #zs room matches 8 run fill 40 186 -56 47 186 -54 minecraft:dirt
execute if score #zs room matches 8 run fill 40 187 -56 47 188 -54 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 8 run fill 40 189 -56 47 201 -54 minecraft:air
execute if score #zs room matches 8 run fill 51 186 -56 58 186 -54 minecraft:dirt
execute if score #zs room matches 8 run fill 51 187 -56 58 188 -54 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 8 run fill 51 189 -56 58 201 -54 minecraft:air
execute if score #zs room matches 8 run fill 42 186 -53 45 186 -51 minecraft:dirt
execute if score #zs room matches 8 run fill 42 187 -53 45 188 -51 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 8 run fill 42 189 -53 45 201 -51 minecraft:air
execute if score #zs room matches 8 run fill 33 186 -40 35 186 -35 minecraft:dirt
execute if score #zs room matches 8 run fill 33 187 -40 35 188 -35 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 9 run fill 33 189 -40 35 201 -35 minecraft:air
execute if score #zs room matches 9 run fill 33 186 -31 35 186 -22 minecraft:dirt
execute if score #zs room matches 9 run fill 33 187 -31 35 188 -22 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 9 run fill 33 189 -31 35 201 -22 minecraft:air
execute if score #zs room matches 9 positioned 38 201 -34 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 9 positioned 32 201 -28 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 9 positioned 32 201 -40 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 9 positioned 30 201 -30 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 9 positioned 28 201 -33 run function rlk:room/prop/sf_log_x
execute if score #zs room matches 9 positioned 45 201 -48 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 9 positioned 26 203 -40 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 9 positioned 37 201 -53 run function rlk:room/prop/sf_rock
execute if score #zs room matches 9 positioned 48 201 -47 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 9 positioned 39 201 -57 run function rlk:room/prop/sf_log_x
execute if score #zs room matches 9 positioned 36 201 -41 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 9 positioned 26 201 -45 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 9 positioned 31 201 -42 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 9 positioned 46 201 -50 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 9 positioned 48 201 -49 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 28 201 -47 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 30 201 -59 run function rlk:room/prop/sf_moss
execute if score #zs room matches 9 positioned 29 201 -51 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 38 201 -56 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 27 201 -29 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 40 202 -44 run function rlk:room/prop/p_litter
execute if score #zs room matches 9 positioned 24 201 -45 run function rlk:room/prop/sf_flower
execute if score #zs room matches 9 positioned 52 201 -55 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 37 204 -48 run function rlk:room/prop/sf_moss
execute if score #zs room matches 9 positioned 34 201 -22 run function rlk:room/prop/sf_moss
execute if score #zs room matches 9 positioned 38 202 -50 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 26 201 -49 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 38 201 -22 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 38 201 -31 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 49 201 -56 run function rlk:room/prop/p_litter
execute if score #zs room matches 9 positioned 56 202 -48 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 22 201 -53 run function rlk:room/prop/sf_flower
execute if score #zs room matches 9 positioned 34 201 -46 run function rlk:room/prop/p_litter
execute if score #zs room matches 9 positioned 29 202 -36 run function rlk:room/prop/sf_moss
execute if score #zs room matches 9 positioned 25 201 -55 run function rlk:room/prop/p_litter
execute if score #zs room matches 9 positioned 21 201 -46 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 55 201 -55 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 50 201 -44 run function rlk:room/prop/sf_flower
execute if score #zs room matches 9 positioned 43 201 -54 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 28 201 -46 run function rlk:room/prop/sf_moss
execute if score #zs room matches 9 positioned 40 202 -48 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 58 202 -47 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 23 202 -22 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 run setblock 23 209 -30 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 24 209 -35 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 24 209 -32 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 24 209 -31 minecraft:fern keep
execute if score #zs room matches 9 run setblock 25 209 -36 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 25 209 -35 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 25 209 -32 minecraft:fern keep
execute if score #zs room matches 9 run setblock 26 209 -37 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 26 209 -36 minecraft:fern keep
execute if score #zs room matches 9 run setblock 32 208 -57 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 32 208 -56 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 33 208 -57 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 33 208 -56 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 52 209 -50 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 53 209 -50 minecraft:fern keep
execute if score #zs room matches 10 positioned 43 201 -44 run function rlk:room/prop/sf_tree
execute if score #zs room matches 10 positioned 26 201 -27 run function rlk:room/prop/sf_tree
execute if score #zs room matches 10 positioned 27 201 -25 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 10 positioned 25 201 -24 run function rlk:room/prop/sf_lamp
return 10
