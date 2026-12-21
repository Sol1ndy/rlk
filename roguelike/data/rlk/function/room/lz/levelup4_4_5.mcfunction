# 구역 건설 (levelup4_4, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 20 59 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 20 40 209 39 minecraft:moss_block
execute if score #zs room matches 1 run fill 59 201 20 59 209 39 minecraft:moss_block
execute if score #zs room matches 1 run fill 41 201 20 58 209 20 minecraft:moss_block
execute if score #zs room matches 1 run fill 41 201 39 58 209 39 minecraft:moss_block
execute if score #zs room matches 2 run fill 41 201 21 58 208 38 minecraft:air
execute if score #zs room matches 2 run fill 41 209 21 58 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 40 210 20 40 210 24 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 201 25 40 210 25 minecraft:jungle_log
execute if score #zs room matches 2 run fill 40 203 27 40 204 31 minecraft:stone
execute if score #zs room matches 2 run fill 40 202 31 40 202 33 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 40 201 27 40 210 27 minecraft:jungle_log
execute if score #zs room matches 2 run fill 40 209 34 40 210 37 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 209 29 59 210 30 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 209 20 59 210 23 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 201 29 59 210 29 minecraft:jungle_log
execute if score #zs room matches 2 run fill 47 209 20 50 210 20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 44 210 20 46 210 20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 58 201 20 59 203 20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 46 210 20 48 210 20 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill 48 209 39 51 210 39 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 52 201 39 55 201 39 minecraft:stone
execute if score #zs room matches 2 run fill 50 209 39 54 210 39 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 49 209 39 50 210 39 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 56 210 39 59 210 39 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 210 20 40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 20 58 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 39 58 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 21 58 210 38 minecraft:air
execute if score #zs room matches 2 run fill 50 201 21 58 201 22 minecraft:podzol
execute if score #zs room matches 2 run fill 49 201 22 49 201 24 minecraft:podzol
execute if score #zs room matches 2 run fill 50 201 23 50 201 25 minecraft:podzol
execute if score #zs room matches 2 run fill 53 201 23 58 201 25 minecraft:podzol
execute if score #zs room matches 2 run fill 51 201 25 52 201 25 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 26 58 201 26 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 27 57 201 27 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 28 55 201 28 minecraft:podzol
execute if score #zs room matches 2 run fill 51 201 23 52 206 24 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 51 207 23 52 207 24 minecraft:podzol
execute if score #zs room matches 2 positioned 43 201 36 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 2 positioned 55 202 25 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 2 positioned 48 201 25 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 2 positioned 50 201 36 run function rlk:room/prop/sf_log_x
execute if score #zs room matches 2 positioned 56 201 29 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 2 positioned 41 201 21 run function rlk:room/prop/sf_bush
execute if score #zs room matches 2 positioned 58 202 26 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 43 201 26 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned 43 201 26 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned 56 201 37 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned 57 201 31 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 58 202 24 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 43 201 26 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned 48 201 21 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned 51 201 36 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 58 201 31 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned 58 201 37 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 47 201 33 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 run setblock 52 208 23 minecraft:fern keep
execute if score #zs room matches 3 positioned 55 201 32 run function rlk:room/prop/sf_tree_b
execute if score #zs room matches 3 positioned 46 201 23 run function rlk:room/prop/sf_tree
return 3
