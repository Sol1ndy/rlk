# 구역 건설 (normal7_6, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 3 run fill 40 201 39 58 209 39 minecraft:moss_block
execute if score #zs room matches 3 run fill 40 201 21 58 208 38 minecraft:air
execute if score #zs room matches 3 run fill 40 209 21 58 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 37 200 34 39 200 36 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill 26 200 32 28 200 34 minecraft:packed_mud
execute if score #zs room matches 3 run fill 43 200 21 44 200 22 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 38 200 36 41 200 37 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill 20 201 23 20 210 23 minecraft:jungle_log
execute if score #zs room matches 3 run fill 20 210 39 20 210 39 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 20 209 30 20 210 34 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 20 209 26 20 210 28 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 20 201 32 20 210 32 minecraft:jungle_log
execute if score #zs room matches 3 run fill 22 201 20 22 210 20 minecraft:jungle_log
execute if score #zs room matches 3 run fill 33 203 20 37 204 20 minecraft:stone
execute if score #zs room matches 3 run fill 27 204 20 32 206 20 minecraft:mud_bricks
execute if score #zs room matches 3 run fill 23 203 20 27 205 20 minecraft:stone
execute if score #zs room matches 3 run fill 21 209 39 24 210 39 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 29 210 39 33 210 39 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 26 202 39 30 204 39 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 25 205 39 30 208 39 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 25 201 39 25 210 39 minecraft:jungle_log
execute if score #zs room matches 3 run fill 28 209 39 31 210 39 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 59 204 29 59 207 34 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 59 209 25 59 210 26 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 59 202 32 59 205 35 minecraft:mud_bricks
execute if score #zs room matches 3 run fill 59 210 33 59 210 35 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 59 209 25 59 210 30 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 43 205 20 47 207 20 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 47 204 20 51 207 20 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 47 209 20 52 210 20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 55 206 20 55 208 20 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 43 203 39 44 205 39 minecraft:stone
execute if score #zs room matches 3 run fill 51 209 39 55 210 39 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 48 210 39 50 210 39 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 53 202 39 56 204 39 minecraft:stone
execute if score #zs room matches 4 run fill 45 206 39 46 208 39 minecraft:stone
execute if score #zs room matches 4 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 20 39 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 39 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 21 39 210 38 minecraft:air
execute if score #zs room matches 4 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 20 58 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 39 58 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 21 58 210 38 minecraft:air
execute if score #zs room matches 4 run fill 26 201 21 32 201 21 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 22 26 201 27 minecraft:podzol
execute if score #zs room matches 4 run fill 32 201 22 32 201 27 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 23 25 201 23 minecraft:podzol
execute if score #zs room matches 4 run fill 33 201 23 33 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill 56 201 23 58 201 24 minecraft:podzol
execute if score #zs room matches 4 run fill 55 201 24 55 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill 53 201 26 54 201 28 minecraft:podzol
execute if score #zs room matches 4 run fill 27 201 27 31 201 27 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 27 52 201 28 minecraft:podzol
execute if score #zs room matches 4 run fill 28 201 28 30 201 28 minecraft:podzol
execute if score #zs room matches 4 run fill 49 201 28 49 201 31 minecraft:podzol
execute if score #zs room matches 4 run fill 48 201 29 48 201 37 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 29 51 201 29 minecraft:podzol
execute if score #zs room matches 4 run fill 55 201 29 55 201 29 minecraft:podzol
execute if score #zs room matches 4 run fill 57 201 30 58 201 31 minecraft:podzol
execute if score #zs room matches 4 run fill 58 201 32 58 201 37 minecraft:podzol
execute if score #zs room matches 4 run fill 47 201 34 47 201 36 minecraft:podzol
execute if score #zs room matches 4 run fill 49 201 35 49 201 38 minecraft:podzol
execute if score #zs room matches 4 run fill 57 201 35 57 201 38 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 37 51 201 38 minecraft:podzol
execute if score #zs room matches 4 run fill 55 201 37 56 201 38 minecraft:podzol
execute if score #zs room matches 4 run fill 52 201 38 54 201 38 minecraft:podzol
execute if score #zs room matches 4 run fill 27 201 22 31 201 23 minecraft:dirt
execute if score #zs room matches 4 run fill 27 202 22 31 202 23 minecraft:podzol
execute if score #zs room matches 4 run fill 27 201 24 28 201 26 minecraft:dirt
execute if score #zs room matches 4 run fill 27 202 24 28 202 26 minecraft:podzol
execute if score #zs room matches 4 run fill 31 201 24 31 201 26 minecraft:dirt
execute if score #zs room matches 4 run fill 31 202 24 31 202 26 minecraft:podzol
execute if score #zs room matches 4 run fill 56 201 25 58 201 29 minecraft:dirt
execute if score #zs room matches 4 run fill 56 202 25 58 202 29 minecraft:podzol
execute if score #zs room matches 4 run fill 29 201 26 30 201 26 minecraft:dirt
execute if score #zs room matches 4 run fill 29 202 26 30 202 26 minecraft:podzol
execute if score #zs room matches 4 run fill 55 201 26 55 201 28 minecraft:dirt
execute if score #zs room matches 4 run fill 55 202 26 55 202 28 minecraft:podzol
execute if score #zs room matches 4 run fill 52 201 29 54 201 37 minecraft:dirt
execute if score #zs room matches 4 run fill 52 202 29 54 202 37 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 30 51 201 31 minecraft:dirt
execute if score #zs room matches 4 run fill 50 202 30 51 202 31 minecraft:podzol
execute if score #zs room matches 4 run fill 55 201 30 56 201 36 minecraft:dirt
execute if score #zs room matches 4 run fill 55 202 30 56 202 36 minecraft:podzol
execute if score #zs room matches 4 run fill 49 201 32 49 201 34 minecraft:dirt
execute if score #zs room matches 4 run fill 49 202 32 49 202 34 minecraft:podzol
execute if score #zs room matches 4 run fill 57 201 32 57 201 34 minecraft:dirt
execute if score #zs room matches 4 run fill 57 202 32 57 202 34 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 34 51 201 36 minecraft:dirt
execute if score #zs room matches 4 run fill 50 202 34 51 202 36 minecraft:podzol
execute if score #zs room matches 4 run fill 29 201 24 29 207 25 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 29 208 24 29 208 25 minecraft:podzol
execute if score #zs room matches 4 run fill 53 201 24 53 207 25 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 53 208 24 53 208 25 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 32 51 207 33 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 50 208 32 51 208 33 minecraft:podzol
execute if score #zs room matches 4 run fill 30 201 24 30 207 25 minecraft:stone
execute if score #zs room matches 4 run fill 30 208 24 30 208 25 minecraft:podzol
execute if score #zs room matches 4 run fill 54 201 24 54 207 25 minecraft:stone
execute if score #zs room matches 4 run fill 54 208 24 54 208 25 minecraft:podzol
execute if score #zs room matches 4 positioned 24 201 37 run function rlk:room/prop/sf_rock
execute if score #zs room matches 4 positioned 40 201 35 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 4 positioned 47 201 25 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 4 positioned 29 201 31 run function rlk:room/prop/sf_bush
execute if score #zs room matches 4 positioned 29 201 35 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 4 positioned 52 203 35 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 4 positioned 55 203 32 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 4 positioned 33 201 32 run function rlk:room/prop/sf_flower
execute if score #zs room matches 4 positioned 44 201 21 run function rlk:room/prop/p_litter
execute if score #zs room matches 4 positioned 32 201 38 run function rlk:room/prop/sf_flower
execute if score #zs room matches 4 positioned 58 203 27 run function rlk:room/prop/sf_moss
execute if score #zs room matches 4 positioned 46 201 35 run function rlk:room/prop/sf_moss
execute if score #zs room matches 4 positioned 33 201 30 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 51 201 25 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 42 201 25 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 52 203 32 run function rlk:room/prop/sf_moss
execute if score #zs room matches 4 positioned 43 201 30 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 34 201 25 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 53 202 38 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 32 201 31 run function rlk:room/prop/p_litter
execute if score #zs room matches 4 positioned 57 202 31 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 52 203 33 run function rlk:room/prop/sf_flower
execute if score #zs room matches 4 positioned 43 201 30 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 48 202 31 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 52 203 30 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 50 202 37 run function rlk:room/prop/sf_moss
execute if score #zs room matches 4 positioned 30 202 27 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 37 201 23 run function rlk:room/prop/sf_flower
execute if score #zs room matches 4 positioned 41 201 32 run function rlk:room/prop/sf_moss
execute if score #zs room matches 4 run setblock 29 209 24 minecraft:fern keep
execute if score #zs room matches 4 run setblock 29 209 25 minecraft:fern keep
execute if score #zs room matches 4 run setblock 50 209 32 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 50 209 33 minecraft:fern keep
execute if score #zs room matches 4 run setblock 51 209 32 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 53 209 25 minecraft:fern keep
return 5
