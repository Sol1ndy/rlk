# 구역 건설 (boss3_2, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 5 run fill 4 200 -27 5 200 -24 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 29 200 -38 33 200 -37 minecraft:moss_block
execute if score #zs room matches 5 run fill 19 200 -10 20 200 -9 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 33 200 -16 34 200 -13 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 4 200 -28 7 200 -26 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 31 200 -24 35 200 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill 1 200 -11 2 200 -9 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 26 200 -12 28 200 -10 minecraft:moss_block
execute if score #zs room matches 5 run fill 18 200 -31 20 200 -30 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 29 200 -19 32 200 -16 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 4 200 -7 6 200 -6 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 0 204 -33 0 205 -29 minecraft:cobblestone
execute if score #zs room matches 5 run fill 0 201 -32 0 210 -32 minecraft:oak_log
execute if score #zs room matches 5 run fill 0 206 -36 0 206 -32 minecraft:stone
execute if score #zs room matches 5 run fill 8 209 -40 13 210 -40 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 11 201 -40 11 210 -40 minecraft:oak_log
execute if score #zs room matches 5 run fill 5 208 -40 7 210 -40 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 0 201 -4 0 210 -4 minecraft:oak_log
execute if score #zs room matches 5 run fill 0 210 -2 0 210 -2 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 0 202 -4 0 203 -1 minecraft:cobblestone
execute if score #zs room matches 5 run fill 12 202 -1 14 205 -1 minecraft:stone
execute if score #zs room matches 5 run fill 11 201 -1 11 201 -1 minecraft:stone
execute if score #zs room matches 5 run fill 11 205 -1 11 207 -1 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 39 206 -40 39 208 -37 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 209 -40 39 210 -36 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 201 -31 39 202 -28 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 201 -22 39 210 -22 minecraft:oak_log
execute if score #zs room matches 5 run fill 39 203 -32 39 203 -30 minecraft:stone
execute if score #zs room matches 5 run fill 24 210 -40 24 210 -40 minecraft:stone
execute if score #zs room matches 5 run fill 36 209 -40 38 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 28 207 -40 31 209 -40 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 31 203 -40 34 204 -40 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 207 -9 39 208 -8 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 201 -12 39 202 -8 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 201 -9 39 203 -7 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 209 -13 39 210 -13 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 39 206 -4 39 208 -4 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 207 -11 39 208 -9 minecraft:stone
execute if score #zs room matches 5 run fill 26 209 -1 27 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 21 203 -1 22 203 -1 minecraft:cobblestone
execute if score #zs room matches 5 run fill 23 209 -1 24 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 21 201 -1 21 210 -1 minecraft:oak_log
execute if score #zs room matches 5 run fill 23 201 -1 25 201 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill 21 209 -1 23 210 -1 minecraft:oak_leaves[persistent=true]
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
execute if score #zs room matches 5 positioned 5 201 -12 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 34 201 -7 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 14 201 -19 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 15 201 -8 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 35 201 -27 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned 7 201 -27 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 14 201 -15 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned 28 201 -12 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 22 201 -11 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 20 201 -36 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 5 201 -16 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned 25 201 -25 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 19 201 -2 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned 34 201 -6 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned 31 201 -14 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 18 201 -10 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 16 201 -17 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned 24 201 -30 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned 30 201 -9 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 19 201 -38 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned 30 201 -20 run function rlk:room/prop/f_flower
return 6
