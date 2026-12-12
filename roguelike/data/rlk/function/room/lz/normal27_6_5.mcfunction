# 구역 건설 (normal27_6, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 5 run fill 31 200 25 32 200 28 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 40 200 16 43 200 18 minecraft:packed_mud
execute if score #zs room matches 5 run fill 23 200 35 24 200 37 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 26 200 26 29 200 29 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 53 200 10 57 200 13 minecraft:moss_block
execute if score #zs room matches 5 run fill 24 200 2 25 200 3 minecraft:moss_block
execute if score #zs room matches 5 run fill 35 200 19 39 200 22 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 205 6 20 208 8 minecraft:stone
execute if score #zs room matches 5 run fill 20 210 10 20 210 12 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 210 9 20 210 14 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 209 2 20 210 7 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 202 9 20 204 12 minecraft:mud_bricks
execute if score #zs room matches 5 run fill 20 209 7 20 210 8 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 209 0 20 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 34 209 0 38 210 0 minecraft:mud_bricks
execute if score #zs room matches 5 run fill 28 201 0 28 210 0 minecraft:jungle_log
execute if score #zs room matches 5 run fill 23 210 0 24 210 0 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill 28 201 0 28 210 0 minecraft:jungle_log
execute if score #zs room matches 5 run fill 20 209 25 20 210 30 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 201 20 20 203 21 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 20 205 25 20 206 27 minecraft:stone
execute if score #zs room matches 5 run fill 20 201 37 20 204 39 minecraft:mud_bricks
execute if score #zs room matches 5 run fill 24 202 39 27 203 39 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 29 201 39 33 202 39 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 33 209 39 33 210 39 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 22 210 39 25 210 39 minecraft:stone
execute if score #zs room matches 5 run fill 59 202 5 59 205 8 minecraft:stone
execute if score #zs room matches 5 run fill 59 209 2 59 210 4 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 209 4 59 210 9 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 201 10 59 210 10 minecraft:jungle_log
execute if score #zs room matches 5 run fill 52 203 0 56 204 0 minecraft:stone
execute if score #zs room matches 5 run fill 43 210 0 46 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 42 206 0 47 207 0 minecraft:stone
execute if score #zs room matches 5 run fill 41 201 0 41 210 0 minecraft:jungle_log
execute if score #zs room matches 5 run fill 55 203 0 59 204 0 minecraft:stone
execute if score #zs room matches 5 run fill 52 201 0 52 210 0 minecraft:jungle_log
execute if score #zs room matches 5 run fill 59 209 27 59 210 27 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 210 22 59 210 25 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 201 21 59 210 21 minecraft:jungle_log
execute if score #zs room matches 5 run fill 42 210 39 44 210 39 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 53 203 39 58 204 39 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 40 209 39 42 210 39 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 56 201 39 56 210 39 minecraft:jungle_log
execute if score #zs room matches 5 run fill 44 208 39 45 210 39 minecraft:mossy_cobblestone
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
execute if score #zs room matches 5 run fill 33 201 1 42 201 4 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 5 42 201 6 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 7 40 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 10 28 201 10 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 11 21 201 11 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 11 28 201 11 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 14 25 201 15 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 17 32 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 18 32 201 23 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 18 58 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 19 27 201 22 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 19 57 201 19 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 20 26 201 20 minecraft:podzol
execute if score #zs room matches 5 run fill 58 201 20 58 201 23 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 22 28 201 23 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 22 49 201 23 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 23 31 201 23 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 24 30 201 24 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 24 47 201 24 minecraft:podzol
execute if score #zs room matches 5 run fill 49 201 24 49 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 25 44 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 26 43 201 29 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 27 52 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 28 52 201 29 minecraft:podzol
execute if score #zs room matches 5 run fill 43 201 30 44 201 30 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 30 51 201 30 minecraft:podzol
execute if score #zs room matches 5 run fill 44 201 31 48 201 31 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 32 48 201 32 minecraft:podzol
execute if score #zs room matches 5 run fill 49 201 37 51 201 37 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 11 25 201 11 minecraft:dirt
execute if score #zs room matches 5 run fill 22 202 11 25 202 11 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 12 27 201 12 minecraft:dirt
execute if score #zs room matches 5 run fill 24 202 12 27 202 12 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 13 25 201 13 minecraft:dirt
execute if score #zs room matches 5 run fill 24 202 13 25 202 13 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 18 31 201 22 minecraft:dirt
execute if score #zs room matches 5 run fill 31 202 18 31 202 22 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 19 30 201 21 minecraft:dirt
execute if score #zs room matches 5 run fill 28 202 19 30 202 21 minecraft:podzol
execute if score #zs room matches 5 run fill 58 201 19 58 201 19 minecraft:dirt
execute if score #zs room matches 5 run fill 58 202 19 58 202 19 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 22 30 201 22 minecraft:dirt
execute if score #zs room matches 5 run fill 29 202 22 30 202 22 minecraft:podzol
execute if score #zs room matches 6 run fill 48 201 24 48 201 30 minecraft:dirt
execute if score #zs room matches 6 run fill 48 202 24 48 202 30 minecraft:podzol
execute if score #zs room matches 6 run fill 45 201 25 47 201 30 minecraft:dirt
execute if score #zs room matches 6 run fill 45 202 25 47 202 30 minecraft:podzol
execute if score #zs room matches 6 run fill 44 201 26 44 201 29 minecraft:dirt
execute if score #zs room matches 6 run fill 44 202 26 44 202 29 minecraft:podzol
execute if score #zs room matches 6 run fill 49 201 27 49 201 30 minecraft:dirt
execute if score #zs room matches 6 run fill 49 202 27 49 202 30 minecraft:podzol
execute if score #zs room matches 6 run fill 50 201 28 50 201 29 minecraft:dirt
execute if score #zs room matches 6 run fill 50 202 28 50 202 29 minecraft:podzol
execute if score #zs room matches 6 run fill 50 201 36 50 201 36 minecraft:dirt
execute if score #zs room matches 6 run fill 50 202 36 50 202 36 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 12 28 201 12 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 28 202 12 28 202 12 minecraft:podzol
execute if score #zs room matches 6 run fill 49 201 36 49 201 36 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 49 202 36 49 202 36 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 36 51 201 36 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 51 202 36 51 202 36 minecraft:podzol
execute if score #zs room matches 6 run fill 50 201 35 50 202 35 minecraft:dirt
execute if score #zs room matches 6 run fill 50 203 35 50 203 35 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 13 29 202 13 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 27 203 13 29 203 13 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 14 26 202 17 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 26 203 14 26 203 17 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 14 30 202 15 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 30 203 14 30 203 15 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 16 29 202 18 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 27 203 16 29 203 18 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 13 26 202 13 minecraft:stone
execute if score #zs room matches 6 run fill 26 203 13 26 203 13 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 13 30 202 13 minecraft:stone
execute if score #zs room matches 6 run fill 30 203 13 30 203 13 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 14 29 202 15 minecraft:stone
execute if score #zs room matches 6 run fill 27 203 14 29 203 15 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 16 30 202 18 minecraft:stone
execute if score #zs room matches 6 run fill 30 203 16 30 203 18 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 18 26 202 18 minecraft:stone
execute if score #zs room matches 6 run fill 26 203 18 26 203 18 minecraft:podzol
execute if score #zs room matches 6 run fill 49 201 35 49 202 35 minecraft:stone
execute if score #zs room matches 6 run fill 49 203 35 49 203 35 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 35 51 202 35 minecraft:stone
execute if score #zs room matches 6 run fill 51 203 35 51 203 35 minecraft:podzol
execute if score #zs room matches 6 run fill 49 201 31 56 203 31 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 49 204 31 56 204 31 minecraft:podzol
execute if score #zs room matches 6 run fill 49 201 32 53 203 33 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 49 204 32 53 204 33 minecraft:podzol
execute if score #zs room matches 6 run fill 54 201 32 56 203 34 minecraft:stone
execute if score #zs room matches 6 run fill 54 204 32 56 204 34 minecraft:podzol
execute if score #zs room matches 6 run fill 49 201 34 53 203 34 minecraft:stone
execute if score #zs room matches 6 run fill 49 204 34 53 204 34 minecraft:podzol
execute if score #zs room matches 6 run fill 49 201 9 50 207 10 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 49 208 9 50 208 10 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 12 23 207 17 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 21 208 12 23 208 17 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 3 32 207 4 minecraft:stone
execute if score #zs room matches 6 run fill 31 208 3 32 208 4 minecraft:podzol
execute if score #zs room matches 6 positioned 24 201 19 run function rlk:room/prop/sf_bush
execute if score #zs room matches 6 positioned 30 201 6 run function rlk:room/prop/sf_log_z
execute if score #zs room matches 6 positioned 35 202 3 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 6 positioned 52 201 11 run function rlk:room/prop/sf_rock
execute if score #zs room matches 6 positioned 28 201 31 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 6 positioned 26 201 8 run function rlk:room/prop/sf_rock
execute if score #zs room matches 6 positioned 32 201 32 run function rlk:room/prop/sf_mush_brown
execute if score #zs room matches 6 positioned 33 201 35 run function rlk:room/prop/sf_bush
execute if score #zs room matches 6 positioned 37 201 19 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned 58 201 31 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned 43 201 8 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 46 201 22 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 positioned 44 201 22 run function rlk:room/prop/p_litter
execute if score #zs room matches 6 positioned 30 201 35 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned 58 201 37 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 28 201 34 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 24 202 15 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 28 201 38 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 positioned 41 201 8 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 51 201 8 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned 55 201 3 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 37 201 17 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned 22 201 29 run function rlk:room/prop/p_litter
execute if score #zs room matches 6 positioned 52 202 27 run function rlk:room/prop/p_litter
execute if score #zs room matches 6 positioned 29 201 32 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned 27 201 8 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 51 201 19 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned 37 201 17 run function rlk:room/prop/p_litter
execute if score #zs room matches 6 positioned 27 204 14 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 50 201 16 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 positioned 34 201 17 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 positioned 32 201 31 run function rlk:room/prop/p_litter
execute if score #zs room matches 6 positioned 28 202 22 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 28 201 29 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 22 201 1 run function rlk:room/prop/p_litter
execute if score #zs room matches 6 positioned 35 202 5 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 31 201 12 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned 42 201 18 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 positioned 34 202 2 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 47 201 34 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 48 201 3 run function rlk:room/prop/p_litter
execute if score #zs room matches 6 positioned 52 201 1 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned 23 201 38 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 41 201 17 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 35 201 34 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 44 201 16 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 52 202 18 run function rlk:room/prop/p_litter
execute if score #zs room matches 6 positioned 34 201 30 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 positioned 43 201 34 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned 33 201 10 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 58 201 24 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 40 202 1 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 run setblock 21 209 13 minecraft:fern keep
execute if score #zs room matches 6 run setblock 22 209 12 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 22 209 13 minecraft:fern keep
execute if score #zs room matches 6 run setblock 22 209 15 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 23 209 12 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 23 209 13 minecraft:fern keep
execute if score #zs room matches 6 run setblock 23 209 15 minecraft:fern keep
execute if score #zs room matches 6 run setblock 23 209 17 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 31 209 4 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 32 209 4 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 49 209 9 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 49 209 10 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 50 209 9 minecraft:fern keep
execute if score #zs room matches 6 run setblock 50 209 10 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 7 positioned 37 201 13 run function rlk:room/prop/sf_tree_b
execute if score #zs room matches 7 positioned 36 201 11 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 7 positioned 37 201 26 run function rlk:room/prop/sf_tree
return 7
