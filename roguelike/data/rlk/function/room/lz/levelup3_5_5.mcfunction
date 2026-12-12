# 구역 건설 (levelup3_5, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 0 -41 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 0 -60 209 19 minecraft:moss_block
execute if score #zs room matches 1 run fill -41 201 0 -41 209 19 minecraft:moss_block
execute if score #zs room matches 1 run fill -59 201 0 -42 209 0 minecraft:moss_block
execute if score #zs room matches 1 run fill -59 201 1 -42 208 19 minecraft:air
execute if score #zs room matches 1 run fill -59 209 1 -42 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 20 -41 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill -60 201 20 -60 209 39 minecraft:moss_block
execute if score #zs room matches 2 run fill -41 201 20 -41 209 39 minecraft:moss_block
execute if score #zs room matches 2 run fill -59 201 39 -42 209 39 minecraft:moss_block
execute if score #zs room matches 3 run fill -59 201 20 -42 208 38 minecraft:air
execute if score #zs room matches 3 run fill -59 209 20 -42 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -58 200 29 -55 200 30 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -46 200 34 -45 200 36 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -48 200 31 -45 200 34 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -49 200 24 -46 200 27 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -60 210 16 -60 210 19 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -60 201 2 -60 210 2 minecraft:jungle_log
execute if score #zs room matches 3 run fill -60 209 5 -60 210 5 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 3 run fill -60 203 8 -60 205 13 minecraft:mud_bricks
execute if score #zs room matches 3 run fill -60 206 3 -60 208 3 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -60 210 9 -60 210 13 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -41 201 4 -41 210 4 minecraft:jungle_log
execute if score #zs room matches 3 run fill -41 201 17 -41 202 17 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -41 210 0 -41 210 1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -57 210 0 -56 210 0 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 3 run fill -59 209 0 -56 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -51 207 0 -51 208 0 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -41 210 0 -41 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -51 206 0 -48 208 0 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -60 209 24 -60 210 29 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -60 209 31 -60 210 34 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -60 203 32 -60 204 35 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -60 209 33 -60 210 36 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -60 210 23 -60 210 27 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 3 run fill -41 210 22 -41 210 22 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -41 210 39 -41 210 39 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 3 run fill -41 210 30 -41 210 30 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -41 209 20 -41 210 23 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -41 201 34 -41 210 34 minecraft:jungle_log
execute if score #zs room matches 3 run fill -41 210 23 -41 210 26 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -50 210 39 -50 210 39 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -52 201 39 -52 210 39 minecraft:jungle_log
execute if score #zs room matches 3 run fill -51 209 39 -46 210 39 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -46 203 39 -41 204 39 minecraft:stone
execute if score #zs room matches 3 run fill -53 209 39 -49 210 39 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -57 209 39 -55 210 39 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 3 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -41 210 0 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 0 -42 210 0 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 1 -42 210 19 minecraft:air
execute if score #zs room matches 3 run fill -60 210 20 -60 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -41 210 20 -41 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 39 -42 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 20 -42 210 38 minecraft:air
execute if score #zs room matches 3 run fill -57 201 4 -57 201 9 minecraft:podzol
execute if score #zs room matches 3 run fill -58 201 5 -58 201 9 minecraft:podzol
execute if score #zs room matches 3 run fill -56 201 6 -50 201 9 minecraft:podzol
execute if score #zs room matches 3 run fill -59 201 8 -59 201 8 minecraft:podzol
execute if score #zs room matches 3 run fill -49 201 8 -49 201 8 minecraft:podzol
execute if score #zs room matches 3 run fill -57 201 32 -56 201 34 minecraft:podzol
execute if score #zs room matches 3 run fill -58 201 33 -58 201 36 minecraft:podzol
execute if score #zs room matches 3 run fill -59 201 34 -59 201 38 minecraft:podzol
execute if score #zs room matches 3 run fill -55 201 34 -49 201 34 minecraft:podzol
execute if score #zs room matches 3 run fill -50 201 35 -48 201 36 minecraft:podzol
execute if score #zs room matches 3 run fill -49 201 37 -48 201 38 minecraft:podzol
execute if score #zs room matches 3 run fill -57 201 35 -51 201 38 minecraft:dirt
execute if score #zs room matches 3 run fill -57 202 35 -51 202 38 minecraft:podzol
execute if score #zs room matches 3 run fill -58 201 37 -58 201 38 minecraft:dirt
execute if score #zs room matches 3 run fill -58 202 37 -58 202 38 minecraft:podzol
execute if score #zs room matches 3 run fill -50 201 37 -50 201 38 minecraft:dirt
execute if score #zs room matches 3 run fill -50 202 37 -50 202 38 minecraft:podzol
execute if score #zs room matches 3 run fill -59 201 26 -58 207 28 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -59 208 26 -58 208 28 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 24 -58 207 25 minecraft:stone
execute if score #zs room matches 4 run fill -59 208 24 -58 208 25 minecraft:podzol
execute if score #zs room matches 4 run fill -60 186 11 -53 199 15 minecraft:stone
execute if score #zs room matches 4 run fill -51 186 11 -41 199 15 minecraft:stone
execute if score #zs room matches 5 run fill -54 186 26 -49 199 32 minecraft:stone
execute if score #zs room matches 5 run fill -59 186 12 -54 186 14 minecraft:dirt
execute if score #zs room matches 5 run fill -59 187 12 -54 188 14 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -59 189 12 -54 201 14 minecraft:air
execute if score #zs room matches 6 run fill -50 186 12 -42 186 14 minecraft:dirt
execute if score #zs room matches 6 run fill -50 187 12 -42 188 14 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill -50 189 12 -42 201 14 minecraft:air
execute if score #zs room matches 6 run fill -53 186 27 -50 186 31 minecraft:dirt
execute if score #zs room matches 6 run fill -53 187 27 -50 188 31 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill -53 189 27 -50 201 31 minecraft:air
execute if score #zs room matches 6 positioned -47 201 31 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 6 positioned -44 201 5 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 6 positioned -56 201 17 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 6 positioned -45 201 17 run function rlk:room/prop/sf_rock
execute if score #zs room matches 6 positioned -55 202 7 run function rlk:room/prop/sf_log_x
execute if score #zs room matches 6 positioned -57 201 30 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 6 positioned -47 201 26 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 6 positioned -45 201 21 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 6 positioned -53 201 11 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 6 positioned -54 201 26 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 6 positioned -50 201 17 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 positioned -46 201 9 run function rlk:room/prop/p_litter
execute if score #zs room matches 6 positioned -45 201 6 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned -44 201 19 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 positioned -52 201 1 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned -50 203 38 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned -42 201 29 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 positioned -55 201 30 run function rlk:room/prop/p_litter
execute if score #zs room matches 6 positioned -52 201 17 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned -51 201 25 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned -58 201 18 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 positioned -51 201 20 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 positioned -54 201 32 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 positioned -44 201 2 run function rlk:room/prop/p_litter
execute if score #zs room matches 6 positioned -48 201 16 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned -48 201 34 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned -56 201 1 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned -58 201 23 run function rlk:room/prop/p_litter
execute if score #zs room matches 6 positioned -47 201 30 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned -57 201 30 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned -55 201 18 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned -50 201 26 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 run setblock -59 209 26 minecraft:fern keep
execute if score #zs room matches 6 run setblock -58 209 25 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -58 209 26 minecraft:fern keep
execute if score #zs room matches 6 run setblock -58 209 27 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -58 209 28 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 7 positioned -55 201 23 run function rlk:room/prop/sf_tree
execute if score #zs room matches 7 positioned -55 201 19 run function rlk:room/prop/sf_tree
return 7
