# 구역 건설 (normal5_3, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:moss_block
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:moss_block
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:moss_block
execute if score #zs room matches 1 run fill 1 201 1 18 208 19 minecraft:air
execute if score #zs room matches 1 run fill 1 209 1 18 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 20 0 209 39 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 201 20 19 209 39 minecraft:moss_block
execute if score #zs room matches 2 run fill 1 201 39 18 209 39 minecraft:moss_block
execute if score #zs room matches 2 run fill 1 201 20 18 208 38 minecraft:air
execute if score #zs room matches 3 run fill 1 209 20 18 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 6 200 24 7 200 25 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 6 200 30 9 200 32 minecraft:packed_mud
execute if score #zs room matches 3 run fill 0 209 8 0 210 8 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 201 6 0 203 7 minecraft:stone
execute if score #zs room matches 3 run fill 0 209 1 0 210 3 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 209 4 0 210 8 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 201 9 0 210 9 minecraft:jungle_log
execute if score #zs room matches 3 run fill 0 209 16 0 210 17 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 210 1 19 210 4 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 209 18 19 210 18 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 204 14 19 206 14 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 19 209 6 19 209 8 minecraft:mud_bricks
execute if score #zs room matches 3 run fill 19 201 7 19 210 7 minecraft:jungle_log
execute if score #zs room matches 3 run fill 3 201 0 3 210 0 minecraft:jungle_log
execute if score #zs room matches 3 run fill 6 209 0 10 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 4 209 0 8 210 0 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 205 24 0 206 28 minecraft:mud_bricks
execute if score #zs room matches 3 run fill 0 201 20 0 201 24 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 32 0 204 36 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 35 0 210 35 minecraft:jungle_log
execute if score #zs room matches 3 run fill 19 209 34 19 210 39 minecraft:stone
execute if score #zs room matches 3 run fill 19 201 36 19 210 36 minecraft:jungle_log
execute if score #zs room matches 3 run fill 19 209 29 19 210 29 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 205 25 19 208 27 minecraft:stone
execute if score #zs room matches 3 run fill 19 209 31 19 210 34 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 3 run fill 4 209 39 4 210 39 minecraft:stone
execute if score #zs room matches 3 run fill 13 210 39 15 210 39 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 9 201 39 13 204 39 minecraft:mud_bricks
execute if score #zs room matches 3 run fill 1 209 39 4 210 39 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 3 run fill 14 201 39 14 210 39 minecraft:jungle_log
execute if score #zs room matches 3 run fill 11 201 39 13 204 39 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 1 18 210 19 minecraft:air
execute if score #zs room matches 3 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 39 18 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 20 18 210 38 minecraft:air
execute if score #zs room matches 3 run fill 1 201 3 3 201 4 minecraft:podzol
execute if score #zs room matches 3 run fill 1 201 5 2 201 13 minecraft:podzol
execute if score #zs room matches 3 run fill 13 201 12 13 201 15 minecraft:podzol
execute if score #zs room matches 3 run fill 3 201 13 3 201 13 minecraft:podzol
execute if score #zs room matches 3 run fill 12 201 13 12 201 15 minecraft:podzol
execute if score #zs room matches 3 run fill 11 201 15 11 201 15 minecraft:podzol
execute if score #zs room matches 3 run fill 15 201 16 18 201 20 minecraft:podzol
execute if score #zs room matches 3 run fill 15 201 21 15 201 24 minecraft:podzol
execute if score #zs room matches 3 run fill 14 201 25 14 201 26 minecraft:podzol
execute if score #zs room matches 3 run fill 15 201 27 15 201 27 minecraft:podzol
execute if score #zs room matches 3 run fill 16 201 28 18 201 28 minecraft:podzol
execute if score #zs room matches 3 run fill 16 201 21 16 201 24 minecraft:dirt
execute if score #zs room matches 3 run fill 16 202 21 16 202 24 minecraft:podzol
execute if score #zs room matches 3 run fill 15 201 25 15 201 26 minecraft:dirt
execute if score #zs room matches 3 run fill 15 202 25 15 202 26 minecraft:podzol
execute if score #zs room matches 3 run fill 16 201 26 16 201 27 minecraft:dirt
execute if score #zs room matches 3 run fill 16 202 26 16 202 27 minecraft:podzol
execute if score #zs room matches 3 run fill 17 201 27 18 201 27 minecraft:dirt
execute if score #zs room matches 3 run fill 17 202 27 18 202 27 minecraft:podzol
execute if score #zs room matches 3 run fill 16 201 25 16 202 25 minecraft:dirt
execute if score #zs room matches 3 run fill 16 203 25 16 203 25 minecraft:podzol
execute if score #zs room matches 3 run fill 17 201 26 18 202 26 minecraft:dirt
execute if score #zs room matches 3 run fill 17 203 26 18 203 26 minecraft:podzol
execute if score #zs room matches 3 run fill 1 201 20 1 206 21 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 1 207 20 1 207 21 minecraft:podzol
execute if score #zs room matches 3 run fill 1 201 17 1 206 19 minecraft:stone
execute if score #zs room matches 3 run fill 1 207 17 1 207 19 minecraft:podzol
execute if score #zs room matches 3 run fill 1 201 22 1 206 22 minecraft:stone
execute if score #zs room matches 3 run fill 1 207 22 1 207 22 minecraft:podzol
execute if score #zs room matches 3 run fill 18 201 21 18 207 23 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 18 208 21 18 208 23 minecraft:podzol
execute if score #zs room matches 3 run fill 17 201 22 17 207 25 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 17 208 22 17 208 25 minecraft:podzol
execute if score #zs room matches 3 run fill 17 201 21 17 207 21 minecraft:stone
execute if score #zs room matches 3 run fill 17 208 21 17 208 21 minecraft:podzol
execute if score #zs room matches 3 run fill 18 201 24 18 207 25 minecraft:stone
execute if score #zs room matches 3 run fill 18 208 24 18 208 25 minecraft:podzol
execute if score #zs room matches 3 run fill 4 186 6 11 199 11 minecraft:stone
execute if score #zs room matches 4 run fill 0 186 31 12 199 35 minecraft:stone
execute if score #zs room matches 5 run fill 14 186 31 19 199 35 minecraft:stone
execute if score #zs room matches 5 run fill 5 186 7 10 186 10 minecraft:dirt
execute if score #zs room matches 5 run fill 5 187 7 10 188 10 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 5 189 7 10 201 10 minecraft:air
execute if score #zs room matches 6 run fill 1 186 32 11 186 34 minecraft:dirt
execute if score #zs room matches 6 run fill 1 187 32 11 188 34 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill 1 189 32 11 201 34 minecraft:air
execute if score #zs room matches 6 run fill 15 186 32 18 186 34 minecraft:dirt
execute if score #zs room matches 6 run fill 15 187 32 18 188 34 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill 15 189 32 18 201 34 minecraft:air
execute if score #zs room matches 6 positioned 14 201 30 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 6 positioned 4 201 13 run function rlk:room/prop/sf_bush
execute if score #zs room matches 6 positioned 4 201 25 run function rlk:room/prop/sf_mush_brown
execute if score #zs room matches 6 positioned 8 201 13 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 6 positioned 5 201 30 run function rlk:room/prop/sf_rock
execute if score #zs room matches 6 positioned 13 201 6 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 6 positioned 11 201 38 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 6 positioned 11 201 26 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 6 positioned 9 201 35 run function rlk:room/prop/sf_rock
execute if score #zs room matches 6 positioned 8 201 25 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 6 positioned 3 201 29 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 6 positioned 4 201 17 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 18 201 14 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 14 201 31 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 positioned 17 201 31 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 positioned 5 201 8 run function rlk:room/prop/p_litter
execute if score #zs room matches 6 positioned 15 201 10 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned 14 201 28 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned 11 201 37 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 2 201 32 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 positioned 15 202 21 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 14 201 29 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 2 201 36 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 positioned 10 201 1 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 14 201 33 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 6 201 2 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 17 201 32 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 positioned 7 201 25 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 7 201 9 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 2 201 38 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned 12 201 38 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 10 201 33 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 run setblock 1 208 19 minecraft:fern keep
execute if score #zs room matches 6 run setblock 1 208 20 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 1 208 21 minecraft:fern keep
execute if score #zs room matches 6 run setblock 17 209 23 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 17 209 24 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 17 209 25 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 18 209 21 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 18 209 22 minecraft:fern keep
execute if score #zs room matches 6 run setblock 18 209 23 minecraft:fern keep
execute if score #zs room matches 6 run setblock 18 209 24 minecraft:fern keep
execute if score #zs room matches 7 positioned 10 201 29 run function rlk:room/prop/sf_tree
return 7
