# 구역 건설 (normal25_2, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -20 -40 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -21 201 -20 -21 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 -20 -22 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 -19 -22 208 -1 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -19 -22 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 0 -40 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -21 201 0 -21 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -39 201 19 -22 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -39 201 0 -22 208 18 minecraft:air
execute if score #zs room matches 3 run fill -39 209 0 -22 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -23 200 -6 -22 200 -5 minecraft:moss_block
execute if score #zs room matches 3 run fill -24 200 3 -22 200 4 minecraft:moss_block
execute if score #zs room matches 3 run fill -27 200 6 -23 200 8 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -40 201 -3 -40 210 -3 minecraft:oak_log
execute if score #zs room matches 3 run fill -40 207 -18 -40 207 -13 minecraft:stone
execute if score #zs room matches 3 run fill -40 203 -20 -40 206 -20 minecraft:cobblestone
execute if score #zs room matches 3 run fill -40 209 -7 -40 210 -2 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -40 202 -12 -40 204 -7 minecraft:cobblestone
execute if score #zs room matches 3 run fill -21 201 -7 -21 210 -7 minecraft:oak_log
execute if score #zs room matches 3 run fill -21 205 -14 -21 208 -12 minecraft:stone
execute if score #zs room matches 3 run fill -21 203 -17 -21 205 -16 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill -21 201 -8 -21 203 -8 minecraft:moss_block
execute if score #zs room matches 3 run fill -23 205 -20 -21 208 -20 minecraft:cobblestone
execute if score #zs room matches 3 run fill -26 202 -20 -25 205 -20 minecraft:stone
execute if score #zs room matches 3 run fill -28 209 -20 -27 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -23 208 -20 -21 208 -20 minecraft:stone
execute if score #zs room matches 3 run fill -29 201 -20 -29 210 -20 minecraft:oak_log
execute if score #zs room matches 3 run fill -40 204 7 -40 204 7 minecraft:cobblestone
execute if score #zs room matches 3 run fill -40 201 16 -40 202 17 minecraft:moss_block
execute if score #zs room matches 3 run fill -40 209 7 -40 210 8 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -21 204 7 -21 207 11 minecraft:cobblestone
execute if score #zs room matches 3 run fill -21 207 3 -21 207 7 minecraft:stone
execute if score #zs room matches 3 run fill -21 201 2 -21 204 4 minecraft:stone
execute if score #zs room matches 3 run fill -26 202 19 -24 202 19 minecraft:moss_block
execute if score #zs room matches 3 run fill -40 201 19 -40 202 19 minecraft:stone
execute if score #zs room matches 3 run fill -32 201 19 -30 203 19 minecraft:cobblestone
execute if score #zs room matches 3 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 -20 -22 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 -19 -22 210 -1 minecraft:air
execute if score #zs room matches 3 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 19 -22 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 0 -22 210 18 minecraft:air
execute if score #zs room matches 4 run fill -39 201 -3 -35 201 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -35 201 -2 -35 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill -39 201 5 -38 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 5 -30 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 6 -33 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 7 -36 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill -39 201 -2 -36 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill -39 202 -2 -36 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 -1 -36 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill -36 202 -1 -36 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 6 -36 207 6 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -36 208 6 -36 208 6 minecraft:podzol
execute if score #zs room matches 4 run fill -39 201 -1 -37 207 4 minecraft:stone
execute if score #zs room matches 4 run fill -39 208 -1 -37 208 4 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 5 -36 207 5 minecraft:stone
execute if score #zs room matches 4 run fill -37 208 5 -36 208 5 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 6 -37 207 6 minecraft:stone
execute if score #zs room matches 4 run fill -37 208 6 -37 208 6 minecraft:podzol
execute if score #zs room matches 4 run fill -31 186 7 -27 199 19 minecraft:stone
execute if score #zs room matches 5 run fill -38 186 9 -33 199 17 minecraft:stone
execute if score #zs room matches 5 run fill -30 186 8 -28 186 18 minecraft:moss_block
execute if score #zs room matches 5 run fill -30 187 8 -28 188 18 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 6 run fill -30 189 8 -28 201 18 minecraft:air
execute if score #zs room matches 6 run fill -37 186 10 -34 186 16 minecraft:moss_block
execute if score #zs room matches 6 run fill -37 187 10 -34 188 16 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 6 run fill -37 189 10 -34 201 16 minecraft:air
execute if score #zs room matches 6 positioned -35 201 -12 run function rlk:room/prop/f_log_x
execute if score #zs room matches 6 positioned -33 201 -17 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 6 positioned -22 201 -2 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 6 positioned -34 201 -6 run function rlk:room/prop/f_stump
execute if score #zs room matches 6 positioned -35 201 9 run function rlk:room/prop/f_stump
execute if score #zs room matches 6 positioned -25 201 -1 run function rlk:room/prop/f_bush_b
execute if score #zs room matches 6 positioned -37 201 11 run function rlk:room/prop/f_moss
execute if score #zs room matches 6 positioned -36 201 -4 run function rlk:room/prop/f_moss
execute if score #zs room matches 6 positioned -28 201 -16 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned -34 202 6 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned -25 201 -4 run function rlk:room/prop/f_moss
execute if score #zs room matches 6 positioned -22 201 -18 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned -26 201 -5 run function rlk:room/prop/f_petal
execute if score #zs room matches 6 positioned -22 201 -1 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned -33 201 15 run function rlk:room/prop/f_moss
execute if score #zs room matches 6 positioned -22 201 -7 run function rlk:room/prop/f_flower
execute if score #zs room matches 7 positioned -31 201 -9 run function rlk:room/prop/f_tree_a
return 7
