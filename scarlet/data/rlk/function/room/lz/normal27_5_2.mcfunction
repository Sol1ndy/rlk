# 구역 건설 (normal27_5, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 -40 59 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 -40 40 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 59 201 -40 59 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 41 201 -40 58 209 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 41 201 -39 58 208 -21 minecraft:air
execute if score #zs room matches 1 run fill 41 209 -39 58 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 40 200 -20 59 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill 40 201 -20 40 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 59 201 -20 59 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 41 201 -1 58 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 41 201 -20 58 208 -2 minecraft:air
execute if score #zs room matches 3 run fill 41 209 -20 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 41 200 -34 42 200 -33 minecraft:moss_block
execute if score #zs room matches 3 run fill 54 200 -28 58 200 -26 minecraft:moss_block
execute if score #zs room matches 3 run fill 53 200 -35 54 200 -33 minecraft:moss_block
execute if score #zs room matches 3 run fill 48 200 -39 52 200 -36 minecraft:moss_block
execute if score #zs room matches 3 run fill 40 201 -37 40 210 -37 minecraft:oak_log
execute if score #zs room matches 3 run fill 40 201 -34 40 201 -31 minecraft:stone
execute if score #zs room matches 3 run fill 40 205 -40 40 207 -35 minecraft:moss_block
execute if score #zs room matches 3 run fill 40 210 -38 40 210 -37 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 59 204 -35 59 205 -33 minecraft:moss_block
execute if score #zs room matches 3 run fill 59 201 -39 59 210 -39 minecraft:oak_log
execute if score #zs room matches 3 run fill 59 209 -40 59 210 -38 minecraft:moss_block
execute if score #zs room matches 3 run fill 41 202 -40 46 205 -40 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill 50 204 -40 53 204 -40 minecraft:moss_block
execute if score #zs room matches 3 run fill 43 201 -40 43 210 -40 minecraft:oak_log
execute if score #zs room matches 3 run fill 46 208 -40 47 208 -40 minecraft:moss_block
execute if score #zs room matches 3 run fill 47 210 -40 47 210 -40 minecraft:cobblestone
execute if score #zs room matches 3 run fill 40 210 -13 40 210 -10 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 40 204 -9 40 207 -7 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill 40 204 -15 40 205 -11 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill 40 209 -11 40 210 -9 minecraft:stone
execute if score #zs room matches 3 run fill 59 204 -20 59 204 -20 minecraft:cobblestone
execute if score #zs room matches 3 run fill 59 203 -15 59 204 -13 minecraft:stone
execute if score #zs room matches 3 run fill 59 207 -11 59 210 -6 minecraft:stone
execute if score #zs room matches 3 run fill 59 210 -14 59 210 -13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 46 209 -1 51 210 -1 minecraft:moss_block
execute if score #zs room matches 3 run fill 56 201 -1 59 202 -1 minecraft:cobblestone
execute if score #zs room matches 3 run fill 46 201 -1 46 210 -1 minecraft:oak_log
execute if score #zs room matches 3 run fill 40 210 -40 40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 59 210 -40 59 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 41 210 -40 58 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 41 210 -39 58 210 -21 minecraft:air
execute if score #zs room matches 3 run fill 40 210 -20 40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 41 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 41 210 -20 58 210 -2 minecraft:air
execute if score #zs room matches 3 run fill 45 201 -39 46 201 -37 minecraft:podzol
execute if score #zs room matches 3 run fill 41 201 -37 44 201 -37 minecraft:podzol
execute if score #zs room matches 4 run fill 46 201 -36 46 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 46 201 -31 49 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill 46 201 -30 46 201 -25 minecraft:podzol
execute if score #zs room matches 4 run fill 49 201 -30 50 201 -25 minecraft:podzol
execute if score #zs room matches 4 run fill 47 201 -28 48 201 -25 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 -24 45 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 -23 41 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 45 201 -21 45 201 -16 minecraft:podzol
execute if score #zs room matches 4 run fill 46 201 -15 47 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 47 201 -14 47 201 -12 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 -13 41 201 -11 minecraft:podzol
execute if score #zs room matches 4 run fill 45 201 -13 46 201 -12 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 -12 44 201 -11 minecraft:podzol
execute if score #zs room matches 4 run fill 45 201 -11 45 201 -11 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 -39 44 201 -38 minecraft:dirt
execute if score #zs room matches 4 run fill 41 202 -39 44 202 -38 minecraft:podzol
execute if score #zs room matches 4 run fill 44 201 -21 44 201 -13 minecraft:dirt
execute if score #zs room matches 4 run fill 44 202 -21 44 202 -13 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 -18 43 201 -14 minecraft:dirt
execute if score #zs room matches 4 run fill 41 202 -18 43 202 -14 minecraft:podzol
execute if score #zs room matches 4 run fill 45 201 -15 45 201 -14 minecraft:dirt
execute if score #zs room matches 4 run fill 45 202 -15 45 202 -14 minecraft:podzol
execute if score #zs room matches 4 run fill 46 201 -14 46 201 -14 minecraft:dirt
execute if score #zs room matches 4 run fill 46 202 -14 46 202 -14 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 -13 43 201 -13 minecraft:dirt
execute if score #zs room matches 4 run fill 42 202 -13 43 202 -13 minecraft:podzol
execute if score #zs room matches 4 run fill 47 201 -30 47 206 -29 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 47 207 -30 47 207 -29 minecraft:podzol
execute if score #zs room matches 4 run fill 48 201 -30 48 206 -29 minecraft:stone
execute if score #zs room matches 4 run fill 48 207 -30 48 207 -29 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 -21 41 207 -19 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 41 208 -21 41 208 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 -21 43 207 -19 minecraft:stone
execute if score #zs room matches 4 run fill 42 208 -21 43 208 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 52 186 -31 57 199 -26 minecraft:stone
execute if score #zs room matches 4 run fill 49 186 -15 54 199 -9 minecraft:stone
execute if score #zs room matches 5 run fill 53 186 -30 56 186 -27 minecraft:moss_block
execute if score #zs room matches 5 run fill 53 187 -30 56 188 -27 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 53 189 -30 56 201 -27 minecraft:air
execute if score #zs room matches 5 run fill 50 186 -14 53 186 -10 minecraft:moss_block
execute if score #zs room matches 5 run fill 50 187 -14 53 188 -10 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 50 189 -14 53 201 -10 minecraft:air
execute if score #zs room matches 5 positioned 41 201 -7 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 5 positioned 48 201 -9 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 5 positioned 46 202 -15 run function rlk:room/prop/f_stump
execute if score #zs room matches 5 positioned 52 201 -9 run function rlk:room/prop/f_ruin_a
execute if score #zs room matches 5 positioned 58 201 -32 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 44 201 -30 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 53 201 -29 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 48 201 -23 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 55 201 -23 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 49 201 -7 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned 58 201 -29 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 44 203 -13 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 57 201 -25 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 50 201 -12 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 54 201 -30 run function rlk:room/prop/f_moss
execute if score #zs room matches 6 positioned 43 201 -5 run function rlk:room/prop/f_tree_a
execute if score #zs room matches 6 positioned 54 201 -35 run function rlk:room/prop/f_tree_a
return 6
