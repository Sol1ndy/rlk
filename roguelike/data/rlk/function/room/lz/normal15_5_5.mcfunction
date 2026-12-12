# 구역 건설 (normal15_5, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -60 19 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -60 0 209 -41 minecraft:moss_block
execute if score #zs room matches 1 run fill 1 201 -60 19 209 -60 minecraft:moss_block
execute if score #zs room matches 1 run fill 1 201 -41 19 209 -41 minecraft:moss_block
execute if score #zs room matches 1 run fill 1 201 -59 19 208 -42 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -59 19 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -60 39 200 -41 minecraft:podzol
execute if score #zs room matches 2 run fill 39 201 -60 39 209 -41 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 201 -60 38 209 -60 minecraft:moss_block
execute if score #zs room matches 3 run fill 20 201 -41 38 209 -41 minecraft:moss_block
execute if score #zs room matches 3 run fill 20 201 -59 38 208 -42 minecraft:air
execute if score #zs room matches 3 run fill 20 209 -59 38 209 -42 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 6 200 -51 7 200 -50 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 20 200 -47 22 200 -45 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 5 200 -52 7 200 -50 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 21 200 -44 25 200 -42 minecraft:packed_mud
execute if score #zs room matches 3 run fill 7 200 -48 8 200 -45 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill 0 201 -56 0 210 -56 minecraft:jungle_log
execute if score #zs room matches 3 run fill 0 201 -46 0 210 -46 minecraft:jungle_log
execute if score #zs room matches 3 run fill 0 210 -57 0 210 -57 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 0 206 -54 0 207 -52 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 0 201 -42 0 210 -42 minecraft:jungle_log
execute if score #zs room matches 3 run fill 0 209 -48 0 210 -43 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 3 run fill 10 210 -60 13 210 -60 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 3 run fill 18 209 -60 19 210 -60 minecraft:stone
execute if score #zs room matches 3 run fill 4 204 -60 9 206 -60 minecraft:stone
execute if score #zs room matches 3 run fill 10 210 -60 14 210 -60 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 12 202 -60 13 205 -60 minecraft:mud_bricks
execute if score #zs room matches 3 run fill 9 210 -41 9 210 -41 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 205 -41 1 205 -41 minecraft:stone
execute if score #zs room matches 3 run fill 15 209 -41 16 210 -41 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 3 201 -41 3 202 -41 minecraft:stone
execute if score #zs room matches 3 run fill 4 201 -41 4 210 -41 minecraft:jungle_log
execute if score #zs room matches 3 run fill 8 201 -41 13 202 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 39 201 -49 39 202 -49 minecraft:stone
execute if score #zs room matches 3 run fill 39 210 -55 39 210 -50 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 39 207 -52 39 207 -52 minecraft:mud_bricks
execute if score #zs room matches 3 run fill 39 210 -52 39 210 -49 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 39 208 -44 39 210 -41 minecraft:stone
execute if score #zs room matches 3 run fill 37 210 -60 38 210 -60 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 30 209 -60 30 210 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 26 210 -60 30 210 -60 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 35 202 -41 37 205 -41 minecraft:stone
execute if score #zs room matches 3 run fill 32 203 -41 32 205 -41 minecraft:stone
execute if score #zs room matches 3 run fill 29 209 -41 30 210 -41 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 -60 19 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 -41 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 -59 19 210 -42 minecraft:air
execute if score #zs room matches 3 run fill 39 210 -60 39 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 20 210 -60 38 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 -41 38 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 -59 38 210 -42 minecraft:air
execute if score #zs room matches 4 run fill 8 201 -59 9 201 -59 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 -59 17 201 -59 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -58 8 201 -58 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 -58 24 201 -57 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -57 7 201 -57 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 -57 25 201 -53 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -56 8 201 -51 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 -55 24 201 -55 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -54 15 201 -49 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -51 9 201 -50 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -50 10 201 -49 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -49 14 201 -49 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -59 16 201 -59 minecraft:dirt
execute if score #zs room matches 4 run fill 10 202 -59 16 202 -59 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -58 11 201 -58 minecraft:dirt
execute if score #zs room matches 4 run fill 9 202 -58 11 202 -58 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -58 17 201 -58 minecraft:dirt
execute if score #zs room matches 4 run fill 15 202 -58 17 202 -58 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -57 10 201 -57 minecraft:dirt
execute if score #zs room matches 4 run fill 8 202 -57 10 202 -57 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 -57 23 201 -56 minecraft:dirt
execute if score #zs room matches 4 run fill 16 202 -57 23 202 -56 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -56 9 201 -52 minecraft:dirt
execute if score #zs room matches 4 run fill 9 202 -56 9 202 -52 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 -56 24 201 -56 minecraft:dirt
execute if score #zs room matches 4 run fill 24 202 -56 24 202 -56 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -55 15 201 -55 minecraft:dirt
execute if score #zs room matches 4 run fill 15 202 -55 15 202 -55 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 -54 14 201 -50 minecraft:dirt
execute if score #zs room matches 4 run fill 14 202 -54 14 202 -50 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -53 10 201 -51 minecraft:dirt
execute if score #zs room matches 4 run fill 10 202 -53 10 202 -51 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -52 11 201 -50 minecraft:dirt
execute if score #zs room matches 4 run fill 11 202 -52 11 202 -50 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -51 13 201 -50 minecraft:dirt
execute if score #zs room matches 4 run fill 12 202 -51 13 202 -50 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -58 14 202 -55 minecraft:dirt
execute if score #zs room matches 4 run fill 12 203 -58 14 203 -55 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -57 11 202 -53 minecraft:dirt
execute if score #zs room matches 4 run fill 11 203 -57 11 203 -53 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -57 15 202 -56 minecraft:dirt
execute if score #zs room matches 4 run fill 15 203 -57 15 203 -56 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -56 10 202 -54 minecraft:dirt
execute if score #zs room matches 4 run fill 10 203 -56 10 203 -54 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -54 13 202 -52 minecraft:dirt
execute if score #zs room matches 4 run fill 12 203 -54 13 203 -52 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -47 13 205 -47 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 12 206 -47 13 206 -47 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -46 13 205 -46 minecraft:stone
execute if score #zs room matches 4 run fill 11 206 -46 13 206 -46 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -45 12 205 -45 minecraft:stone
execute if score #zs room matches 4 run fill 11 206 -45 12 206 -45 minecraft:podzol
execute if score #zs room matches 4 run fill 28 201 -59 29 206 -59 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 28 207 -59 29 207 -59 minecraft:podzol
execute if score #zs room matches 4 run fill 30 201 -59 30 206 -59 minecraft:stone
execute if score #zs room matches 4 run fill 30 207 -59 30 207 -59 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 -59 23 207 -58 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 21 208 -59 23 208 -58 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 -55 27 207 -55 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 26 208 -55 27 208 -55 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 -54 26 207 -54 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 26 208 -54 26 208 -54 minecraft:podzol
execute if score #zs room matches 4 run fill 28 201 -50 29 207 -49 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 28 208 -50 29 208 -49 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 -59 20 207 -58 minecraft:stone
execute if score #zs room matches 4 run fill 18 208 -59 20 208 -58 minecraft:podzol
execute if score #zs room matches 4 run fill 27 201 -54 27 207 -54 minecraft:stone
execute if score #zs room matches 4 run fill 27 208 -54 27 208 -54 minecraft:podzol
execute if score #zs room matches 4 positioned 35 201 -55 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 4 positioned 7 201 -44 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 4 positioned 15 201 -45 run function rlk:room/prop/sf_bush
execute if score #zs room matches 4 positioned 10 204 -56 run function rlk:room/prop/sf_rock
execute if score #zs room matches 4 positioned 34 201 -51 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 4 positioned 5 201 -47 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 4 positioned 1 201 -44 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 4 positioned 34 201 -48 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 4 positioned 4 201 -50 run function rlk:room/prop/sf_bush
execute if score #zs room matches 4 positioned 31 201 -43 run function rlk:room/prop/p_litter
execute if score #zs room matches 4 positioned 26 201 -58 run function rlk:room/prop/p_litter
execute if score #zs room matches 4 positioned 5 201 -48 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 3 201 -56 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 32 201 -42 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 30 201 -52 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 26 201 -42 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 12 204 -57 run function rlk:room/prop/sf_moss
execute if score #zs room matches 4 positioned 18 201 -54 run function rlk:room/prop/sf_moss
execute if score #zs room matches 4 positioned 8 201 -49 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 10 204 -56 run function rlk:room/prop/sf_flower
execute if score #zs room matches 4 positioned 22 203 -56 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 18 201 -54 run function rlk:room/prop/sf_flower
execute if score #zs room matches 4 positioned 35 201 -58 run function rlk:room/prop/sf_moss
execute if score #zs room matches 4 positioned 15 203 -55 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 13 204 -52 run function rlk:room/prop/sf_flower
execute if score #zs room matches 4 positioned 9 203 -56 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 run setblock 11 207 -45 minecraft:fern keep
execute if score #zs room matches 4 run setblock 12 207 -46 minecraft:fern keep
execute if score #zs room matches 4 run setblock 13 207 -47 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 13 207 -46 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 18 209 -59 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 19 209 -59 minecraft:fern keep
execute if score #zs room matches 4 run setblock 21 209 -59 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 21 209 -58 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 23 209 -59 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 26 209 -55 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 28 209 -49 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 29 208 -59 minecraft:fern keep
execute if score #zs room matches 4 run setblock 29 209 -50 minecraft:fern keep
execute if score #zs room matches 4 run setblock 29 209 -49 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 30 208 -59 minecraft:fern keep
execute if score #zs room matches 5 positioned 32 201 -57 run function rlk:room/prop/sf_tree
execute if score #zs room matches 5 positioned 31 201 -55 run function rlk:room/prop/sf_tree
execute if score #zs room matches 5 positioned 26 201 -47 run function rlk:room/prop/sf_tree
execute if score #zs room matches 5 positioned 25 201 -47 run function rlk:room/prop/sf_moss
return 5
