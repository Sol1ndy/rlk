# 구역 건설 (levelup9_5, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 -20 39 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 -1 39 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 -19 39 208 -2 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -19 39 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 40 200 -40 59 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill 40 201 -40 40 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 59 201 -40 59 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 41 201 -40 58 209 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 41 201 -39 58 208 -21 minecraft:air
execute if score #zs room matches 3 run fill 41 209 -39 58 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -20 59 200 -1 minecraft:podzol
execute if score #zs room matches 4 run fill 59 201 -20 59 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 40 201 -1 58 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 40 201 -20 58 208 -2 minecraft:air
execute if score #zs room matches 4 run fill 40 209 -20 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 55 200 -28 58 200 -26 minecraft:moss_block
execute if score #zs room matches 4 run fill 33 200 -11 35 200 -10 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 49 200 -7 51 200 -5 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 43 200 -5 46 200 -2 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 56 200 -13 57 200 -12 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 203 -9 20 205 -9 minecraft:cobblestone
execute if score #zs room matches 4 run fill 20 207 -5 20 208 -2 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 20 207 -14 20 209 -13 minecraft:moss_block
execute if score #zs room matches 4 run fill 30 209 -20 31 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 28 205 -20 29 205 -20 minecraft:moss_block
execute if score #zs room matches 4 run fill 31 208 -20 32 209 -20 minecraft:stone
execute if score #zs room matches 4 run fill 22 208 -20 25 210 -20 minecraft:moss_block
execute if score #zs room matches 4 run fill 22 205 -20 25 205 -20 minecraft:moss_block
execute if score #zs room matches 4 run fill 32 207 -1 33 210 -1 minecraft:stone
execute if score #zs room matches 4 run fill 22 210 -1 22 210 -1 minecraft:stone
execute if score #zs room matches 4 run fill 26 204 -1 31 205 -1 minecraft:cobblestone
execute if score #zs room matches 4 run fill 37 201 -1 37 210 -1 minecraft:oak_log
execute if score #zs room matches 4 run fill 35 201 -1 35 210 -1 minecraft:oak_log
execute if score #zs room matches 4 run fill 20 209 -1 21 209 -1 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 40 209 -37 40 210 -34 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 40 201 -28 40 204 -26 minecraft:moss_block
execute if score #zs room matches 4 run fill 40 202 -40 40 205 -37 minecraft:moss_block
execute if score #zs room matches 5 run fill 40 210 -29 40 210 -26 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 59 201 -32 59 202 -28 minecraft:moss_block
execute if score #zs room matches 5 run fill 59 201 -37 59 201 -34 minecraft:moss_block
execute if score #zs room matches 5 run fill 59 209 -28 59 210 -27 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 202 -33 59 205 -33 minecraft:stone
execute if score #zs room matches 5 run fill 58 207 -40 58 209 -40 minecraft:stone
execute if score #zs room matches 5 run fill 57 209 -40 58 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 49 201 -40 54 202 -40 minecraft:cobblestone
execute if score #zs room matches 5 run fill 52 210 -40 52 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 49 202 -40 54 202 -40 minecraft:stone
execute if score #zs room matches 5 run fill 59 208 -15 59 208 -15 minecraft:moss_block
execute if score #zs room matches 5 run fill 59 210 -7 59 210 -6 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 201 -5 59 201 -5 minecraft:moss_block
execute if score #zs room matches 5 run fill 53 201 -1 56 201 -1 minecraft:cobblestone
execute if score #zs room matches 5 run fill 53 210 -1 55 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 41 209 -1 46 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -20 39 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -1 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -19 39 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 40 210 -40 40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 59 210 -40 59 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 41 210 -40 58 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 41 210 -39 58 210 -21 minecraft:air
execute if score #zs room matches 5 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -20 58 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 51 201 -39 52 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -38 48 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 -38 50 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 -37 51 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 -36 52 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 -34 53 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 -33 55 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill 57 201 -33 58 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill 56 201 -32 56 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 55 201 -31 55 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 57 201 -31 57 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 -19 23 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -15 22 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 -14 25 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 58 201 -8 58 201 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 55 201 -6 57 201 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 -5 54 201 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 -4 53 201 -4 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 -3 54 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 58 201 -3 58 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 55 201 -2 57 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 -39 58 201 -35 minecraft:dirt
execute if score #zs room matches 5 run fill 53 202 -39 58 202 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 -37 47 201 -37 minecraft:dirt
execute if score #zs room matches 5 run fill 47 202 -37 47 202 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 -37 52 201 -37 minecraft:dirt
execute if score #zs room matches 5 run fill 52 202 -37 52 202 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 -34 58 201 -34 minecraft:dirt
execute if score #zs room matches 5 run fill 54 202 -34 58 202 -34 minecraft:podzol
execute if score #zs room matches 5 run fill 56 201 -33 56 201 -33 minecraft:dirt
execute if score #zs room matches 5 run fill 56 202 -33 56 202 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -19 22 201 -16 minecraft:dirt
execute if score #zs room matches 5 run fill 21 202 -19 22 202 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 58 201 -6 58 201 -4 minecraft:dirt
execute if score #zs room matches 5 run fill 58 202 -6 58 202 -4 minecraft:podzol
execute if score #zs room matches 5 run fill 55 201 -5 57 201 -3 minecraft:dirt
execute if score #zs room matches 5 run fill 55 202 -5 57 202 -3 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 -4 54 201 -4 minecraft:dirt
execute if score #zs room matches 5 run fill 54 202 -4 54 202 -4 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -37 46 201 -37 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 46 202 -37 46 202 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 -37 48 201 -37 minecraft:stone
execute if score #zs room matches 5 run fill 48 202 -37 48 202 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 -36 47 202 -36 minecraft:dirt
execute if score #zs room matches 5 run fill 47 203 -36 47 203 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -36 46 202 -36 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 46 203 -36 46 203 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 -36 48 202 -36 minecraft:stone
execute if score #zs room matches 5 run fill 48 203 -36 48 203 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -35 47 203 -35 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 46 204 -35 47 204 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 -35 52 203 -33 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 51 204 -35 52 204 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 -34 50 203 -33 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 48 204 -34 50 204 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -32 47 203 -29 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 46 204 -32 47 204 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 -35 50 203 -35 minecraft:stone
execute if score #zs room matches 5 run fill 48 204 -35 50 204 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -34 47 203 -33 minecraft:stone
execute if score #zs room matches 5 run fill 46 204 -34 47 204 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 -32 52 203 -29 minecraft:stone
execute if score #zs room matches 5 run fill 48 204 -32 52 204 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 43 201 -18 43 206 -16 minecraft:stone
execute if score #zs room matches 5 run fill 43 207 -18 43 207 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 -17 42 206 -17 minecraft:stone
execute if score #zs room matches 5 run fill 42 207 -17 42 207 -17 minecraft:podzol
execute if score #zs room matches 5 run fill 44 201 -17 44 206 -17 minecraft:stone
execute if score #zs room matches 5 run fill 44 207 -17 44 207 -17 minecraft:podzol
execute if score #zs room matches 5 positioned 58 201 -22 run function rlk:room/prop/f_log_z
execute if score #zs room matches 5 positioned 41 201 -27 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 5 positioned 27 201 -2 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned 49 201 -3 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned 37 201 -6 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 36 201 -9 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 27 201 -17 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 52 205 -31 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned 49 201 -24 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 53 201 -18 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 30 201 -13 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned 43 201 -15 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 41 201 -24 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 35 201 -16 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 52 201 -23 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned 51 201 -16 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 43 201 -35 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned 26 201 -4 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned 53 203 -38 run function rlk:room/prop/f_flower
execute if score #zs room matches 6 positioned 32 201 -5 run function rlk:room/prop/f_tree_b
return 6
