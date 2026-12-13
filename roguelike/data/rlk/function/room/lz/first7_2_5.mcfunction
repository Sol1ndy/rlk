# 구역 건설 (first7_2, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 0 20 209 19 minecraft:moss_block
execute if score #zs room matches 1 run fill 39 201 0 39 209 19 minecraft:moss_block
execute if score #zs room matches 1 run fill 21 201 0 38 209 0 minecraft:moss_block
execute if score #zs room matches 1 run fill 21 201 19 38 209 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 21 201 1 38 208 18 minecraft:air
execute if score #zs room matches 2 run fill 21 209 1 38 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 25 200 11 27 200 13 minecraft:packed_mud
execute if score #zs room matches 2 run fill 25 200 6 28 200 7 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 20 201 5 20 210 5 minecraft:jungle_log
execute if score #zs room matches 2 run fill 20 201 1 20 210 1 minecraft:jungle_log
execute if score #zs room matches 2 run fill 20 209 15 20 210 16 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 210 0 39 210 3 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 210 1 39 210 5 minecraft:stone
execute if score #zs room matches 2 run fill 39 201 14 39 210 14 minecraft:jungle_log
execute if score #zs room matches 2 run fill 39 209 9 39 210 14 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 25 205 0 29 205 0 minecraft:stone
execute if score #zs room matches 2 run fill 28 209 0 31 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 24 210 0 28 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 33 210 0 35 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 30 210 0 35 210 0 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill 23 210 19 24 210 19 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 35 204 19 37 204 19 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 19 21 210 19 minecraft:jungle_log
execute if score #zs room matches 2 run fill 31 208 19 32 208 19 minecraft:stone
execute if score #zs room matches 2 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 0 38 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 19 38 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 1 38 210 18 minecraft:air
execute if score #zs room matches 2 run fill 22 201 1 22 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill 30 201 1 30 201 2 minecraft:podzol
execute if score #zs room matches 2 run fill 23 201 3 25 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill 26 201 4 26 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill 27 201 5 30 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill 26 201 15 33 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill 24 201 16 25 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill 33 201 16 34 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill 23 201 1 24 201 2 minecraft:dirt
execute if score #zs room matches 2 run fill 23 202 1 24 202 2 minecraft:podzol
execute if score #zs room matches 2 run fill 28 201 1 29 201 1 minecraft:dirt
execute if score #zs room matches 2 run fill 28 202 1 29 202 1 minecraft:podzol
execute if score #zs room matches 2 run fill 25 201 2 25 201 2 minecraft:dirt
execute if score #zs room matches 2 run fill 25 202 2 25 202 2 minecraft:podzol
execute if score #zs room matches 2 run fill 29 201 2 29 201 4 minecraft:dirt
execute if score #zs room matches 2 run fill 29 202 2 29 202 4 minecraft:podzol
execute if score #zs room matches 2 run fill 26 201 3 26 201 3 minecraft:dirt
execute if score #zs room matches 2 run fill 26 202 3 26 202 3 minecraft:podzol
execute if score #zs room matches 2 run fill 27 201 4 28 201 4 minecraft:dirt
execute if score #zs room matches 2 run fill 27 202 4 28 202 4 minecraft:podzol
execute if score #zs room matches 2 run fill 26 201 16 32 201 17 minecraft:dirt
execute if score #zs room matches 2 run fill 26 202 16 32 202 17 minecraft:podzol
execute if score #zs room matches 2 run fill 26 201 18 26 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill 26 202 18 26 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill 25 201 1 27 202 1 minecraft:dirt
execute if score #zs room matches 2 run fill 25 203 1 27 203 1 minecraft:podzol
execute if score #zs room matches 2 run fill 26 201 2 28 202 2 minecraft:dirt
execute if score #zs room matches 2 run fill 26 203 2 28 203 2 minecraft:podzol
execute if score #zs room matches 2 run fill 27 201 3 28 202 3 minecraft:dirt
execute if score #zs room matches 2 run fill 27 203 3 28 203 3 minecraft:podzol
execute if score #zs room matches 2 run fill 27 201 18 29 207 18 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 27 208 18 29 208 18 minecraft:podzol
execute if score #zs room matches 2 run fill 30 201 3 31 207 4 minecraft:stone
execute if score #zs room matches 2 run fill 30 208 3 31 208 4 minecraft:podzol
execute if score #zs room matches 2 run fill 30 201 18 32 207 18 minecraft:stone
execute if score #zs room matches 2 run fill 30 208 18 32 208 18 minecraft:podzol
execute if score #zs room matches 2 positioned 35 201 3 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 2 positioned 23 203 1 run function rlk:room/prop/sf_rock
execute if score #zs room matches 2 positioned 22 201 7 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned 28 204 3 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 24 202 17 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned 30 201 8 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned 36 201 7 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 24 201 9 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned 38 201 1 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned 29 202 5 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned 34 202 17 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned 36 201 8 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 25 201 11 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 23 201 7 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 run setblock 29 209 18 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 30 209 4 minecraft:fern keep
execute if score #zs room matches 2 run setblock 30 209 18 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 31 209 3 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 31 209 4 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 31 209 18 minecraft:jungle_leaves[persistent=true] keep
return 3
