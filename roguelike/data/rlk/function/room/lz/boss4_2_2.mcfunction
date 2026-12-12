# 구역 건설 (boss4_2, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 -20 39 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 -19 39 208 -1 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -19 39 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 0 20 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 21 201 19 39 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 21 201 0 39 208 18 minecraft:air
execute if score #zs room matches 2 run fill 21 209 0 39 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -20 59 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 -20 59 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 40 201 -20 58 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 40 201 -19 58 208 -1 minecraft:air
execute if score #zs room matches 3 run fill 40 209 -19 58 209 -1 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 0 59 200 19 minecraft:podzol
execute if score #zs room matches 4 run fill 59 201 0 59 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 40 201 19 58 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 40 201 0 58 208 18 minecraft:air
execute if score #zs room matches 4 run fill 40 209 0 58 209 18 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 22 200 3 25 200 4 minecraft:moss_block
execute if score #zs room matches 5 run fill 55 200 -16 58 200 -13 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 25 200 4 29 200 5 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 31 200 8 34 200 10 minecraft:moss_block
execute if score #zs room matches 5 run fill 52 200 8 55 200 10 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 32 200 -5 36 200 -2 minecraft:moss_block
execute if score #zs room matches 5 run fill 25 200 0 27 200 3 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 48 200 -12 50 200 -9 minecraft:moss_block
execute if score #zs room matches 5 run fill 37 200 -10 41 200 -7 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 44 200 17 45 200 18 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 53 200 1 55 200 4 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 20 203 -10 20 205 -9 minecraft:stone
execute if score #zs room matches 5 run fill 20 201 -10 20 202 -7 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 205 -18 20 208 -13 minecraft:moss_block
execute if score #zs room matches 5 run fill 24 201 -20 24 210 -20 minecraft:oak_log
execute if score #zs room matches 5 run fill 28 204 -20 30 206 -20 minecraft:stone
execute if score #zs room matches 5 run fill 36 209 -20 37 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 30 205 -20 33 207 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 28 209 -20 28 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 27 204 -20 31 204 -20 minecraft:stone
execute if score #zs room matches 5 run fill 20 202 11 20 205 15 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 204 12 20 204 14 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 202 11 20 203 13 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 204 7 20 206 7 minecraft:moss_block
execute if score #zs room matches 5 run fill 25 201 19 25 210 19 minecraft:oak_log
execute if score #zs room matches 5 run fill 23 206 19 26 206 19 minecraft:moss_block
execute if score #zs room matches 5 run fill 26 204 19 29 206 19 minecraft:moss_block
execute if score #zs room matches 5 run fill 33 202 19 33 203 19 minecraft:moss_block
execute if score #zs room matches 5 run fill 59 209 -12 59 210 -11 minecraft:stone
execute if score #zs room matches 5 run fill 59 202 -16 59 205 -15 minecraft:stone
execute if score #zs room matches 5 run fill 59 209 -9 59 210 -8 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 209 -4 59 210 -3 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 208 -6 59 210 -5 minecraft:moss_block
execute if score #zs room matches 5 run fill 42 204 -20 47 204 -20 minecraft:cobblestone
execute if score #zs room matches 5 run fill 53 205 -20 55 207 -20 minecraft:stone
execute if score #zs room matches 5 run fill 46 207 -20 47 208 -20 minecraft:cobblestone
execute if score #zs room matches 5 run fill 59 210 14 59 210 16 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 207 5 59 209 7 minecraft:cobblestone
execute if score #zs room matches 5 run fill 59 210 1 59 210 6 minecraft:moss_block
execute if score #zs room matches 5 run fill 42 208 19 44 210 19 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 47 201 19 47 210 19 minecraft:oak_log
execute if score #zs room matches 5 run fill 41 201 19 41 210 19 minecraft:oak_log
execute if score #zs room matches 5 run fill 43 208 19 47 208 19 minecraft:cobblestone
execute if score #zs room matches 5 run fill 45 209 19 50 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -20 39 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -19 39 210 -1 minecraft:air
execute if score #zs room matches 5 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 19 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 0 39 210 18 minecraft:air
execute if score #zs room matches 5 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -20 58 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -19 58 210 -1 minecraft:air
execute if score #zs room matches 5 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 19 58 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 0 58 210 18 minecraft:air
execute if score #zs room matches 5 positioned 48 201 12 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 58 201 -9 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 21 201 3 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 53 201 -13 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned 40 201 6 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned 24 201 6 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned 45 201 5 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 54 201 4 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned 47 201 0 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned 49 201 -8 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned 39 201 7 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 50 201 -3 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 25 201 -5 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 57 201 -3 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 28 201 2 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 42 201 -4 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 23 201 7 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 53 201 -19 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 31 201 -14 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned 54 201 -5 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned 40 201 9 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 49 201 4 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 52 201 -11 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned 40 201 15 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned 47 201 12 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 39 201 7 run function rlk:room/prop/f_moss
return 6
