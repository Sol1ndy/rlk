# 구역 건설 (levelup4_3, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 20 20 209 39 minecraft:moss_block
execute if score #zs room matches 1 run fill 39 201 20 39 209 39 minecraft:moss_block
execute if score #zs room matches 1 run fill 21 201 20 38 209 20 minecraft:moss_block
execute if score #zs room matches 1 run fill 21 201 39 38 209 39 minecraft:moss_block
execute if score #zs room matches 2 run fill 21 201 21 38 208 38 minecraft:air
execute if score #zs room matches 2 run fill 21 209 21 38 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 28 200 30 31 200 33 minecraft:packed_mud
execute if score #zs room matches 2 run fill 25 200 26 28 200 27 minecraft:moss_block
execute if score #zs room matches 2 run fill 31 200 31 33 200 32 minecraft:packed_mud
execute if score #zs room matches 2 run fill 31 200 30 35 200 31 minecraft:packed_mud
execute if score #zs room matches 2 run fill 20 201 20 20 210 20 minecraft:jungle_log
execute if score #zs room matches 2 run fill 20 209 28 20 210 33 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 204 36 20 204 36 minecraft:mud_bricks
execute if score #zs room matches 2 run fill 39 208 28 39 210 33 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 39 202 39 39 202 39 minecraft:stone
execute if score #zs room matches 2 run fill 39 209 26 39 210 31 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 201 22 39 210 22 minecraft:jungle_log
execute if score #zs room matches 2 run fill 29 210 20 30 210 20 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill 35 204 20 38 206 20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 21 209 20 23 210 20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 22 210 20 27 210 20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 28 203 20 29 203 20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 23 204 20 26 205 20 minecraft:stone
execute if score #zs room matches 2 run fill 37 209 39 37 210 39 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 24 201 39 24 203 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 25 210 39 29 210 39 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill 25 201 39 25 210 39 minecraft:jungle_log
execute if score #zs room matches 2 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 20 38 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 39 38 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 21 38 210 38 minecraft:air
execute if score #zs room matches 2 run fill 33 201 35 33 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 32 201 36 32 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 34 201 37 34 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 38 38 201 38 minecraft:podzol
execute if score #zs room matches 2 positioned 34 201 35 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 2 positioned 27 201 21 run function rlk:room/prop/sf_bush
execute if score #zs room matches 2 positioned 32 201 25 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 2 positioned 32 202 38 run function rlk:room/prop/sf_log_x
execute if score #zs room matches 2 positioned 27 201 29 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 22 201 23 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned 32 201 31 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 22 201 33 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 35 201 30 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned 21 201 24 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned 32 201 31 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 38 201 29 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned 35 201 28 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 32 201 21 run function rlk:room/prop/sf_moss
execute if score #zs room matches 3 positioned 29 201 24 run function rlk:room/prop/sf_tree_b
execute if score #zs room matches 3 positioned 26 201 36 run function rlk:room/prop/sf_tree
execute if score #zs room matches 3 positioned 26 201 24 run function rlk:room/prop/sf_tree_b
execute if score #zs room matches 3 positioned 23 201 36 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 3 positioned 26 201 35 run function rlk:room/prop/sf_moss
return 3
