# 구역 건설 (boss7_2, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 5 run fill 35 200 -13 37 200 -12 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 40 200 -17 41 200 -16 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 56 200 -13 58 200 -12 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 43 200 -7 45 200 -6 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 21 200 -9 24 200 -6 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 57 200 -16 58 200 -14 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 25 200 11 26 200 14 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 27 200 -3 29 200 -1 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 37 200 -5 41 200 -2 minecraft:moss_block
execute if score #zs room matches 5 run fill 51 200 16 55 200 18 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 30 200 -1 32 200 0 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 21 200 -14 25 200 -12 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 20 207 -15 20 210 -13 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 210 -8 20 210 -8 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 20 202 -20 20 204 -19 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 204 -19 20 207 -19 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 210 -5 20 210 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 208 -11 20 209 -6 minecraft:cobblestone
execute if score #zs room matches 5 run fill 26 203 -20 28 204 -20 minecraft:stone
execute if score #zs room matches 5 run fill 29 210 -20 34 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 29 205 -20 33 207 -20 minecraft:moss_block
execute if score #zs room matches 5 run fill 31 210 -20 31 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 38 205 -20 38 208 -20 minecraft:stone
execute if score #zs room matches 5 run fill 20 205 14 20 207 18 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 20 209 11 20 209 12 minecraft:stone
execute if score #zs room matches 5 run fill 20 207 6 20 207 6 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 203 6 20 205 7 minecraft:stone
execute if score #zs room matches 5 run fill 20 201 15 20 210 15 minecraft:oak_log
execute if score #zs room matches 5 run fill 20 210 6 20 210 10 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 25 201 19 29 204 19 minecraft:stone
execute if score #zs room matches 5 run fill 21 209 19 25 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 33 204 19 35 204 19 minecraft:stone
execute if score #zs room matches 5 run fill 59 209 -13 59 210 -9 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 210 -19 59 210 -14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 210 -20 59 210 -16 minecraft:stone
execute if score #zs room matches 5 run fill 59 210 -2 59 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 210 -12 59 210 -12 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 208 -12 59 208 -12 minecraft:stone
execute if score #zs room matches 5 run fill 49 207 -20 52 210 -20 minecraft:moss_block
execute if score #zs room matches 5 run fill 42 203 -20 43 203 -20 minecraft:moss_block
execute if score #zs room matches 5 run fill 47 210 -20 49 210 -20 minecraft:cobblestone
execute if score #zs room matches 5 run fill 43 201 -20 43 210 -20 minecraft:oak_log
execute if score #zs room matches 5 run fill 59 201 16 59 210 16 minecraft:oak_log
execute if score #zs room matches 5 run fill 59 210 5 59 210 10 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 206 7 59 206 9 minecraft:cobblestone
execute if score #zs room matches 5 run fill 59 203 4 59 205 5 minecraft:cobblestone
execute if score #zs room matches 5 run fill 59 208 3 59 210 8 minecraft:stone
execute if score #zs room matches 5 run fill 50 209 19 53 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 42 208 19 47 209 19 minecraft:moss_block
execute if score #zs room matches 5 run fill 48 209 19 52 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 44 208 19 44 210 19 minecraft:cobblestone
execute if score #zs room matches 5 run fill 46 204 19 50 204 19 minecraft:stone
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
execute if score #zs room matches 5 positioned 40 201 -19 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned 48 201 -3 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 51 201 15 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 38 201 9 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 23 201 -1 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 21 201 -16 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 42 201 -15 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 46 201 10 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 35 201 3 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned 57 201 -2 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned 43 201 -17 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 47 201 -3 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 49 201 -4 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 30 201 -15 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned 49 201 18 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 27 201 18 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 25 201 -8 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 33 201 9 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 52 201 5 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 50 201 2 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 43 201 13 run function rlk:room/prop/f_grass
return 6
