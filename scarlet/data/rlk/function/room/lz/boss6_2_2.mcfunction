# 구역 건설 (boss6_2, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -40 19 209 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -39 19 208 -21 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -39 19 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 -20 0 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 -1 19 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 -20 19 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -20 19 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill 39 201 -40 39 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 20 201 -40 38 209 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 20 201 -39 38 208 -21 minecraft:air
execute if score #zs room matches 3 run fill 20 209 -39 38 209 -21 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 -20 39 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 20 201 -1 38 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 20 201 -20 38 208 -2 minecraft:air
execute if score #zs room matches 4 run fill 20 209 -20 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 28 200 -33 29 200 -31 minecraft:moss_block
execute if score #zs room matches 5 run fill 33 200 -33 37 200 -31 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 23 200 -35 25 200 -34 minecraft:moss_block
execute if score #zs room matches 5 run fill 15 200 -7 16 200 -4 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 5 200 -28 8 200 -27 minecraft:moss_block
execute if score #zs room matches 5 run fill 1 200 -6 2 200 -4 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 14 200 -19 16 200 -17 minecraft:moss_block
execute if score #zs room matches 5 run fill 22 200 -10 26 200 -8 minecraft:moss_block
execute if score #zs room matches 5 run fill 36 200 -24 38 200 -23 minecraft:moss_block
execute if score #zs room matches 5 run fill 24 200 -32 28 200 -30 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 15 200 -4 17 200 -2 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 31 200 -14 34 200 -11 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 0 203 -25 0 206 -21 minecraft:stone
execute if score #zs room matches 5 run fill 0 201 -38 0 210 -38 minecraft:oak_log
execute if score #zs room matches 5 run fill 0 208 -26 0 208 -23 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 0 207 -40 0 208 -40 minecraft:cobblestone
execute if score #zs room matches 5 run fill 18 210 -40 18 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 210 -40 19 210 -40 minecraft:stone
execute if score #zs room matches 5 run fill 0 209 -14 0 210 -9 minecraft:stone
execute if score #zs room matches 5 run fill 0 209 -12 0 210 -7 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 209 -16 0 210 -16 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 209 -8 0 210 -8 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 201 -8 0 210 -8 minecraft:oak_log
execute if score #zs room matches 5 run fill 14 208 -1 19 209 -1 minecraft:stone
execute if score #zs room matches 5 run fill 12 201 -1 12 210 -1 minecraft:oak_log
execute if score #zs room matches 5 run fill 3 206 -1 7 209 -1 minecraft:stone
execute if score #zs room matches 5 run fill 10 201 -1 15 203 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill 4 203 -1 6 206 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill 17 205 -1 18 207 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 201 -31 39 201 -29 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 39 203 -31 39 203 -26 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 206 -25 39 208 -24 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 204 -33 39 205 -30 minecraft:moss_block
execute if score #zs room matches 5 run fill 21 203 -40 24 206 -40 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 22 207 -40 25 208 -40 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 201 -40 20 210 -40 minecraft:oak_log
execute if score #zs room matches 5 run fill 27 201 -40 27 210 -40 minecraft:oak_log
execute if score #zs room matches 5 run fill 33 204 -40 34 206 -40 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 39 205 -8 39 208 -5 minecraft:stone
execute if score #zs room matches 5 run fill 39 207 -12 39 210 -8 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 203 -8 39 204 -7 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 26 205 -1 27 206 -1 minecraft:cobblestone
execute if score #zs room matches 5 run fill 27 202 -1 29 205 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill 35 201 -1 35 204 -1 minecraft:cobblestone
execute if score #zs room matches 5 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -40 19 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -39 19 210 -21 minecraft:air
execute if score #zs room matches 5 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -1 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -20 19 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -40 38 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -39 38 210 -21 minecraft:air
execute if score #zs room matches 5 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -20 38 210 -2 minecraft:air
execute if score #zs room matches 5 positioned 29 201 -32 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned 28 201 -15 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned 22 201 -37 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned 16 201 -35 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 10 201 -3 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 26 201 -4 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned 6 201 -8 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 10 201 -2 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 26 201 -32 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned 12 201 -7 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 28 201 -39 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 22 201 -37 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 23 201 -13 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 16 201 -34 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned 25 201 -9 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 16 201 -29 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned 18 201 -2 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 31 201 -18 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned 16 201 -12 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 26 201 -27 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 35 201 -22 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 4 201 -17 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 20 201 -32 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned 25 201 -13 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned 7 201 -9 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 21 201 -15 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 9 201 -4 run function rlk:room/prop/f_flower
return 6
