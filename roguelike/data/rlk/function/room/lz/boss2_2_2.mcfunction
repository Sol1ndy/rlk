# 구역 건설 (boss2_2, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 0 20 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 0 39 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 1 39 208 19 minecraft:air
execute if score #zs room matches 1 run fill 21 209 1 39 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 20 20 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 21 201 39 39 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 21 201 20 39 208 38 minecraft:air
execute if score #zs room matches 2 run fill 21 209 20 39 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 0 59 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 0 59 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 40 201 0 58 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 40 201 1 58 208 19 minecraft:air
execute if score #zs room matches 3 run fill 40 209 1 58 209 19 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 20 59 200 39 minecraft:podzol
execute if score #zs room matches 4 run fill 59 201 20 59 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 40 201 39 58 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 40 201 20 58 208 38 minecraft:air
execute if score #zs room matches 4 run fill 40 209 20 58 209 38 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 54 200 35 56 200 36 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 35 200 11 37 200 13 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 34 200 23 37 200 26 minecraft:moss_block
execute if score #zs room matches 5 run fill 53 200 20 55 200 21 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 41 200 33 45 200 35 minecraft:moss_block
execute if score #zs room matches 5 run fill 32 200 14 33 200 15 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 53 200 5 56 200 8 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 30 200 22 33 200 25 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 39 200 25 40 200 27 minecraft:moss_block
execute if score #zs room matches 5 run fill 43 200 17 44 200 19 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 52 200 22 55 200 24 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 42 200 32 44 200 34 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 20 209 4 20 210 4 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 210 13 20 210 17 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 210 11 20 210 14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 207 16 20 207 18 minecraft:stone
execute if score #zs room matches 5 run fill 26 207 0 30 208 0 minecraft:moss_block
execute if score #zs room matches 5 run fill 29 201 0 29 210 0 minecraft:oak_log
execute if score #zs room matches 5 run fill 28 202 0 31 202 0 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 201 23 20 210 23 minecraft:oak_log
execute if score #zs room matches 5 run fill 20 201 22 20 210 22 minecraft:oak_log
execute if score #zs room matches 5 run fill 20 201 26 20 210 26 minecraft:oak_log
execute if score #zs room matches 5 run fill 20 205 24 20 207 27 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 203 26 20 203 31 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 33 201 39 38 201 39 minecraft:moss_block
execute if score #zs room matches 5 run fill 29 201 39 31 203 39 minecraft:stone
execute if score #zs room matches 5 run fill 22 201 39 24 201 39 minecraft:stone
execute if score #zs room matches 5 run fill 59 208 11 59 209 11 minecraft:moss_block
execute if score #zs room matches 5 run fill 59 205 6 59 207 11 minecraft:stone
execute if score #zs room matches 5 run fill 59 203 10 59 203 13 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 59 204 4 59 207 8 minecraft:moss_block
execute if score #zs room matches 5 run fill 59 202 10 59 204 10 minecraft:moss_block
execute if score #zs room matches 5 run fill 56 207 0 56 208 0 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 48 207 0 51 208 0 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 43 202 0 46 205 0 minecraft:moss_block
execute if score #zs room matches 5 run fill 47 201 0 47 210 0 minecraft:oak_log
execute if score #zs room matches 5 run fill 54 210 0 57 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 210 22 59 210 27 minecraft:stone
execute if score #zs room matches 5 run fill 59 204 29 59 206 32 minecraft:stone
execute if score #zs room matches 5 run fill 59 205 38 59 208 39 minecraft:stone
execute if score #zs room matches 5 run fill 59 203 35 59 205 35 minecraft:moss_block
execute if score #zs room matches 5 run fill 47 206 39 48 206 39 minecraft:stone
execute if score #zs room matches 5 run fill 46 205 39 50 206 39 minecraft:moss_block
execute if score #zs room matches 5 run fill 42 207 39 43 208 39 minecraft:stone
execute if score #zs room matches 5 run fill 51 201 39 51 210 39 minecraft:oak_log
execute if score #zs room matches 5 run fill 45 210 39 47 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 52 201 39 52 210 39 minecraft:oak_log
execute if score #zs room matches 5 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 0 39 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 1 39 210 19 minecraft:air
execute if score #zs room matches 5 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 39 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 20 39 210 38 minecraft:air
execute if score #zs room matches 5 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 0 58 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 1 58 210 19 minecraft:air
execute if score #zs room matches 5 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 39 58 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 20 58 210 38 minecraft:air
execute if score #zs room matches 5 positioned 22 201 19 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned 47 201 2 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned 32 201 38 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 31 201 5 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned 46 201 9 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 45 201 25 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 21 201 28 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned 46 201 31 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned 38 201 6 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 38 201 11 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 31 201 16 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 47 201 21 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 31 201 6 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 25 201 36 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned 52 201 26 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 41 201 34 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned 43 201 3 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 46 201 35 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 25 201 12 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 36 201 10 run function rlk:room/prop/f_flower
return 6
