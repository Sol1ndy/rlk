# 구역 건설 (first7_3, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 -20 59 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 -20 40 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill 59 201 -20 59 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill 41 201 -20 58 209 -20 minecraft:moss_block
execute if score #zs room matches 1 run fill 41 201 -19 58 208 -1 minecraft:air
execute if score #zs room matches 1 run fill 41 209 -19 58 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 40 200 0 59 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 40 201 0 40 209 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 59 201 0 59 209 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 41 201 0 58 208 19 minecraft:air
execute if score #zs room matches 2 run fill 41 209 0 58 209 19 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 20 59 200 39 minecraft:podzol
execute if score #zs room matches 3 run fill 40 201 20 40 209 39 minecraft:moss_block
execute if score #zs room matches 3 run fill 59 201 20 59 209 39 minecraft:moss_block
execute if score #zs room matches 3 run fill 41 201 39 58 209 39 minecraft:moss_block
execute if score #zs room matches 4 run fill 41 201 20 58 208 38 minecraft:air
execute if score #zs room matches 4 run fill 41 209 20 58 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 53 200 17 57 200 19 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 56 200 18 58 200 20 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 53 200 -17 57 200 -15 minecraft:moss_block
execute if score #zs room matches 4 run fill 40 209 -7 40 210 -3 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 40 210 -20 40 210 -15 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 40 210 -17 40 210 -17 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 40 206 -16 40 207 -14 minecraft:stone
execute if score #zs room matches 4 run fill 40 209 -6 40 210 -2 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 209 -9 59 210 -5 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 208 -13 59 210 -13 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 59 204 -15 59 204 -14 minecraft:stone
execute if score #zs room matches 4 run fill 55 209 -20 59 210 -20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 48 204 -20 52 205 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 55 207 -20 56 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 40 209 -20 43 210 -20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 50 210 -20 52 210 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 45 209 -20 47 210 -20 minecraft:stone
execute if score #zs room matches 4 run fill 40 209 18 40 210 18 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 4 run fill 40 201 10 40 210 10 minecraft:jungle_log
execute if score #zs room matches 4 run fill 40 202 3 40 203 6 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 40 206 15 40 208 19 minecraft:stone
execute if score #zs room matches 4 run fill 40 210 4 40 210 9 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 209 5 59 210 8 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 209 15 59 210 17 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 204 2 59 204 7 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 59 201 11 59 204 16 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 40 201 21 40 202 21 minecraft:mud_bricks
execute if score #zs room matches 4 run fill 40 201 23 40 210 23 minecraft:jungle_log
execute if score #zs room matches 4 run fill 40 209 23 40 210 25 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 203 30 59 204 34 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 59 203 28 59 205 29 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 59 209 28 59 210 33 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 210 28 59 210 28 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 44 210 39 45 210 39 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 56 208 39 56 208 39 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 41 210 39 45 210 39 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 4 run fill 56 209 39 57 210 39 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 41 209 39 44 209 39 minecraft:mud_bricks
execute if score #zs room matches 4 run fill 40 210 -20 40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 210 -20 58 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 210 -19 58 210 -1 minecraft:air
execute if score #zs room matches 4 run fill 40 210 0 40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 210 0 58 210 19 minecraft:air
execute if score #zs room matches 4 run fill 40 210 20 40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 210 39 58 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 210 20 58 210 38 minecraft:air
execute if score #zs room matches 4 run fill 42 201 -19 48 201 -17 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 -16 44 201 -16 minecraft:podzol
execute if score #zs room matches 4 run fill 47 201 -16 48 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 -15 43 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 43 201 -14 43 201 -14 minecraft:podzol
execute if score #zs room matches 4 run fill 46 201 -14 47 201 -14 minecraft:podzol
execute if score #zs room matches 4 run fill 54 201 -6 58 201 0 minecraft:podzol
execute if score #zs room matches 4 run fill 53 201 -5 53 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill 44 201 -3 50 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 43 201 -2 43 201 0 minecraft:podzol
execute if score #zs room matches 4 run fill 51 201 -2 51 201 0 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 -1 42 201 3 minecraft:podzol
execute if score #zs room matches 4 run fill 44 201 -1 44 201 -1 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 -1 50 201 -1 minecraft:podzol
execute if score #zs room matches 4 run fill 52 201 -1 52 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 0 41 201 3 minecraft:podzol
execute if score #zs room matches 5 run fill 43 201 3 45 201 3 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 4 46 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 5 51 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 20 50 201 20 minecraft:podzol
execute if score #zs room matches 5 run fill 55 201 23 55 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill 56 201 24 56 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill 57 201 25 57 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill 58 201 26 58 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill 49 201 27 54 201 28 minecraft:podzol
execute if score #zs room matches 5 run fill 49 201 29 53 201 29 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 30 53 201 30 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 31 53 201 31 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 32 54 201 32 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 33 55 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill 55 201 34 58 201 34 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 -1 49 201 2 minecraft:dirt
execute if score #zs room matches 5 run fill 45 202 -1 49 202 2 minecraft:podzol
execute if score #zs room matches 5 run fill 44 201 0 44 201 2 minecraft:dirt
execute if score #zs room matches 5 run fill 44 202 0 44 202 2 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 0 50 201 1 minecraft:dirt
execute if score #zs room matches 5 run fill 50 202 0 50 202 1 minecraft:podzol
execute if score #zs room matches 5 run fill 43 201 1 43 201 2 minecraft:dirt
execute if score #zs room matches 5 run fill 43 202 1 43 202 2 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 1 51 201 1 minecraft:dirt
execute if score #zs room matches 5 run fill 51 202 1 51 202 1 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 3 49 201 3 minecraft:dirt
execute if score #zs room matches 5 run fill 46 202 3 49 202 3 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 4 51 201 4 minecraft:dirt
execute if score #zs room matches 5 run fill 47 202 4 51 202 4 minecraft:podzol
execute if score #zs room matches 5 run fill 49 201 21 49 201 21 minecraft:dirt
execute if score #zs room matches 5 run fill 49 202 21 49 202 21 minecraft:podzol
execute if score #zs room matches 5 run fill 56 201 27 58 201 33 minecraft:dirt
execute if score #zs room matches 5 run fill 56 202 27 58 202 33 minecraft:podzol
execute if score #zs room matches 5 run fill 55 201 28 55 201 32 minecraft:dirt
execute if score #zs room matches 5 run fill 55 202 28 55 202 32 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 29 54 201 31 minecraft:dirt
execute if score #zs room matches 5 run fill 54 202 29 54 202 31 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 21 48 201 21 minecraft:stone
execute if score #zs room matches 5 run fill 48 202 21 48 202 21 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 21 50 201 21 minecraft:stone
execute if score #zs room matches 5 run fill 50 202 21 50 202 21 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 22 54 202 23 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 47 203 22 54 203 23 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 24 53 202 25 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 48 203 24 53 203 25 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 26 47 202 26 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 47 203 26 47 203 26 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 26 53 202 26 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 51 203 26 53 203 26 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 24 47 202 25 minecraft:stone
execute if score #zs room matches 5 run fill 47 203 24 47 203 25 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 24 54 202 26 minecraft:stone
execute if score #zs room matches 5 run fill 54 203 24 54 203 26 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 26 50 202 26 minecraft:stone
execute if score #zs room matches 5 run fill 48 203 26 50 203 26 minecraft:podzol
execute if score #zs room matches 5 run fill 44 201 -15 44 206 -14 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 44 207 -15 44 207 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 -16 46 206 -15 minecraft:stone
execute if score #zs room matches 5 run fill 45 207 -16 46 207 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 -14 45 206 -14 minecraft:stone
execute if score #zs room matches 5 run fill 45 207 -14 45 207 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 -19 56 207 -19 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 54 208 -19 56 208 -19 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 -12 51 207 -11 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 50 208 -12 51 208 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 49 201 -11 49 207 -10 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 49 208 -11 49 208 -10 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 -10 50 207 -10 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 50 208 -10 50 208 -10 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 2 50 207 3 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 50 208 2 50 208 3 minecraft:podzol
execute if score #zs room matches 5 run fill 44 201 30 45 207 31 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 44 208 30 45 208 31 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 -19 53 207 -19 minecraft:stone
execute if score #zs room matches 5 run fill 51 208 -19 53 208 -19 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 2 51 207 3 minecraft:stone
execute if score #zs room matches 5 run fill 51 208 2 51 208 3 minecraft:podzol
execute if score #zs room matches 5 positioned 52 202 27 run function rlk:room/prop/sf_log_z
execute if score #zs room matches 5 positioned 46 201 22 run function rlk:room/prop/sf_log_z
execute if score #zs room matches 5 positioned 45 201 -9 run function rlk:room/prop/sf_mush_brown
execute if score #zs room matches 5 positioned 55 201 -11 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 5 positioned 45 201 20 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 5 positioned 41 201 19 run function rlk:room/prop/sf_bush
execute if score #zs room matches 5 positioned 51 201 17 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 5 positioned 56 201 7 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned 52 202 27 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned 49 201 37 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned 44 201 -4 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned 45 201 22 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned 57 201 19 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 53 202 -5 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 58 201 13 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 58 203 31 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 49 201 19 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned 43 201 12 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned 50 201 36 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 47 201 -10 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned 57 201 12 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 57 203 28 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 50 202 5 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 48 202 -17 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned 58 201 -9 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned 47 203 0 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 43 201 7 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 53 201 35 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 46 201 10 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 55 201 -9 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 49 204 24 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 48 201 38 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 50 202 -1 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned 43 201 -11 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned 52 201 12 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 54 201 34 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned 48 201 32 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 46 202 -18 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned 44 201 9 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 run setblock 44 208 -15 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 44 208 -14 minecraft:fern keep
execute if score #zs room matches 5 run setblock 44 209 30 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 44 209 31 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 45 208 -16 minecraft:fern keep
execute if score #zs room matches 5 run setblock 45 208 -15 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 45 209 31 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 46 208 -16 minecraft:fern keep
execute if score #zs room matches 5 run setblock 46 208 -15 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 49 209 -11 minecraft:fern keep
execute if score #zs room matches 5 run setblock 49 209 -10 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 50 209 -11 minecraft:fern keep
execute if score #zs room matches 5 run setblock 50 209 -10 minecraft:fern keep
execute if score #zs room matches 5 run setblock 50 209 3 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 51 209 -12 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 51 209 2 minecraft:fern keep
execute if score #zs room matches 5 run setblock 51 209 3 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 54 209 -19 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 55 209 -19 minecraft:fern keep
execute if score #zs room matches 5 run setblock 56 209 -19 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 6 positioned 46 201 15 run function rlk:room/prop/sf_tree_b
execute if score #zs room matches 6 positioned 47 201 35 run function rlk:room/prop/sf_tree_b
return 6
