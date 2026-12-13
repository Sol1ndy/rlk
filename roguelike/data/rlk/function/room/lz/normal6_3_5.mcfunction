# 구역 건설 (normal6_3, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 0 20 209 19 minecraft:moss_block
execute if score #zs room matches 1 run fill 21 201 0 39 209 0 minecraft:moss_block
execute if score #zs room matches 1 run fill 21 201 1 39 208 19 minecraft:air
execute if score #zs room matches 1 run fill 21 209 1 39 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 20 20 209 39 minecraft:moss_block
execute if score #zs room matches 2 run fill 21 201 39 39 209 39 minecraft:moss_block
execute if score #zs room matches 2 run fill 21 201 20 39 208 38 minecraft:air
execute if score #zs room matches 2 run fill 21 209 20 39 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 0 59 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 0 59 209 19 minecraft:moss_block
execute if score #zs room matches 3 run fill 40 201 0 58 209 0 minecraft:moss_block
execute if score #zs room matches 3 run fill 40 201 1 58 208 19 minecraft:air
execute if score #zs room matches 3 run fill 40 209 1 58 209 19 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 20 59 200 39 minecraft:podzol
execute if score #zs room matches 4 run fill 59 201 20 59 209 39 minecraft:moss_block
execute if score #zs room matches 4 run fill 40 201 39 58 209 39 minecraft:moss_block
execute if score #zs room matches 4 run fill 40 201 20 58 208 38 minecraft:air
execute if score #zs room matches 4 run fill 40 209 20 58 209 38 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 37 200 18 41 200 19 minecraft:packed_mud
execute if score #zs room matches 5 run fill 41 200 31 43 200 34 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 30 200 20 31 200 23 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 36 200 30 37 200 33 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 38 200 11 42 200 13 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 33 200 18 37 200 21 minecraft:packed_mud
execute if score #zs room matches 5 run fill 38 200 30 39 200 31 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 54 200 15 57 200 18 minecraft:packed_mud
execute if score #zs room matches 5 run fill 20 209 13 20 210 17 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 204 10 20 207 14 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 20 201 7 20 203 10 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 29 210 0 34 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 27 201 0 27 210 0 minecraft:jungle_log
execute if score #zs room matches 5 run fill 29 209 0 31 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 27 208 0 32 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 20 209 20 20 210 24 minecraft:mud_bricks
execute if score #zs room matches 5 run fill 20 210 30 20 210 31 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 206 29 20 206 32 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 20 201 21 20 210 21 minecraft:jungle_log
execute if score #zs room matches 5 run fill 20 210 23 20 210 26 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 35 210 39 38 210 39 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 27 208 39 32 208 39 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 28 208 39 33 210 39 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 29 209 39 30 210 39 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill 28 209 39 31 210 39 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 31 208 39 36 210 39 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 59 210 10 59 210 14 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 59 201 5 59 202 5 minecraft:stone
execute if score #zs room matches 5 run fill 59 201 1 59 210 1 minecraft:jungle_log
execute if score #zs room matches 5 run fill 42 201 0 45 202 0 minecraft:stone
execute if score #zs room matches 5 run fill 53 201 0 57 201 0 minecraft:mud_bricks
execute if score #zs room matches 5 run fill 53 201 0 53 201 0 minecraft:mud_bricks
execute if score #zs room matches 5 run fill 51 210 0 51 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 201 33 59 210 33 minecraft:jungle_log
execute if score #zs room matches 5 run fill 59 209 33 59 210 37 minecraft:stone
execute if score #zs room matches 5 run fill 59 209 32 59 210 36 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 201 21 59 210 21 minecraft:jungle_log
execute if score #zs room matches 5 run fill 59 209 38 59 210 38 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 201 32 59 201 32 minecraft:stone
execute if score #zs room matches 5 run fill 53 201 39 56 201 39 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 48 210 39 51 210 39 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 208 39 59 210 39 minecraft:stone
execute if score #zs room matches 5 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 0 39 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 1 39 210 19 minecraft:air
execute if score #zs room matches 5 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 39 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 20 39 210 38 minecraft:air
execute if score #zs room matches 5 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 0 58 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 1 58 210 19 minecraft:air
execute if score #zs room matches 5 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 39 58 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 20 58 210 38 minecraft:air
execute if score #zs room matches 5 run fill 36 201 1 41 201 1 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 2 36 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 2 42 201 2 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 3 43 201 3 minecraft:podzol
execute if score #zs room matches 5 run fill 55 201 3 57 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 4 44 201 4 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 4 54 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill 43 201 5 44 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 6 35 201 6 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 6 52 201 12 minecraft:podzol
execute if score #zs room matches 5 run fill 58 201 6 58 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 7 33 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 8 34 201 9 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 8 42 201 10 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 8 53 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill 57 201 8 57 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 9 33 201 9 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 9 41 201 9 minecraft:podzol
execute if score #zs room matches 5 run fill 43 201 9 43 201 9 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 10 51 201 10 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 12 53 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill 57 201 12 57 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 13 56 201 13 minecraft:podzol
execute if score #zs room matches 6 run fill 55 201 14 55 201 14 minecraft:podzol
execute if score #zs room matches 6 run fill 43 201 15 49 201 15 minecraft:podzol
execute if score #zs room matches 6 run fill 45 201 16 50 201 16 minecraft:podzol
execute if score #zs room matches 6 run fill 45 201 17 45 201 24 minecraft:podzol
execute if score #zs room matches 6 run fill 49 201 17 51 201 17 minecraft:podzol
execute if score #zs room matches 6 run fill 50 201 18 51 201 23 minecraft:podzol
execute if score #zs room matches 6 run fill 50 201 24 50 201 25 minecraft:podzol
execute if score #zs room matches 6 run fill 40 201 25 44 201 25 minecraft:podzol
execute if score #zs room matches 6 run fill 41 201 26 41 201 27 minecraft:podzol
execute if score #zs room matches 6 run fill 49 201 26 49 201 27 minecraft:podzol
execute if score #zs room matches 6 run fill 53 201 26 55 201 26 minecraft:podzol
execute if score #zs room matches 6 run fill 42 201 27 42 201 27 minecraft:podzol
execute if score #zs room matches 6 run fill 48 201 27 48 201 27 minecraft:podzol
execute if score #zs room matches 6 run fill 43 201 28 47 201 28 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 29 32 201 38 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 30 29 201 38 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 31 28 201 37 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 32 27 201 36 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 37 36 201 37 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 38 35 201 38 minecraft:podzol
execute if score #zs room matches 6 run fill 37 201 2 39 201 8 minecraft:dirt
execute if score #zs room matches 6 run fill 37 202 2 39 202 8 minecraft:podzol
execute if score #zs room matches 6 run fill 40 201 3 40 201 8 minecraft:dirt
execute if score #zs room matches 6 run fill 40 202 3 40 202 8 minecraft:podzol
execute if score #zs room matches 6 run fill 41 201 4 41 201 8 minecraft:dirt
execute if score #zs room matches 6 run fill 41 202 4 41 202 8 minecraft:podzol
execute if score #zs room matches 6 run fill 42 201 5 42 201 7 minecraft:dirt
execute if score #zs room matches 6 run fill 42 202 5 42 202 7 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 6 36 201 8 minecraft:dirt
execute if score #zs room matches 6 run fill 36 202 6 36 202 8 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 7 35 201 7 minecraft:dirt
execute if score #zs room matches 6 run fill 34 202 7 35 202 7 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 8 35 201 8 minecraft:dirt
execute if score #zs room matches 6 run fill 35 202 8 35 202 8 minecraft:podzol
execute if score #zs room matches 6 run fill 54 201 8 56 201 12 minecraft:dirt
execute if score #zs room matches 6 run fill 54 202 8 56 202 12 minecraft:podzol
execute if score #zs room matches 6 run fill 53 201 9 53 201 11 minecraft:dirt
execute if score #zs room matches 6 run fill 53 202 9 53 202 11 minecraft:podzol
execute if score #zs room matches 6 run fill 57 201 9 57 201 11 minecraft:dirt
execute if score #zs room matches 6 run fill 57 202 9 57 202 11 minecraft:podzol
execute if score #zs room matches 6 run fill 46 201 17 48 201 20 minecraft:dirt
execute if score #zs room matches 6 run fill 46 202 17 48 202 20 minecraft:podzol
execute if score #zs room matches 6 run fill 49 201 18 49 201 25 minecraft:dirt
execute if score #zs room matches 6 run fill 49 202 18 49 202 25 minecraft:podzol
execute if score #zs room matches 6 run fill 46 201 21 46 201 23 minecraft:dirt
execute if score #zs room matches 6 run fill 46 202 21 46 202 23 minecraft:podzol
execute if score #zs room matches 6 run fill 48 201 21 48 201 26 minecraft:dirt
execute if score #zs room matches 6 run fill 48 202 21 48 202 26 minecraft:podzol
execute if score #zs room matches 6 run fill 45 201 25 45 201 27 minecraft:dirt
execute if score #zs room matches 6 run fill 45 202 25 45 202 27 minecraft:podzol
execute if score #zs room matches 6 run fill 42 201 26 44 201 26 minecraft:dirt
execute if score #zs room matches 6 run fill 42 202 26 44 202 26 minecraft:podzol
execute if score #zs room matches 6 run fill 46 201 26 47 201 27 minecraft:dirt
execute if score #zs room matches 6 run fill 46 202 26 47 202 27 minecraft:podzol
execute if score #zs room matches 6 run fill 43 201 27 44 201 27 minecraft:dirt
execute if score #zs room matches 6 run fill 43 202 27 44 202 27 minecraft:podzol
execute if score #zs room matches 6 run fill 54 201 27 54 201 27 minecraft:dirt
execute if score #zs room matches 6 run fill 54 202 27 54 202 27 minecraft:podzol
execute if score #zs room matches 6 run fill 53 201 27 53 201 27 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 53 202 27 53 202 27 minecraft:podzol
execute if score #zs room matches 6 run fill 55 201 27 55 201 27 minecraft:stone
execute if score #zs room matches 6 run fill 55 202 27 55 202 27 minecraft:podzol
execute if score #zs room matches 6 run fill 47 201 21 47 202 23 minecraft:dirt
execute if score #zs room matches 6 run fill 47 203 21 47 203 23 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 28 53 202 32 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 51 203 28 53 203 32 minecraft:podzol
execute if score #zs room matches 6 run fill 50 201 30 50 202 32 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 50 203 30 50 203 32 minecraft:podzol
execute if score #zs room matches 6 run fill 54 201 30 56 202 31 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 54 203 30 56 203 31 minecraft:podzol
execute if score #zs room matches 6 run fill 50 201 28 50 202 29 minecraft:stone
execute if score #zs room matches 6 run fill 50 203 28 50 203 29 minecraft:podzol
execute if score #zs room matches 6 run fill 54 201 28 56 202 29 minecraft:stone
execute if score #zs room matches 6 run fill 54 203 28 56 203 29 minecraft:podzol
execute if score #zs room matches 6 run fill 54 201 32 56 202 32 minecraft:stone
execute if score #zs room matches 6 run fill 54 203 32 56 203 32 minecraft:podzol
execute if score #zs room matches 6 run fill 50 201 36 54 205 38 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 50 206 36 54 206 38 minecraft:podzol
execute if score #zs room matches 6 run fill 58 201 2 58 206 5 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 58 207 2 58 207 5 minecraft:podzol
execute if score #zs room matches 6 run fill 58 201 1 58 206 1 minecraft:stone
execute if score #zs room matches 6 run fill 58 207 1 58 207 1 minecraft:podzol
execute if score #zs room matches 6 run fill 46 201 24 47 207 25 minecraft:stone
execute if score #zs room matches 6 run fill 46 208 24 47 208 25 minecraft:podzol
execute if score #zs room matches 6 run fill 20 186 11 26 199 15 minecraft:stone
execute if score #zs room matches 7 run fill 28 186 11 31 199 15 minecraft:stone
execute if score #zs room matches 7 run fill 33 186 11 40 199 15 minecraft:stone
execute if score #zs room matches 7 run fill 41 186 32 46 199 39 minecraft:stone
execute if score #zs room matches 8 run fill 21 186 12 25 186 14 minecraft:dirt
execute if score #zs room matches 8 run fill 21 187 12 25 188 14 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 8 run fill 21 189 12 25 201 14 minecraft:air
execute if score #zs room matches 8 run fill 29 186 12 30 186 14 minecraft:dirt
execute if score #zs room matches 8 run fill 29 187 12 30 188 14 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 8 run fill 29 189 12 30 201 14 minecraft:air
execute if score #zs room matches 8 run fill 34 186 12 39 186 14 minecraft:dirt
execute if score #zs room matches 8 run fill 34 187 12 39 188 14 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 8 run fill 34 189 12 39 201 14 minecraft:air
execute if score #zs room matches 9 run fill 42 186 33 45 186 38 minecraft:dirt
execute if score #zs room matches 9 run fill 42 187 33 45 188 38 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 9 run fill 42 189 33 45 201 38 minecraft:air
execute if score #zs room matches 9 positioned 32 201 21 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 9 positioned 39 201 30 run function rlk:room/prop/sf_bush
execute if score #zs room matches 9 positioned 44 201 30 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 9 positioned 26 201 20 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 9 positioned 47 201 13 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 9 positioned 46 201 1 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 9 positioned 24 201 18 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 9 positioned 36 202 1 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 9 positioned 28 202 31 run function rlk:room/prop/sf_log_z
execute if score #zs room matches 9 positioned 53 201 20 run function rlk:room/prop/sf_log_z
execute if score #zs room matches 9 positioned 56 201 21 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 9 positioned 43 201 14 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 9 positioned 39 201 26 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 9 positioned 54 204 29 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 9 positioned 34 201 17 run function rlk:room/prop/sf_rock
execute if score #zs room matches 9 positioned 33 201 11 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 9 positioned 54 201 17 run function rlk:room/prop/sf_rock
execute if score #zs room matches 9 positioned 34 201 26 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 9 positioned 57 201 19 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 46 203 19 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 23 201 19 run function rlk:room/prop/p_litter
execute if score #zs room matches 9 positioned 49 202 27 run function rlk:room/prop/p_litter
execute if score #zs room matches 9 positioned 33 201 2 run function rlk:room/prop/sf_moss
execute if score #zs room matches 9 positioned 49 201 13 run function rlk:room/prop/p_litter
execute if score #zs room matches 9 positioned 44 201 17 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 51 201 3 run function rlk:room/prop/sf_moss
execute if score #zs room matches 9 positioned 57 202 6 run function rlk:room/prop/sf_flower
execute if score #zs room matches 9 positioned 43 201 19 run function rlk:room/prop/sf_moss
execute if score #zs room matches 9 positioned 49 203 20 run function rlk:room/prop/sf_flower
execute if score #zs room matches 9 positioned 22 201 14 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 35 202 6 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 54 204 31 run function rlk:room/prop/sf_moss
execute if score #zs room matches 9 positioned 29 201 1 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 41 201 23 run function rlk:room/prop/sf_flower
execute if score #zs room matches 9 positioned 40 201 30 run function rlk:room/prop/p_litter
execute if score #zs room matches 9 positioned 39 201 11 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 50 201 26 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 24 201 11 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 24 201 22 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 23 201 25 run function rlk:room/prop/sf_moss
execute if score #zs room matches 9 positioned 30 202 37 run function rlk:room/prop/p_litter
execute if score #zs room matches 9 positioned 22 201 30 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 42 201 30 run function rlk:room/prop/sf_flower
execute if score #zs room matches 9 positioned 43 201 16 run function rlk:room/prop/sf_flower
execute if score #zs room matches 9 positioned 52 201 16 run function rlk:room/prop/sf_flower
execute if score #zs room matches 9 positioned 46 201 9 run function rlk:room/prop/p_litter
execute if score #zs room matches 9 positioned 57 201 27 run function rlk:room/prop/sf_flower
execute if score #zs room matches 9 positioned 30 202 37 run function rlk:room/prop/sf_flower
execute if score #zs room matches 9 positioned 40 202 9 run function rlk:room/prop/sf_flower
execute if score #zs room matches 9 positioned 24 201 23 run function rlk:room/prop/p_litter
execute if score #zs room matches 9 positioned 26 201 21 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 30 201 7 run function rlk:room/prop/sf_moss
execute if score #zs room matches 9 positioned 27 201 18 run function rlk:room/prop/sf_flower
execute if score #zs room matches 9 positioned 32 201 13 run function rlk:room/prop/sf_moss
execute if score #zs room matches 9 positioned 53 204 32 run function rlk:room/prop/p_litter
execute if score #zs room matches 9 positioned 41 201 30 run function rlk:room/prop/sf_flower
execute if score #zs room matches 9 positioned 49 201 8 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 27 202 35 run function rlk:room/prop/sf_moss
execute if score #zs room matches 9 positioned 34 201 12 run function rlk:room/prop/sf_moss
execute if score #zs room matches 9 positioned 49 201 4 run function rlk:room/prop/sf_flower
execute if score #zs room matches 9 positioned 38 201 22 run function rlk:room/prop/sf_moss
execute if score #zs room matches 9 run setblock 46 209 24 minecraft:fern keep
execute if score #zs room matches 9 run setblock 46 209 25 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 47 209 24 minecraft:fern keep
execute if score #zs room matches 9 run setblock 50 207 36 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 50 207 37 minecraft:fern keep
execute if score #zs room matches 9 run setblock 50 207 38 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 51 207 36 minecraft:fern keep
execute if score #zs room matches 9 run setblock 51 207 37 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 52 207 36 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 52 207 37 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 52 207 38 minecraft:fern keep
execute if score #zs room matches 9 run setblock 53 207 36 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 53 207 38 minecraft:fern keep
execute if score #zs room matches 9 run setblock 54 207 36 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 54 207 37 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 54 207 38 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 58 208 2 minecraft:fern keep
execute if score #zs room matches 9 run setblock 58 208 3 minecraft:fern keep
execute if score #zs room matches 9 run setblock 58 208 5 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 10 positioned 30 201 24 run function rlk:room/prop/sf_giant
execute if score #zs room matches 10 positioned 36 201 34 run function rlk:room/prop/sf_tree
execute if score #zs room matches 10 positioned 28 201 21 run function rlk:room/prop/sf_tree
execute if score #zs room matches 10 positioned 37 201 32 run function rlk:room/prop/sf_mush_brown
execute if score #zs room matches 10 positioned 36 201 25 run function rlk:room/prop/sf_tree
execute if score #zs room matches 10 positioned 30 201 23 run function rlk:room/prop/sf_fern
return 10
