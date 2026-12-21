# 구역 건설 (levelup10_6, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 20 59 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 20 40 209 39 minecraft:moss_block
execute if score #zs room matches 1 run fill 59 201 20 59 209 39 minecraft:moss_block
execute if score #zs room matches 1 run fill 41 201 20 58 209 20 minecraft:moss_block
execute if score #zs room matches 1 run fill 41 201 39 58 209 39 minecraft:moss_block
execute if score #zs room matches 2 run fill 41 201 21 58 208 38 minecraft:air
execute if score #zs room matches 2 run fill 41 209 21 58 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 52 200 25 55 200 28 minecraft:packed_mud
execute if score #zs room matches 2 run fill 49 200 21 51 200 23 minecraft:moss_block
execute if score #zs room matches 2 run fill 56 200 32 58 200 35 minecraft:moss_block
execute if score #zs room matches 2 run fill 53 200 31 56 200 34 minecraft:packed_mud
execute if score #zs room matches 2 run fill 40 208 21 40 209 21 minecraft:stone
execute if score #zs room matches 2 run fill 40 201 34 40 210 34 minecraft:jungle_log
execute if score #zs room matches 2 run fill 40 201 35 40 210 35 minecraft:jungle_log
execute if score #zs room matches 2 run fill 59 209 22 59 210 24 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 206 23 59 209 28 minecraft:mud_bricks
execute if score #zs room matches 2 run fill 59 202 23 59 205 24 minecraft:stone
execute if score #zs room matches 2 run fill 53 201 20 53 210 20 minecraft:jungle_log
execute if score #zs room matches 2 run fill 42 205 20 47 208 20 minecraft:stone
execute if score #zs room matches 2 run fill 44 207 20 44 209 20 minecraft:stone
execute if score #zs room matches 2 run fill 47 206 20 52 208 20 minecraft:stone
execute if score #zs room matches 2 run fill 54 209 20 54 210 20 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill 54 207 39 56 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 41 201 39 41 210 39 minecraft:jungle_log
execute if score #zs room matches 2 run fill 52 210 39 57 210 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 47 203 39 52 205 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 46 202 39 51 202 39 minecraft:stone
execute if score #zs room matches 2 run fill 40 201 39 40 210 39 minecraft:jungle_log
execute if score #zs room matches 2 run fill 40 210 20 40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 20 58 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 39 58 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 21 58 210 38 minecraft:air
execute if score #zs room matches 2 run fill 51 201 35 55 201 37 minecraft:podzol
execute if score #zs room matches 2 run fill 50 201 36 50 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 56 201 36 56 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 49 201 38 49 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 54 201 38 55 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 57 201 38 57 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 51 201 38 53 206 38 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 51 207 38 53 207 38 minecraft:podzol
execute if score #zs room matches 2 positioned 48 201 35 run function rlk:room/prop/sf_bush
execute if score #zs room matches 2 positioned 41 201 21 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 2 positioned 43 201 38 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 46 201 22 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 49 201 22 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned 45 201 30 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned 46 201 27 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned 42 201 33 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 48 201 26 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned 44 201 26 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned 52 201 29 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 run setblock 51 208 38 minecraft:fern keep
execute if score #zs room matches 2 run setblock 52 208 38 minecraft:fern keep
execute if score #zs room matches 3 positioned 55 201 29 run function rlk:room/prop/sf_tree
return 3
