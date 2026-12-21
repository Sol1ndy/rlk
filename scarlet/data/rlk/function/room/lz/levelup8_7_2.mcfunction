# 구역 건설 (levelup8_7, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -40 20 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 -40 39 209 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 -21 39 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 -39 39 208 -22 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -39 39 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 40 200 -40 59 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill 59 201 -40 59 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 40 201 -40 58 209 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 40 201 -21 58 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 40 201 -39 58 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 40 209 -39 58 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 54 200 -32 57 200 -31 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 34 200 -37 35 200 -35 minecraft:moss_block
execute if score #zs room matches 3 run fill 40 200 -28 43 200 -27 minecraft:moss_block
execute if score #zs room matches 3 run fill 21 200 -31 24 200 -29 minecraft:moss_block
execute if score #zs room matches 3 run fill 20 203 -26 20 206 -24 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill 20 202 -26 20 203 -24 minecraft:cobblestone
execute if score #zs room matches 3 run fill 20 201 -24 20 201 -22 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill 20 206 -37 20 207 -34 minecraft:moss_block
execute if score #zs room matches 3 run fill 30 201 -40 30 202 -40 minecraft:cobblestone
execute if score #zs room matches 3 run fill 29 201 -40 30 202 -40 minecraft:cobblestone
execute if score #zs room matches 3 run fill 28 210 -40 29 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 27 202 -21 29 205 -21 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill 32 201 -21 33 202 -21 minecraft:moss_block
execute if score #zs room matches 3 run fill 35 210 -21 35 210 -21 minecraft:stone
execute if score #zs room matches 3 run fill 38 201 -21 39 203 -21 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill 59 202 -36 59 202 -35 minecraft:moss_block
execute if score #zs room matches 3 run fill 59 210 -26 59 210 -25 minecraft:moss_block
execute if score #zs room matches 3 run fill 41 210 -40 44 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 42 210 -40 46 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 48 209 -21 48 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 40 209 -21 45 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 49 202 -21 54 203 -21 minecraft:stone
execute if score #zs room matches 3 run fill 54 203 -21 57 206 -21 minecraft:moss_block
execute if score #zs room matches 3 run fill 43 206 -21 47 209 -21 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 21 210 -40 39 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 21 210 -21 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 21 210 -39 39 210 -22 minecraft:air
execute if score #zs room matches 3 run fill 59 210 -40 59 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 40 210 -40 58 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 40 210 -21 58 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 40 210 -39 58 210 -22 minecraft:air
execute if score #zs room matches 3 run fill 51 201 -34 51 201 -30 minecraft:podzol
execute if score #zs room matches 3 run fill 50 201 -33 50 201 -32 minecraft:podzol
execute if score #zs room matches 3 run fill 49 201 -32 49 201 -26 minecraft:podzol
execute if score #zs room matches 3 run fill 48 201 -31 48 201 -27 minecraft:podzol
execute if score #zs room matches 3 run fill 52 201 -29 58 201 -29 minecraft:podzol
execute if score #zs room matches 3 run fill 32 201 -28 32 201 -27 minecraft:podzol
execute if score #zs room matches 3 run fill 57 201 -28 58 201 -27 minecraft:podzol
execute if score #zs room matches 3 run fill 30 201 -27 30 201 -27 minecraft:podzol
execute if score #zs room matches 3 run fill 29 201 -26 29 201 -22 minecraft:podzol
execute if score #zs room matches 3 run fill 33 201 -26 35 201 -26 minecraft:podzol
execute if score #zs room matches 3 run fill 45 201 -26 46 201 -23 minecraft:podzol
execute if score #zs room matches 3 run fill 50 201 -26 50 201 -25 minecraft:podzol
execute if score #zs room matches 3 run fill 56 201 -26 57 201 -26 minecraft:podzol
execute if score #zs room matches 3 run fill 36 201 -25 44 201 -25 minecraft:podzol
execute if score #zs room matches 3 run fill 51 201 -25 56 201 -25 minecraft:podzol
execute if score #zs room matches 3 run fill 37 201 -24 37 201 -22 minecraft:podzol
execute if score #zs room matches 3 run fill 47 201 -24 47 201 -24 minecraft:podzol
execute if score #zs room matches 3 run fill 51 201 -24 55 201 -24 minecraft:podzol
execute if score #zs room matches 3 run fill 50 201 -31 50 201 -27 minecraft:dirt
execute if score #zs room matches 3 run fill 50 202 -31 50 202 -27 minecraft:podzol
execute if score #zs room matches 3 run fill 51 201 -29 51 201 -29 minecraft:dirt
execute if score #zs room matches 3 run fill 51 202 -29 51 202 -29 minecraft:podzol
execute if score #zs room matches 3 run fill 53 201 -28 56 201 -27 minecraft:dirt
execute if score #zs room matches 3 run fill 53 202 -28 56 202 -27 minecraft:podzol
execute if score #zs room matches 3 run fill 31 201 -27 31 201 -26 minecraft:dirt
execute if score #zs room matches 3 run fill 31 202 -27 31 202 -26 minecraft:podzol
execute if score #zs room matches 3 run fill 30 201 -26 30 201 -22 minecraft:dirt
execute if score #zs room matches 3 run fill 30 202 -26 30 202 -22 minecraft:podzol
execute if score #zs room matches 3 run fill 32 201 -26 32 201 -26 minecraft:dirt
execute if score #zs room matches 3 run fill 32 202 -26 32 202 -26 minecraft:podzol
execute if score #zs room matches 3 run fill 51 201 -26 55 201 -26 minecraft:dirt
execute if score #zs room matches 3 run fill 51 202 -26 55 202 -26 minecraft:podzol
execute if score #zs room matches 3 run fill 33 201 -25 35 201 -25 minecraft:dirt
execute if score #zs room matches 3 run fill 33 202 -25 35 202 -25 minecraft:podzol
execute if score #zs room matches 3 run fill 36 201 -24 36 201 -22 minecraft:dirt
execute if score #zs room matches 3 run fill 36 202 -24 36 202 -22 minecraft:podzol
execute if score #zs room matches 3 run fill 38 201 -24 44 201 -22 minecraft:dirt
execute if score #zs room matches 3 run fill 38 202 -24 44 202 -22 minecraft:podzol
execute if score #zs room matches 3 run fill 31 201 -22 31 201 -22 minecraft:dirt
execute if score #zs room matches 3 run fill 31 202 -22 31 202 -22 minecraft:podzol
execute if score #zs room matches 3 run fill 35 201 -22 35 201 -22 minecraft:dirt
execute if score #zs room matches 3 run fill 35 202 -22 35 202 -22 minecraft:podzol
execute if score #zs room matches 3 run fill 31 201 -25 32 202 -23 minecraft:dirt
execute if score #zs room matches 3 run fill 31 203 -25 32 203 -23 minecraft:podzol
execute if score #zs room matches 3 run fill 33 201 -24 35 202 -23 minecraft:dirt
execute if score #zs room matches 3 run fill 33 203 -24 35 203 -23 minecraft:podzol
execute if score #zs room matches 3 run fill 32 201 -22 34 202 -22 minecraft:dirt
execute if score #zs room matches 3 run fill 32 203 -22 34 203 -22 minecraft:podzol
execute if score #zs room matches 3 run fill 51 201 -28 52 207 -27 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 51 208 -28 52 208 -27 minecraft:podzol
execute if score #zs room matches 3 run fill 45 201 -22 47 207 -22 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 45 208 -22 47 208 -22 minecraft:podzol
execute if score #zs room matches 3 run fill 27 201 -34 28 207 -33 minecraft:stone
execute if score #zs room matches 3 run fill 27 208 -34 28 208 -33 minecraft:podzol
execute if score #zs room matches 3 run fill 30 201 -29 31 207 -28 minecraft:stone
execute if score #zs room matches 3 run fill 30 208 -29 31 208 -28 minecraft:podzol
execute if score #zs room matches 3 positioned 53 201 -35 run function rlk:room/prop/f_bush_b
execute if score #zs room matches 3 positioned 44 201 -37 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 3 positioned 25 201 -25 run function rlk:room/prop/f_flower
execute if score #zs room matches 3 positioned 58 202 -27 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned 53 201 -32 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned 56 202 -26 run function rlk:room/prop/f_petal
execute if score #zs room matches 3 positioned 26 201 -38 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned 50 202 -33 run function rlk:room/prop/f_petal
execute if score #zs room matches 3 positioned 43 201 -34 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned 29 201 -39 run function rlk:room/prop/f_moss
execute if score #zs room matches 3 positioned 42 201 -32 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned 37 201 -28 run function rlk:room/prop/f_flower
execute if score #zs room matches 3 positioned 39 201 -33 run function rlk:room/prop/f_grass
execute if score #zs room matches 4 positioned 49 201 -37 run function rlk:room/prop/f_tree_b
execute if score #zs room matches 4 positioned 47 201 -35 run function rlk:room/prop/f_tree_c
return 4
