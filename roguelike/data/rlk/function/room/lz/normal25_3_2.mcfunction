# 구역 건설 (normal25_3, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -20 -1 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -1 -1 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -19 -1 208 -2 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -19 -1 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 -40 0 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 19 201 -40 19 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 1 201 -40 18 209 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 1 201 -39 18 208 -21 minecraft:air
execute if score #zs room matches 3 run fill 1 209 -39 18 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill 19 201 -20 19 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 0 201 -1 18 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 0 201 -20 18 208 -2 minecraft:air
execute if score #zs room matches 4 run fill 0 209 -20 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 3 200 -8 4 200 -6 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 7 200 -18 10 200 -16 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 1 200 -6 3 200 -5 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 209 -5 -20 210 -3 minecraft:stone
execute if score #zs room matches 4 run fill -20 210 -2 -20 210 -2 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 207 -17 -20 207 -16 minecraft:stone
execute if score #zs room matches 4 run fill -20 209 -20 -20 209 -15 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 202 -20 -19 202 -20 minecraft:cobblestone
execute if score #zs room matches 4 run fill -8 201 -20 -8 210 -20 minecraft:oak_log
execute if score #zs room matches 4 run fill -20 208 -20 -17 208 -20 minecraft:cobblestone
execute if score #zs room matches 4 run fill -17 201 -20 -17 210 -20 minecraft:oak_log
execute if score #zs room matches 4 run fill -12 206 -20 -10 208 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -9 203 -1 -8 206 -1 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -10 201 -1 -5 203 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill -10 206 -1 -6 207 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill -19 210 -1 -14 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 210 -34 0 210 -33 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 201 -39 0 201 -39 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 0 201 -28 0 201 -26 minecraft:stone
execute if score #zs room matches 4 run fill 0 207 -27 0 208 -23 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 210 -27 0 210 -24 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 210 -26 0 210 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 201 -29 19 201 -24 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 209 -32 19 210 -28 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 210 -28 19 210 -27 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 210 -32 19 210 -28 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 206 -25 19 208 -23 minecraft:moss_block
execute if score #zs room matches 4 run fill 12 206 -40 14 209 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill 2 208 -40 7 210 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill 17 210 -40 18 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 207 -9 19 207 -8 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 201 -16 19 204 -16 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 204 -4 19 205 -3 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 19 210 -5 19 210 -3 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 14 201 -1 14 210 -1 minecraft:oak_log
execute if score #zs room matches 4 run fill 1 201 -1 6 204 -1 minecraft:stone
execute if score #zs room matches 4 run fill 13 201 -1 13 210 -1 minecraft:oak_log
execute if score #zs room matches 4 run fill 17 209 -1 19 210 -1 minecraft:stone
execute if score #zs room matches 4 run fill 8 208 -1 13 208 -1 minecraft:cobblestone
execute if score #zs room matches 5 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -20 -1 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -1 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -19 -1 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -39 18 210 -21 minecraft:air
execute if score #zs room matches 5 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 -20 18 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 13 201 -36 13 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 -35 12 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 -34 10 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 -32 9 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -31 10 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 -29 8 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 -29 12 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 -28 6 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -27 4 201 -21 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 -26 5 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -25 3 201 -23 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 -25 13 201 -23 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 -22 5 201 -20 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 -22 12 201 -21 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -21 6 201 -20 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -21 10 201 -20 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 -20 9 201 -19 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 -20 11 201 -20 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -13 -10 201 -12 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -12 -13 201 -11 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -10 -14 201 -6 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 -10 -8 201 -6 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 -9 -5 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 -8 -7 201 -8 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 -7 -13 201 -6 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -7 -9 201 -6 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -6 -10 201 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -5 14 201 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 -4 10 201 -4 minecraft:podzol
execute if score #zs room matches 5 run fill 14 201 -4 15 201 -4 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 -3 9 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -3 15 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 -34 12 201 -30 minecraft:dirt
execute if score #zs room matches 5 run fill 11 202 -34 12 202 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -32 10 201 -32 minecraft:dirt
execute if score #zs room matches 5 run fill 10 202 -32 10 202 -32 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 -27 9 201 -21 minecraft:dirt
execute if score #zs room matches 5 run fill 7 202 -27 9 202 -21 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -26 6 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill 6 202 -26 6 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -26 10 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill 10 202 -26 10 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 -25 5 201 -23 minecraft:dirt
execute if score #zs room matches 5 run fill 5 202 -25 5 202 -23 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 -25 11 201 -23 minecraft:dirt
execute if score #zs room matches 5 run fill 11 202 -25 11 202 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -11 -10 201 -11 minecraft:dirt
execute if score #zs room matches 5 run fill -12 202 -11 -10 202 -11 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 -10 -13 201 -10 minecraft:dirt
execute if score #zs room matches 5 run fill -13 202 -10 -13 202 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 -10 -9 201 -8 minecraft:dirt
execute if score #zs room matches 5 run fill -10 202 -10 -9 202 -8 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 -10 -6 201 -10 minecraft:dirt
execute if score #zs room matches 5 run fill -7 202 -10 -6 202 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -8 -11 201 -7 minecraft:dirt
execute if score #zs room matches 5 run fill -11 202 -8 -11 202 -7 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -7 -12 201 -7 minecraft:dirt
execute if score #zs room matches 5 run fill -12 202 -7 -12 202 -7 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 -7 -10 201 -7 minecraft:dirt
execute if score #zs room matches 5 run fill -10 202 -7 -10 202 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 -4 13 201 -4 minecraft:dirt
execute if score #zs room matches 5 run fill 11 202 -4 13 202 -4 minecraft:podzol
execute if score #zs room matches 5 run fill 14 201 -3 14 201 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 14 202 -3 14 202 -2 minecraft:podzol
execute if score #zs room matches 5 run fill -5 201 -10 -5 201 -10 minecraft:stone
execute if score #zs room matches 5 run fill -5 202 -10 -5 202 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -14 -7 202 -13 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -9 203 -14 -7 203 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -15 -5 202 -15 minecraft:stone
execute if score #zs room matches 5 run fill -9 203 -15 -5 203 -15 minecraft:podzol
execute if score #zs room matches 5 run fill -6 201 -14 -5 202 -11 minecraft:stone
execute if score #zs room matches 5 run fill -6 203 -14 -5 203 -11 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -12 -7 202 -11 minecraft:stone
execute if score #zs room matches 5 run fill -9 203 -12 -7 203 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 -37 12 207 -37 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 11 208 -37 12 208 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -8 -12 207 -8 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -12 208 -8 -12 208 -8 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -36 12 207 -36 minecraft:stone
execute if score #zs room matches 5 run fill 10 208 -36 12 208 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -35 11 207 -35 minecraft:stone
execute if score #zs room matches 5 run fill 10 208 -35 11 208 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -10 -11 207 -9 minecraft:stone
execute if score #zs room matches 5 run fill -12 208 -10 -11 208 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 -9 -13 207 -8 minecraft:stone
execute if score #zs room matches 5 run fill -13 208 -9 -13 208 -8 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -3 13 207 -2 minecraft:stone
execute if score #zs room matches 5 run fill 10 208 -3 13 208 -2 minecraft:podzol
execute if score #zs room matches 5 positioned 5 201 -30 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 5 positioned 1 201 -5 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 5 positioned 8 201 -16 run function rlk:room/prop/f_stump
execute if score #zs room matches 5 positioned 15 201 -6 run function rlk:room/prop/f_log_x
execute if score #zs room matches 5 positioned 1 201 -33 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 5 positioned 4 202 -26 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -5 201 -17 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned -8 204 -12 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 16 201 -5 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -4 201 -3 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned 5 201 -11 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 12 201 -6 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned 3 201 -22 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned 11 203 -34 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned 3 201 -33 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 3 201 -32 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -6 204 -13 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -15 201 -19 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -11 201 -14 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 9 203 -27 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned -3 201 -5 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned 5 201 -37 run function rlk:room/prop/f_tree_b
execute if score #zs room matches 6 positioned -3 201 -6 run function rlk:room/prop/f_tree_b
execute if score #zs room matches 6 positioned 16 201 -22 run function rlk:room/prop/f_tree_b
return 6
