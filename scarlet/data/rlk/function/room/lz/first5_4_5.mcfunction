# 구역 건설 (first5_4, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:moss_block
execute if score #zs room matches 1 run fill 1 201 20 19 209 20 minecraft:moss_block
execute if score #zs room matches 1 run fill 1 201 39 19 209 39 minecraft:moss_block
execute if score #zs room matches 1 run fill 1 201 21 19 208 38 minecraft:air
execute if score #zs room matches 1 run fill 1 209 21 19 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill 39 201 20 39 209 39 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 201 20 38 209 20 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 201 21 38 208 39 minecraft:air
execute if score #zs room matches 2 run fill 20 209 21 38 209 39 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 40 39 200 59 minecraft:podzol
execute if score #zs room matches 3 run fill 20 201 40 20 209 59 minecraft:moss_block
execute if score #zs room matches 3 run fill 39 201 40 39 209 59 minecraft:moss_block
execute if score #zs room matches 3 run fill 21 201 59 38 209 59 minecraft:moss_block
execute if score #zs room matches 4 run fill 21 201 40 38 208 58 minecraft:air
execute if score #zs room matches 4 run fill 21 209 40 38 209 58 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 35 200 54 36 200 55 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 20 200 37 22 200 39 minecraft:packed_mud
execute if score #zs room matches 4 run fill 24 200 42 26 200 43 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 30 200 45 31 200 46 minecraft:moss_block
execute if score #zs room matches 4 run fill 31 200 29 34 200 30 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 202 24 0 202 29 minecraft:stone
execute if score #zs room matches 4 run fill 0 208 20 0 209 24 minecraft:stone
execute if score #zs room matches 4 run fill 0 210 31 0 210 36 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 207 29 0 210 34 minecraft:stone
execute if score #zs room matches 4 run fill 7 204 20 9 205 20 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 8 205 20 13 207 20 minecraft:mud_bricks
execute if score #zs room matches 4 run fill 16 210 20 19 210 20 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 4 run fill 2 209 20 6 210 20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 6 201 20 6 210 20 minecraft:jungle_log
execute if score #zs room matches 4 run fill 2 209 20 6 210 20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 10 203 39 12 204 39 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 17 201 39 17 210 39 minecraft:jungle_log
execute if score #zs room matches 4 run fill 3 201 39 4 201 39 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 10 210 39 15 210 39 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 4 208 39 9 210 39 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 39 207 20 39 210 21 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 39 201 23 39 210 23 minecraft:jungle_log
execute if score #zs room matches 4 run fill 39 210 28 39 210 32 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 207 23 39 210 23 minecraft:stone
execute if score #zs room matches 4 run fill 39 206 24 39 207 25 minecraft:mud_bricks
execute if score #zs room matches 4 run fill 39 205 23 39 206 23 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 24 203 20 27 206 20 minecraft:mud_bricks
execute if score #zs room matches 4 run fill 28 209 20 33 210 20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 21 205 20 22 208 20 minecraft:stone
execute if score #zs room matches 4 run fill 30 206 20 35 206 20 minecraft:mud_bricks
execute if score #zs room matches 4 run fill 20 201 46 20 210 46 minecraft:jungle_log
execute if score #zs room matches 4 run fill 20 201 51 20 210 51 minecraft:jungle_log
execute if score #zs room matches 4 run fill 20 210 43 20 210 45 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 210 40 20 210 40 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 209 52 20 210 52 minecraft:stone
execute if score #zs room matches 4 run fill 20 210 41 20 210 46 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 201 45 39 203 49 minecraft:stone
execute if score #zs room matches 4 run fill 39 210 46 39 210 50 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 202 53 39 205 58 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 39 207 40 39 210 45 minecraft:stone
execute if score #zs room matches 4 run fill 32 209 59 32 210 59 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 26 201 59 26 210 59 minecraft:jungle_log
execute if score #zs room matches 4 run fill 27 209 59 30 210 59 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 4 run fill 33 204 59 37 206 59 minecraft:stone
execute if score #zs room matches 4 run fill 23 202 59 23 203 59 minecraft:stone
execute if score #zs room matches 4 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 20 19 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 39 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 21 19 210 38 minecraft:air
execute if score #zs room matches 4 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 20 38 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 21 38 210 39 minecraft:air
execute if score #zs room matches 5 run fill 20 210 40 20 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 39 210 40 39 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 59 38 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 40 38 210 58 minecraft:air
execute if score #zs room matches 5 run fill 1 201 22 5 201 23 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 23 6 201 24 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 24 7 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 24 38 201 24 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 25 8 201 29 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 25 37 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 26 21 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 26 35 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 27 6 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 27 18 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 27 22 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 27 38 201 32 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 28 17 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 29 16 201 31 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 33 21 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 34 21 201 34 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 43 23 201 43 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 53 31 201 55 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 54 29 201 58 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 55 28 201 58 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 56 31 201 57 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 58 27 201 58 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 58 38 201 58 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 24 5 201 26 minecraft:dirt
execute if score #zs room matches 5 run fill 1 202 24 5 202 26 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 25 6 201 26 minecraft:dirt
execute if score #zs room matches 5 run fill 6 202 25 6 202 26 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 25 38 201 26 minecraft:dirt
execute if score #zs room matches 5 run fill 38 202 25 38 202 26 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 28 21 201 32 minecraft:dirt
execute if score #zs room matches 5 run fill 18 202 28 21 202 32 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 44 22 201 44 minecraft:dirt
execute if score #zs room matches 5 run fill 21 202 44 22 202 44 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 56 30 201 58 minecraft:dirt
execute if score #zs room matches 5 run fill 30 202 56 30 202 58 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 58 31 201 58 minecraft:dirt
execute if score #zs room matches 5 run fill 31 202 58 31 202 58 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 44 23 201 44 minecraft:stone
execute if score #zs room matches 5 run fill 23 202 44 23 202 44 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 45 25 202 48 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 24 203 45 25 203 48 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 48 23 202 48 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 21 203 48 23 203 48 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 45 23 202 47 minecraft:stone
execute if score #zs room matches 5 run fill 21 203 45 23 203 47 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 51 25 206 52 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 24 207 51 25 207 52 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 53 24 206 53 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 24 207 53 24 207 53 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 52 23 206 53 minecraft:stone
execute if score #zs room matches 5 run fill 23 207 52 23 207 53 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 24 10 207 26 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 10 208 24 10 208 26 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 25 9 207 25 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 9 208 25 9 208 25 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 25 11 207 25 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 11 208 25 11 208 25 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 27 14 207 28 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 13 208 27 14 208 28 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 38 15 207 38 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 15 208 38 15 208 38 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 41 38 207 41 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 38 208 41 38 208 41 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 44 38 207 46 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 38 208 44 38 208 46 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 38 14 207 38 minecraft:stone
execute if score #zs room matches 5 run fill 10 208 38 14 208 38 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 42 38 207 43 minecraft:stone
execute if score #zs room matches 5 run fill 38 208 42 38 208 43 minecraft:podzol
execute if score #zs room matches 5 positioned 28 201 37 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 5 positioned 26 201 41 run function rlk:room/prop/sf_rock
execute if score #zs room matches 5 positioned 31 201 46 run function rlk:room/prop/sf_bush
execute if score #zs room matches 5 positioned 6 201 32 run function rlk:room/prop/sf_log_z
execute if score #zs room matches 5 positioned 36 201 54 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 5 positioned 4 201 30 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 5 positioned 31 201 50 run function rlk:room/prop/sf_bush
execute if score #zs room matches 5 positioned 21 201 24 run function rlk:room/prop/sf_rock
execute if score #zs room matches 5 positioned 35 201 56 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 5 positioned 18 201 35 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 5 positioned 34 201 34 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned 16 201 27 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 27 201 45 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 24 201 39 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 32 201 51 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned 25 201 49 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 29 201 29 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 22 201 37 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned 31 201 42 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 8 201 33 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 33 201 41 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned 32 201 39 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 11 201 22 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 29 201 36 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned 31 201 37 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 23 201 36 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 33 201 23 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 24 204 46 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned 28 201 39 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 32 201 27 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 37 201 41 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 22 202 43 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned 30 201 46 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 32 201 40 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned 32 201 22 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 3 202 22 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 24 201 27 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned 37 201 21 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned 28 201 39 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned 34 201 55 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned 7 201 28 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 28 201 48 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 17 201 24 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 run setblock 9 209 25 minecraft:fern keep
execute if score #zs room matches 5 run setblock 10 209 25 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 10 209 38 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 11 209 25 minecraft:fern keep
execute if score #zs room matches 5 run setblock 12 209 38 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 13 209 38 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 14 209 27 minecraft:fern keep
execute if score #zs room matches 5 run setblock 14 209 38 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 15 209 38 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 23 208 52 minecraft:fern keep
execute if score #zs room matches 5 run setblock 23 208 53 minecraft:fern keep
execute if score #zs room matches 5 run setblock 25 208 51 minecraft:fern keep
execute if score #zs room matches 5 run setblock 38 209 42 minecraft:fern keep
execute if score #zs room matches 5 run setblock 38 209 44 minecraft:jungle_leaves[persistent=true] keep
return 6
