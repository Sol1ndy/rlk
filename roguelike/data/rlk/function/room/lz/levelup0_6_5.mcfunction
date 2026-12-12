# 구역 건설 (levelup0_6, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 20 20 209 39 minecraft:moss_block
execute if score #zs room matches 1 run fill 21 201 20 39 209 20 minecraft:moss_block
execute if score #zs room matches 1 run fill 21 201 39 39 209 39 minecraft:moss_block
execute if score #zs room matches 1 run fill 21 201 21 39 208 38 minecraft:air
execute if score #zs room matches 1 run fill 21 209 21 39 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 40 200 20 59 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill 59 201 20 59 209 39 minecraft:moss_block
execute if score #zs room matches 2 run fill 40 201 20 58 209 20 minecraft:moss_block
execute if score #zs room matches 2 run fill 40 201 39 58 209 39 minecraft:moss_block
execute if score #zs room matches 3 run fill 40 201 21 58 208 38 minecraft:air
execute if score #zs room matches 3 run fill 40 209 21 58 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 29 200 36 32 200 38 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 25 200 33 28 200 34 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill 25 200 34 29 200 37 minecraft:moss_block
execute if score #zs room matches 3 run fill 52 200 28 55 200 31 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 36 200 21 39 200 22 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill 20 209 27 20 210 31 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 20 201 25 20 210 25 minecraft:jungle_log
execute if score #zs room matches 3 run fill 20 201 21 20 210 21 minecraft:jungle_log
execute if score #zs room matches 3 run fill 20 201 20 20 204 25 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 20 206 28 20 206 30 minecraft:mud_bricks
execute if score #zs room matches 3 run fill 26 210 20 30 210 20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 37 210 20 38 210 20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 25 208 20 29 210 20 minecraft:mud_bricks
execute if score #zs room matches 3 run fill 22 209 39 25 210 39 minecraft:mud_bricks
execute if score #zs room matches 3 run fill 30 209 39 31 210 39 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 3 run fill 22 201 39 24 201 39 minecraft:stone
execute if score #zs room matches 3 run fill 59 210 23 59 210 24 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 59 210 25 59 210 30 minecraft:mud_bricks
execute if score #zs room matches 3 run fill 59 209 28 59 210 30 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 59 206 24 59 207 27 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 59 201 21 59 204 23 minecraft:stone
execute if score #zs room matches 3 run fill 45 209 20 50 210 20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 44 201 20 44 210 20 minecraft:jungle_log
execute if score #zs room matches 3 run fill 47 205 20 51 206 20 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 46 201 20 47 201 20 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 51 209 20 53 210 20 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 3 run fill 48 201 20 48 210 20 minecraft:jungle_log
execute if score #zs room matches 3 run fill 49 201 39 49 210 39 minecraft:jungle_log
execute if score #zs room matches 3 run fill 51 210 39 56 210 39 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 50 209 39 50 210 39 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 21 210 20 39 210 20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 21 210 39 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 21 210 21 39 210 38 minecraft:air
execute if score #zs room matches 3 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 40 210 20 58 210 20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 40 210 39 58 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 40 210 21 58 210 38 minecraft:air
execute if score #zs room matches 3 run fill 34 201 25 34 201 27 minecraft:podzol
execute if score #zs room matches 3 run fill 35 201 26 35 201 32 minecraft:podzol
execute if score #zs room matches 3 run fill 57 201 27 58 201 37 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 28 33 201 28 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 29 26 201 30 minecraft:podzol
execute if score #zs room matches 4 run fill 27 201 30 34 201 30 minecraft:podzol
execute if score #zs room matches 4 run fill 56 201 33 56 201 37 minecraft:podzol
execute if score #zs room matches 4 run fill 34 201 28 34 201 29 minecraft:dirt
execute if score #zs room matches 4 run fill 34 202 28 34 202 29 minecraft:podzol
execute if score #zs room matches 4 run fill 27 201 29 33 201 29 minecraft:dirt
execute if score #zs room matches 4 run fill 27 202 29 33 202 29 minecraft:podzol
execute if score #zs room matches 4 run fill 38 201 38 42 207 38 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 38 208 38 42 208 38 minecraft:podzol
execute if score #zs room matches 4 run fill 47 186 26 55 199 31 minecraft:stone
execute if score #zs room matches 4 run fill 26 186 32 33 199 39 minecraft:stone
execute if score #zs room matches 5 run fill 48 186 27 54 186 30 minecraft:dirt
execute if score #zs room matches 5 run fill 48 187 27 54 188 30 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 48 189 27 54 201 30 minecraft:air
execute if score #zs room matches 6 run fill 27 186 33 32 186 38 minecraft:dirt
execute if score #zs room matches 6 run fill 27 187 33 32 188 38 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill 27 189 33 32 201 38 minecraft:air
execute if score #zs room matches 6 positioned 57 202 31 run function rlk:room/prop/sf_rock
execute if score #zs room matches 6 positioned 56 201 21 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 6 positioned 26 201 26 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 6 positioned 23 201 21 run function rlk:room/prop/sf_bush
execute if score #zs room matches 6 positioned 41 201 35 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 6 positioned 51 201 34 run function rlk:room/prop/sf_mush_brown
execute if score #zs room matches 6 positioned 53 201 33 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 6 positioned 45 201 28 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 6 positioned 33 201 23 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 6 positioned 56 201 26 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 6 positioned 28 201 23 run function rlk:room/prop/sf_rock
execute if score #zs room matches 6 positioned 50 201 36 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 37 201 37 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 21 201 33 run function rlk:room/prop/p_litter
execute if score #zs room matches 6 positioned 28 202 28 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned 58 201 24 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 positioned 52 201 30 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned 58 201 25 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 positioned 40 201 33 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 42 201 21 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 positioned 48 201 35 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 27 201 35 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 34 202 27 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 53 201 33 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 positioned 33 201 21 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 49 201 34 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned 57 202 32 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 positioned 50 201 36 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 52 201 37 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned 51 201 32 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 43 201 34 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 58 202 30 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 run setblock 38 209 38 minecraft:fern keep
execute if score #zs room matches 6 run setblock 39 209 38 minecraft:fern keep
execute if score #zs room matches 6 run setblock 40 209 38 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 41 209 38 minecraft:jungle_leaves[persistent=true] keep
return 7
