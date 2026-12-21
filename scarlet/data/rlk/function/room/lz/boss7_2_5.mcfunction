# 구역 건설 (boss7_2, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill 21 201 -20 39 209 -20 minecraft:moss_block
execute if score #zs room matches 1 run fill 21 201 -19 39 208 -1 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -19 39 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 0 20 209 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 21 201 19 39 209 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 21 201 0 39 208 18 minecraft:air
execute if score #zs room matches 2 run fill 21 209 0 39 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -20 59 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 -20 59 209 -1 minecraft:moss_block
execute if score #zs room matches 3 run fill 40 201 -20 58 209 -20 minecraft:moss_block
execute if score #zs room matches 3 run fill 40 201 -19 58 208 -1 minecraft:air
execute if score #zs room matches 3 run fill 40 209 -19 58 209 -1 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 0 59 200 19 minecraft:podzol
execute if score #zs room matches 4 run fill 59 201 0 59 209 19 minecraft:moss_block
execute if score #zs room matches 4 run fill 40 201 19 58 209 19 minecraft:moss_block
execute if score #zs room matches 4 run fill 40 201 0 58 208 18 minecraft:air
execute if score #zs room matches 4 run fill 40 209 0 58 209 18 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 44 200 0 48 200 3 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 50 200 -17 54 200 -14 minecraft:packed_mud
execute if score #zs room matches 5 run fill 23 200 -19 25 200 -16 minecraft:packed_mud
execute if score #zs room matches 5 run fill 53 200 1 54 200 2 minecraft:packed_mud
execute if score #zs room matches 5 run fill 47 200 12 51 200 15 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 45 200 -7 46 200 -6 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 55 200 10 57 200 11 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 29 200 10 32 200 11 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 51 200 11 54 200 12 minecraft:packed_mud
execute if score #zs room matches 5 run fill 20 207 -16 20 208 -13 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 20 202 -5 20 202 -5 minecraft:stone
execute if score #zs room matches 5 run fill 20 209 -11 20 210 -10 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 210 -14 20 210 -9 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 209 -20 23 210 -20 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill 26 201 -20 26 210 -20 minecraft:jungle_log
execute if score #zs room matches 5 run fill 27 203 -20 28 206 -20 minecraft:stone
execute if score #zs room matches 5 run fill 26 209 -20 30 210 -20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 209 7 20 210 10 minecraft:stone
execute if score #zs room matches 5 run fill 20 206 12 20 209 17 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 20 205 11 20 206 14 minecraft:stone
execute if score #zs room matches 5 run fill 20 202 5 20 203 6 minecraft:stone
execute if score #zs room matches 5 run fill 20 201 2 20 210 2 minecraft:jungle_log
execute if score #zs room matches 5 run fill 30 201 19 32 204 19 minecraft:stone
execute if score #zs room matches 5 run fill 30 207 19 34 207 19 minecraft:mud_bricks
execute if score #zs room matches 5 run fill 36 201 19 36 210 19 minecraft:jungle_log
execute if score #zs room matches 5 run fill 29 202 19 30 205 19 minecraft:stone
execute if score #zs room matches 5 run fill 59 209 -13 59 210 -12 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 204 -19 59 207 -14 minecraft:stone
execute if score #zs room matches 5 run fill 59 210 -18 59 210 -17 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 210 -15 59 210 -11 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 209 -11 59 210 -10 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 201 -6 59 210 -6 minecraft:jungle_log
execute if score #zs room matches 5 run fill 40 204 -20 45 205 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 41 209 -20 44 210 -20 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill 49 210 -20 51 210 -20 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill 53 210 -20 58 210 -20 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill 48 201 -20 48 210 -20 minecraft:jungle_log
execute if score #zs room matches 5 run fill 55 210 -20 59 210 -20 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 204 4 59 205 8 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 59 201 7 59 203 8 minecraft:mud_bricks
execute if score #zs room matches 5 run fill 59 203 1 59 203 2 minecraft:stone
execute if score #zs room matches 5 run fill 59 210 13 59 210 18 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 210 14 59 210 19 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 47 209 19 51 210 19 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill 55 210 19 59 210 19 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 52 210 19 57 210 19 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 56 201 19 57 202 19 minecraft:stone
execute if score #zs room matches 5 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -20 39 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -19 39 210 -1 minecraft:air
execute if score #zs room matches 5 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 19 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 0 39 210 18 minecraft:air
execute if score #zs room matches 5 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -20 58 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -19 58 210 -1 minecraft:air
execute if score #zs room matches 5 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 19 58 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 0 58 210 18 minecraft:air
execute if score #zs room matches 5 positioned 37 201 18 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 32 201 -8 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 33 201 -11 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 38 201 -17 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned 55 201 3 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned 43 201 -5 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned 23 201 4 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned 42 201 -2 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned 38 201 2 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned 46 201 -16 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned 36 201 3 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned 57 201 2 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned 42 201 -3 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 52 201 -14 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 49 201 -13 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned 56 201 -3 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 41 201 -19 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 43 201 3 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned 23 201 7 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 35 201 18 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 35 201 -15 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 46 201 1 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned 44 201 -17 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 21 201 5 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned 26 201 -19 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 54 201 13 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 56 201 -10 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned 28 201 10 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned 42 201 -11 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned 56 201 1 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 35 201 16 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned 39 201 4 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned 56 201 11 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 22 201 17 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 50 201 9 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 44 201 2 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned 31 201 -13 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned 52 201 -18 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 47 201 9 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned 23 201 9 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 44 201 -4 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 31 201 5 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 44 201 9 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 58 201 8 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 45 201 -1 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 26 201 12 run function rlk:room/prop/sf_fern
return 6
