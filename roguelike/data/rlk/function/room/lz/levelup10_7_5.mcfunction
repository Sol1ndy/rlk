# 구역 건설 (levelup10_7, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 20 20 209 39 minecraft:moss_block
execute if score #zs room matches 1 run fill 39 201 20 39 209 39 minecraft:moss_block
execute if score #zs room matches 1 run fill 21 201 20 38 209 20 minecraft:moss_block
execute if score #zs room matches 1 run fill 21 201 39 38 209 39 minecraft:moss_block
execute if score #zs room matches 2 run fill 21 201 21 38 208 38 minecraft:air
execute if score #zs room matches 2 run fill 21 209 21 38 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 36 200 35 37 200 36 minecraft:moss_block
execute if score #zs room matches 2 run fill 24 200 27 28 200 28 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 20 209 32 20 210 37 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 210 24 20 210 24 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 20 201 28 20 210 28 minecraft:jungle_log
execute if score #zs room matches 2 run fill 39 201 29 39 201 29 minecraft:mud_bricks
execute if score #zs room matches 2 run fill 39 201 35 39 210 35 minecraft:jungle_log
execute if score #zs room matches 2 run fill 39 209 33 39 210 34 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 201 20 39 202 21 minecraft:stone
execute if score #zs room matches 2 run fill 23 201 20 23 210 20 minecraft:jungle_log
execute if score #zs room matches 2 run fill 32 209 20 34 210 20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 28 209 20 32 210 20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 33 209 20 35 210 20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 30 201 20 30 210 20 minecraft:jungle_log
execute if score #zs room matches 2 run fill 36 201 39 36 201 39 minecraft:stone
execute if score #zs room matches 2 run fill 36 207 39 39 210 39 minecraft:stone
execute if score #zs room matches 2 run fill 35 209 39 39 210 39 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 32 201 39 32 210 39 minecraft:jungle_log
execute if score #zs room matches 2 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 20 38 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 39 38 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 21 38 210 38 minecraft:air
execute if score #zs room matches 2 run fill 30 201 21 31 201 25 minecraft:podzol
execute if score #zs room matches 2 run fill 21 201 24 21 201 34 minecraft:podzol
execute if score #zs room matches 2 run fill 29 201 24 29 201 25 minecraft:podzol
execute if score #zs room matches 2 run fill 26 201 25 28 201 25 minecraft:podzol
execute if score #zs room matches 2 run fill 22 201 26 25 201 26 minecraft:podzol
execute if score #zs room matches 2 run fill 22 201 27 22 201 34 minecraft:podzol
execute if score #zs room matches 2 run fill 23 201 34 23 201 34 minecraft:podzol
execute if score #zs room matches 2 run fill 21 201 21 24 201 23 minecraft:dirt
execute if score #zs room matches 2 run fill 21 202 21 24 202 23 minecraft:podzol
execute if score #zs room matches 2 run fill 28 201 21 29 201 23 minecraft:dirt
execute if score #zs room matches 2 run fill 28 202 21 29 202 23 minecraft:podzol
execute if score #zs room matches 2 run fill 25 201 22 27 201 24 minecraft:dirt
execute if score #zs room matches 2 run fill 25 202 22 27 202 24 minecraft:podzol
execute if score #zs room matches 2 run fill 22 201 24 24 201 25 minecraft:dirt
execute if score #zs room matches 2 run fill 22 202 24 24 202 25 minecraft:podzol
execute if score #zs room matches 2 run fill 28 201 24 28 201 24 minecraft:dirt
execute if score #zs room matches 2 run fill 28 202 24 28 202 24 minecraft:podzol
execute if score #zs room matches 2 run fill 25 201 25 25 201 25 minecraft:dirt
execute if score #zs room matches 2 run fill 25 202 25 25 202 25 minecraft:podzol
execute if score #zs room matches 2 run fill 27 201 21 27 207 21 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 27 208 21 27 208 21 minecraft:podzol
execute if score #zs room matches 2 run fill 25 201 21 26 207 21 minecraft:stone
execute if score #zs room matches 2 run fill 25 208 21 26 208 21 minecraft:podzol
execute if score #zs room matches 2 positioned 33 201 23 run function rlk:room/prop/sf_bush
execute if score #zs room matches 2 positioned 30 201 35 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 2 positioned 24 201 37 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned 34 201 23 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned 28 201 36 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 23 201 35 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned 32 201 32 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned 23 201 37 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 38 201 31 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned 38 201 21 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 37 201 28 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 23 201 28 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 26 201 33 run function rlk:room/prop/p_litter
return 3
