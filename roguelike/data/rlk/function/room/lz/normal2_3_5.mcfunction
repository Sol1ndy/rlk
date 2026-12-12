# 구역 건설 (normal2_3, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:moss_block
execute if score #zs room matches 1 run fill 1 201 20 19 209 20 minecraft:moss_block
execute if score #zs room matches 1 run fill 1 201 39 19 209 39 minecraft:moss_block
execute if score #zs room matches 1 run fill 1 201 21 19 208 38 minecraft:air
execute if score #zs room matches 1 run fill 1 209 21 19 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 20 39 209 20 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 201 39 39 209 39 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 201 21 39 208 38 minecraft:air
execute if score #zs room matches 2 run fill 20 209 21 39 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 20 59 200 39 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 20 59 209 39 minecraft:moss_block
execute if score #zs room matches 3 run fill 40 201 20 58 209 20 minecraft:moss_block
execute if score #zs room matches 3 run fill 40 201 39 58 209 39 minecraft:moss_block
execute if score #zs room matches 3 run fill 40 201 21 58 208 38 minecraft:air
execute if score #zs room matches 4 run fill 40 209 21 58 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 18 200 29 19 200 32 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 1 200 26 3 200 28 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 55 200 29 58 200 32 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 47 200 24 48 200 26 minecraft:moss_block
execute if score #zs room matches 4 run fill 45 200 24 47 200 25 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 0 201 35 0 210 35 minecraft:jungle_log
execute if score #zs room matches 4 run fill 0 210 39 0 210 39 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 210 34 0 210 39 minecraft:stone
execute if score #zs room matches 4 run fill 0 210 23 0 210 26 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 206 23 0 208 26 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 15 201 20 15 210 20 minecraft:jungle_log
execute if score #zs room matches 4 run fill 0 210 20 5 210 20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 3 209 20 3 210 20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 203 20 5 204 20 minecraft:stone
execute if score #zs room matches 4 run fill 3 210 39 4 210 39 minecraft:stone
execute if score #zs room matches 4 run fill 2 210 39 5 210 39 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 201 39 19 210 39 minecraft:jungle_log
execute if score #zs room matches 4 run fill 0 210 39 0 210 39 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 15 206 39 16 208 39 minecraft:stone
execute if score #zs room matches 4 run fill 28 201 20 28 210 20 minecraft:jungle_log
execute if score #zs room matches 4 run fill 21 209 20 24 210 20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 27 201 20 27 210 20 minecraft:jungle_log
execute if score #zs room matches 4 run fill 27 209 20 28 210 20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 33 210 39 35 210 39 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 4 run fill 31 201 39 31 210 39 minecraft:jungle_log
execute if score #zs room matches 4 run fill 22 207 39 22 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 35 201 39 35 210 39 minecraft:jungle_log
execute if score #zs room matches 4 run fill 21 210 39 25 210 39 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 59 201 28 59 204 32 minecraft:mud_bricks
execute if score #zs room matches 4 run fill 59 207 22 59 207 22 minecraft:mud_bricks
execute if score #zs room matches 4 run fill 59 208 21 59 209 25 minecraft:stone
execute if score #zs room matches 4 run fill 59 201 21 59 210 21 minecraft:jungle_log
execute if score #zs room matches 4 run fill 55 201 20 55 210 20 minecraft:jungle_log
execute if score #zs room matches 4 run fill 56 210 20 57 210 20 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 4 run fill 53 209 20 58 210 20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 42 210 20 46 210 20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 41 209 20 42 210 20 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 4 run fill 51 204 39 52 204 39 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 44 209 39 48 210 39 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 44 208 39 45 210 39 minecraft:mud_bricks
execute if score #zs room matches 4 run fill 47 201 39 47 210 39 minecraft:jungle_log
execute if score #zs room matches 4 run fill 44 209 39 48 210 39 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 4 run fill 51 210 39 51 210 39 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 20 19 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 39 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 21 19 210 38 minecraft:air
execute if score #zs room matches 4 run fill 20 210 20 39 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 39 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 21 39 210 38 minecraft:air
execute if score #zs room matches 4 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 20 58 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 39 58 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 21 58 210 38 minecraft:air
execute if score #zs room matches 4 run fill 16 201 21 16 201 26 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 21 22 201 23 minecraft:podzol
execute if score #zs room matches 4 run fill 37 201 21 39 201 21 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 22 39 201 28 minecraft:podzol
execute if score #zs room matches 4 run fill 34 201 23 35 201 23 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 24 21 201 26 minecraft:podzol
execute if score #zs room matches 4 run fill 34 201 24 34 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill 20 201 25 20 201 26 minecraft:podzol
execute if score #zs room matches 4 run fill 33 201 25 33 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 26 15 201 26 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 26 19 201 26 minecraft:podzol
execute if score #zs room matches 4 run fill 35 201 26 35 201 30 minecraft:podzol
execute if score #zs room matches 4 run fill 51 201 27 53 201 27 minecraft:podzol
execute if score #zs room matches 4 run fill 40 201 29 45 201 31 minecraft:podzol
execute if score #zs room matches 4 run fill 36 201 30 36 201 30 minecraft:podzol
execute if score #zs room matches 4 run fill 37 201 31 39 201 31 minecraft:podzol
execute if score #zs room matches 4 run fill 38 201 32 44 201 32 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 33 43 201 33 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 21 20 201 24 minecraft:dirt
execute if score #zs room matches 4 run fill 17 202 21 20 202 24 minecraft:podzol
execute if score #zs room matches 4 run fill 37 201 22 38 201 23 minecraft:dirt
execute if score #zs room matches 4 run fill 37 202 22 38 202 23 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 23 36 201 24 minecraft:dirt
execute if score #zs room matches 5 run fill 36 202 23 36 202 24 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 24 35 201 25 minecraft:dirt
execute if score #zs room matches 5 run fill 35 202 24 35 202 25 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 24 38 201 30 minecraft:dirt
execute if score #zs room matches 5 run fill 38 202 24 38 202 30 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 25 19 201 25 minecraft:dirt
execute if score #zs room matches 5 run fill 17 202 25 19 202 25 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 26 36 201 29 minecraft:dirt
execute if score #zs room matches 5 run fill 36 202 26 36 202 29 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 28 52 201 28 minecraft:dirt
execute if score #zs room matches 5 run fill 52 202 28 52 202 28 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 29 37 201 30 minecraft:dirt
execute if score #zs room matches 5 run fill 37 202 29 37 202 30 minecraft:podzol
execute if score #zs room matches 5 run fill 39 201 29 39 201 30 minecraft:dirt
execute if score #zs room matches 5 run fill 39 202 29 39 202 30 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 28 51 201 28 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 51 202 28 51 202 28 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 28 53 201 28 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 53 202 28 53 202 28 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 24 37 202 28 minecraft:dirt
execute if score #zs room matches 5 run fill 37 203 24 37 203 28 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 25 36 202 25 minecraft:dirt
execute if score #zs room matches 5 run fill 36 203 25 36 203 25 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 29 53 202 33 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 51 203 29 53 203 33 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 30 50 202 33 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 50 203 30 50 203 33 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 30 54 202 31 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 54 203 30 54 203 31 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 29 50 202 29 minecraft:stone
execute if score #zs room matches 5 run fill 50 203 29 50 203 29 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 29 54 202 29 minecraft:stone
execute if score #zs room matches 5 run fill 54 203 29 54 203 29 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 32 54 202 34 minecraft:stone
execute if score #zs room matches 5 run fill 54 203 32 54 203 34 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 34 53 202 34 minecraft:stone
execute if score #zs room matches 5 run fill 50 203 34 53 203 34 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 34 2 205 36 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 1 206 34 2 206 36 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 31 2 205 33 minecraft:stone
execute if score #zs room matches 5 run fill 1 206 31 2 206 33 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 21 35 206 22 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 31 207 21 35 207 22 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 23 53 206 24 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 52 207 23 53 207 24 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 24 51 206 25 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 51 207 24 51 207 25 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 25 52 206 25 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 52 207 25 52 207 25 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 21 36 206 22 minecraft:stone
execute if score #zs room matches 5 run fill 36 207 21 36 207 22 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 24 23 207 25 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 22 208 24 23 208 25 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 29 23 207 31 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 23 208 29 23 208 31 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 30 22 207 30 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 22 208 30 22 208 30 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 30 24 207 30 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 24 208 30 24 208 30 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 32 7 207 33 minecraft:stone
execute if score #zs room matches 5 run fill 6 208 32 7 208 33 minecraft:podzol
execute if score #zs room matches 5 positioned 42 201 25 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 5 positioned 19 201 28 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 5 positioned 9 201 28 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 5 positioned 11 201 34 run function rlk:room/prop/sf_log_x
execute if score #zs room matches 5 positioned 18 203 21 run function rlk:room/prop/sf_bush
execute if score #zs room matches 5 positioned 31 201 35 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 5 positioned 25 201 34 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 5 positioned 52 204 30 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 5 positioned 40 202 30 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 5 positioned 7 201 29 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 5 positioned 3 201 25 run function rlk:room/prop/sf_log_z
execute if score #zs room matches 5 positioned 15 201 27 run function rlk:room/prop/sf_bush
execute if score #zs room matches 5 positioned 28 201 35 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 5 positioned 36 201 35 run function rlk:room/prop/sf_log_x
execute if score #zs room matches 5 positioned 56 201 23 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 5 positioned 56 201 36 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 41 201 28 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 32 201 36 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 33 201 32 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 19 201 30 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned 43 201 22 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned 1 201 38 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned 22 201 32 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 3 201 38 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned 46 201 22 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 14 201 38 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 53 203 28 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 49 201 21 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 13 201 23 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 30 201 26 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 33 201 27 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 50 201 35 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 47 201 28 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 57 201 26 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 28 201 27 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 11 201 25 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned 44 201 25 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned 14 201 23 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned 8 201 32 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned 34 201 32 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned 47 201 33 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 56 201 37 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned 35 201 32 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned 37 204 24 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned 48 201 32 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 8 201 30 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 43 202 31 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 run setblock 1 207 31 minecraft:fern keep
execute if score #zs room matches 5 run setblock 1 207 33 minecraft:fern keep
execute if score #zs room matches 5 run setblock 1 207 34 minecraft:fern keep
execute if score #zs room matches 5 run setblock 1 207 35 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 1 207 36 minecraft:fern keep
execute if score #zs room matches 5 run setblock 2 207 34 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 2 207 35 minecraft:fern keep
execute if score #zs room matches 5 run setblock 2 207 36 minecraft:fern keep
execute if score #zs room matches 5 run setblock 6 209 32 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 7 209 33 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 22 209 24 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 22 209 25 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 22 209 30 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 23 209 25 minecraft:fern keep
execute if score #zs room matches 5 run setblock 23 209 29 minecraft:fern keep
execute if score #zs room matches 5 run setblock 23 209 31 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 24 209 30 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 32 208 21 minecraft:fern keep
execute if score #zs room matches 5 run setblock 33 208 22 minecraft:fern keep
execute if score #zs room matches 5 run setblock 34 208 21 minecraft:fern keep
execute if score #zs room matches 5 run setblock 34 208 22 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 35 208 22 minecraft:fern keep
execute if score #zs room matches 5 run setblock 51 208 24 minecraft:fern keep
execute if score #zs room matches 5 run setblock 52 208 23 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 52 208 25 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 53 208 23 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 53 208 24 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 6 positioned 16 201 32 run function rlk:room/prop/sf_tree
execute if score #zs room matches 6 positioned 21 201 36 run function rlk:room/prop/sf_tree
execute if score #zs room matches 6 positioned 13 201 31 run function rlk:room/prop/sf_mush_brown
execute if score #zs room matches 6 positioned 18 201 35 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 6 positioned 16 201 33 run function rlk:room/prop/sf_fern
return 6
