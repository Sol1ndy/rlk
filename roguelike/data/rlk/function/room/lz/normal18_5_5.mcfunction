# 구역 건설 (normal18_5, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:moss_block
execute if score #zs room matches 1 run fill 1 201 20 19 209 20 minecraft:moss_block
execute if score #zs room matches 1 run fill 1 201 39 19 209 39 minecraft:moss_block
execute if score #zs room matches 1 run fill 1 201 21 19 208 38 minecraft:air
execute if score #zs room matches 1 run fill 1 209 21 19 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 0 20 209 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 21 201 0 39 209 0 minecraft:moss_block
execute if score #zs room matches 2 run fill 21 201 1 39 208 19 minecraft:air
execute if score #zs room matches 2 run fill 21 209 1 39 209 19 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 3 run fill 39 201 20 39 209 39 minecraft:moss_block
execute if score #zs room matches 3 run fill 20 201 39 38 209 39 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 201 20 38 208 38 minecraft:air
execute if score #zs room matches 4 run fill 20 209 20 38 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 0 59 200 19 minecraft:podzol
execute if score #zs room matches 4 run fill 59 201 0 59 209 19 minecraft:moss_block
execute if score #zs room matches 4 run fill 40 201 0 58 209 0 minecraft:moss_block
execute if score #zs room matches 5 run fill 40 201 19 58 209 19 minecraft:moss_block
execute if score #zs room matches 5 run fill 40 201 1 58 208 18 minecraft:air
execute if score #zs room matches 5 run fill 40 209 1 58 209 18 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 15 200 23 19 200 25 minecraft:moss_block
execute if score #zs room matches 5 run fill 30 200 26 32 200 28 minecraft:packed_mud
execute if score #zs room matches 5 run fill 41 200 13 42 200 16 minecraft:moss_block
execute if score #zs room matches 5 run fill 36 200 26 38 200 28 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 30 200 29 31 200 30 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 202 35 0 205 35 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 0 206 36 0 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 0 206 26 0 208 27 minecraft:stone
execute if score #zs room matches 5 run fill 14 210 20 15 210 20 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 3 209 20 7 210 20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 2 210 20 4 210 20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 12 209 39 13 210 39 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill 5 201 39 5 210 39 minecraft:jungle_log
execute if score #zs room matches 5 run fill 9 209 39 10 210 39 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 208 39 2 210 39 minecraft:stone
execute if score #zs room matches 5 run fill 3 210 39 7 210 39 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 201 13 20 210 13 minecraft:jungle_log
execute if score #zs room matches 5 run fill 20 201 0 20 210 0 minecraft:jungle_log
execute if score #zs room matches 5 run fill 20 201 13 20 201 16 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 20 210 0 25 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 26 201 0 26 210 0 minecraft:jungle_log
execute if score #zs room matches 5 run fill 22 201 0 22 210 0 minecraft:jungle_log
execute if score #zs room matches 5 run fill 23 210 0 26 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 29 201 0 34 204 0 minecraft:stone
execute if score #zs room matches 5 run fill 39 201 28 39 210 28 minecraft:jungle_log
execute if score #zs room matches 5 run fill 39 210 22 39 210 26 minecraft:mud_bricks
execute if score #zs room matches 5 run fill 39 209 29 39 210 32 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 29 209 39 31 210 39 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 209 39 22 210 39 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 34 210 39 39 210 39 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 21 209 39 26 210 39 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill 25 201 39 25 210 39 minecraft:jungle_log
execute if score #zs room matches 5 run fill 36 210 39 39 210 39 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 201 16 59 210 16 minecraft:jungle_log
execute if score #zs room matches 5 run fill 59 210 11 59 210 14 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 209 14 59 210 14 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 210 18 59 210 18 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 209 14 59 210 17 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 43 201 0 43 210 0 minecraft:jungle_log
execute if score #zs room matches 6 run fill 54 202 0 54 203 0 minecraft:mud_bricks
execute if score #zs room matches 6 run fill 50 202 0 55 202 0 minecraft:mud_bricks
execute if score #zs room matches 6 run fill 43 201 0 43 210 0 minecraft:jungle_log
execute if score #zs room matches 6 run fill 41 201 0 41 210 0 minecraft:jungle_log
execute if score #zs room matches 6 run fill 43 201 0 43 201 0 minecraft:stone
execute if score #zs room matches 6 run fill 52 209 19 56 210 19 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill 48 201 19 48 210 19 minecraft:jungle_log
execute if score #zs room matches 6 run fill 46 205 19 46 205 19 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 42 209 19 45 210 19 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 1 210 20 19 210 20 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 1 210 39 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 1 210 21 19 210 38 minecraft:air
execute if score #zs room matches 6 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 21 210 0 39 210 0 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 21 210 1 39 210 19 minecraft:air
execute if score #zs room matches 6 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 20 210 39 38 210 39 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 20 210 20 38 210 38 minecraft:air
execute if score #zs room matches 6 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 210 0 58 210 0 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 210 19 58 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 210 1 58 210 18 minecraft:air
execute if score #zs room matches 6 run fill 38 201 1 42 201 3 minecraft:podzol
execute if score #zs room matches 6 run fill 39 201 4 42 201 4 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 11 37 201 12 minecraft:podzol
execute if score #zs room matches 6 run fill 38 201 12 39 201 12 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 13 22 201 13 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 13 35 201 14 minecraft:podzol
execute if score #zs room matches 6 run fill 39 201 13 39 201 18 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 14 24 201 15 minecraft:podzol
execute if score #zs room matches 6 run fill 40 201 14 40 201 16 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 15 25 201 18 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 15 34 201 15 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 16 33 201 16 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 17 27 201 18 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 17 33 201 18 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 18 29 201 19 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 18 38 201 18 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 19 37 201 19 minecraft:podzol
execute if score #zs room matches 6 run fill 20 201 20 23 201 27 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 20 27 201 26 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 21 10 201 27 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 22 5 201 31 minecraft:podzol
execute if score #zs room matches 6 run fill 11 201 22 11 201 26 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 23 4 201 30 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 24 26 201 27 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 27 3 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 28 9 201 28 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 28 24 201 28 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 29 6 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 29 9 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 33 31 201 35 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 13 38 201 17 minecraft:dirt
execute if score #zs room matches 6 run fill 36 202 13 38 202 17 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 15 35 201 17 minecraft:dirt
execute if score #zs room matches 6 run fill 35 202 15 35 202 17 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 16 24 201 23 minecraft:dirt
execute if score #zs room matches 6 run fill 24 202 16 24 202 23 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 16 34 201 17 minecraft:dirt
execute if score #zs room matches 6 run fill 34 202 16 34 202 17 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 18 23 201 19 minecraft:dirt
execute if score #zs room matches 6 run fill 21 202 18 23 202 19 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 19 27 201 19 minecraft:dirt
execute if score #zs room matches 6 run fill 25 202 19 27 202 19 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 20 26 201 23 minecraft:dirt
execute if score #zs room matches 6 run fill 25 202 20 26 202 23 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 34 32 201 34 minecraft:dirt
execute if score #zs room matches 6 run fill 32 202 34 32 202 34 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 33 32 201 33 minecraft:stone
execute if score #zs room matches 6 run fill 32 202 33 32 202 33 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 35 32 201 35 minecraft:stone
execute if score #zs room matches 6 run fill 32 202 35 32 202 35 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 31 38 202 33 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 33 203 31 38 203 33 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 34 35 202 35 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 33 203 34 35 203 35 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 34 38 202 35 minecraft:stone
execute if score #zs room matches 6 run fill 36 203 34 38 203 35 minecraft:podzol
execute if score #zs room matches 6 run fill 42 201 11 43 205 12 minecraft:stone
execute if score #zs room matches 6 run fill 42 206 11 43 206 12 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 14 23 207 17 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 21 208 14 23 208 17 minecraft:podzol
execute if score #zs room matches 6 run fill 7 201 29 8 207 29 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 7 208 29 8 208 29 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 30 8 207 30 minecraft:stone
execute if score #zs room matches 6 run fill 6 208 30 8 208 30 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 31 7 207 31 minecraft:stone
execute if score #zs room matches 6 run fill 6 208 31 7 208 31 minecraft:podzol
execute if score #zs room matches 6 run fill 44 186 2 49 199 7 minecraft:stone
execute if score #zs room matches 7 run fill 19 186 30 26 199 39 minecraft:stone
execute if score #zs room matches 8 run fill 45 186 3 48 186 6 minecraft:dirt
execute if score #zs room matches 8 run fill 45 187 3 48 188 6 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 8 run fill 45 189 3 48 201 6 minecraft:air
execute if score #zs room matches 8 run fill 20 186 31 25 186 38 minecraft:dirt
execute if score #zs room matches 8 run fill 20 187 31 25 188 38 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 8 run fill 20 189 31 25 201 38 minecraft:air
execute if score #zs room matches 9 positioned 30 201 24 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 9 positioned 25 202 24 run function rlk:room/prop/sf_rock
execute if score #zs room matches 9 positioned 38 201 8 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 9 positioned 24 201 9 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 9 positioned 16 201 32 run function rlk:room/prop/sf_rock
execute if score #zs room matches 9 positioned 14 201 23 run function rlk:room/prop/sf_bush
execute if score #zs room matches 9 positioned 51 201 1 run function rlk:room/prop/sf_log_z
execute if score #zs room matches 9 positioned 36 201 4 run function rlk:room/prop/sf_bush
execute if score #zs room matches 9 positioned 52 201 11 run function rlk:room/prop/sf_rock
execute if score #zs room matches 9 positioned 48 201 13 run function rlk:room/prop/sf_mush_brown
execute if score #zs room matches 9 positioned 36 204 33 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 9 positioned 30 201 18 run function rlk:room/prop/sf_rock
execute if score #zs room matches 9 positioned 55 201 16 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 9 positioned 30 201 27 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 9 positioned 12 201 29 run function rlk:room/prop/sf_rock
execute if score #zs room matches 9 positioned 34 201 24 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 9 positioned 13 201 36 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 9 positioned 8 202 24 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 9 positioned 41 201 7 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 9 positioned 35 203 16 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 9 positioned 5 202 23 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 9 positioned 29 201 38 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 9 positioned 42 201 16 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 9 positioned 13 201 28 run function rlk:room/prop/sf_flower
execute if score #zs room matches 9 positioned 33 201 6 run function rlk:room/prop/sf_flower
execute if score #zs room matches 9 positioned 3 201 25 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 31 201 23 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 58 201 8 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 28 201 36 run function rlk:room/prop/sf_flower
execute if score #zs room matches 9 positioned 37 201 10 run function rlk:room/prop/sf_moss
execute if score #zs room matches 9 positioned 23 202 25 run function rlk:room/prop/sf_flower
execute if score #zs room matches 9 positioned 29 201 5 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 11 202 22 run function rlk:room/prop/sf_moss
execute if score #zs room matches 9 positioned 44 201 18 run function rlk:room/prop/sf_moss
execute if score #zs room matches 9 positioned 52 201 16 run function rlk:room/prop/sf_moss
execute if score #zs room matches 9 positioned 34 201 1 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 6 202 22 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 36 201 8 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 52 201 17 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 35 201 26 run function rlk:room/prop/sf_moss
execute if score #zs room matches 9 positioned 25 201 4 run function rlk:room/prop/sf_flower
execute if score #zs room matches 9 positioned 33 201 3 run function rlk:room/prop/p_litter
execute if score #zs room matches 9 positioned 23 202 27 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 28 202 19 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 51 201 3 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 58 201 6 run function rlk:room/prop/p_litter
execute if score #zs room matches 9 positioned 24 202 28 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 27 201 34 run function rlk:room/prop/sf_flower
execute if score #zs room matches 9 positioned 13 201 21 run function rlk:room/prop/sf_moss
execute if score #zs room matches 9 positioned 26 201 1 run function rlk:room/prop/sf_moss
execute if score #zs room matches 9 positioned 25 202 26 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 37 203 13 run function rlk:room/prop/sf_moss
execute if score #zs room matches 9 positioned 19 201 23 run function rlk:room/prop/sf_flower
execute if score #zs room matches 9 positioned 11 202 24 run function rlk:room/prop/sf_moss
execute if score #zs room matches 9 positioned 22 201 29 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 52 201 11 run function rlk:room/prop/sf_flower
execute if score #zs room matches 9 positioned 55 201 12 run function rlk:room/prop/sf_moss
execute if score #zs room matches 9 positioned 32 201 26 run function rlk:room/prop/sf_moss
execute if score #zs room matches 9 positioned 48 201 18 run function rlk:room/prop/p_litter
execute if score #zs room matches 9 positioned 28 202 18 run function rlk:room/prop/p_litter
execute if score #zs room matches 9 positioned 39 201 19 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned 30 201 4 run function rlk:room/prop/sf_flower
execute if score #zs room matches 9 positioned 28 201 29 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 run setblock 6 209 30 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 6 209 31 minecraft:fern keep
execute if score #zs room matches 9 run setblock 7 209 29 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 7 209 30 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 7 209 31 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 8 209 30 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 21 209 15 minecraft:fern keep
execute if score #zs room matches 9 run setblock 21 209 16 minecraft:fern keep
execute if score #zs room matches 9 run setblock 22 209 14 minecraft:fern keep
execute if score #zs room matches 9 run setblock 23 209 15 minecraft:fern keep
execute if score #zs room matches 9 run setblock 23 209 16 minecraft:fern keep
execute if score #zs room matches 9 run setblock 23 209 17 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 42 207 11 minecraft:fern keep
execute if score #zs room matches 9 run setblock 42 207 12 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 43 207 11 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 10 positioned 54 201 6 run function rlk:room/prop/sf_giant
execute if score #zs room matches 10 positioned 51 201 8 run function rlk:room/prop/sf_tree
execute if score #zs room matches 10 positioned 3 201 36 run function rlk:room/prop/sf_tree
execute if score #zs room matches 10 positioned 53 201 8 run function rlk:room/prop/sf_moss
execute if score #zs room matches 10 positioned 52 201 7 run function rlk:room/prop/sf_moss
return 10
