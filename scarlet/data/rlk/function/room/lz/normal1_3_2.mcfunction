# 구역 건설 (normal1_3, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -1 201 -40 -1 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -40 -2 209 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -39 -2 208 -21 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -39 -2 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill -20 201 -20 -20 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -1 201 -20 -1 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 201 -1 -2 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -19 201 -20 -2 208 -2 minecraft:air
execute if score #zs room matches 3 run fill -19 209 -20 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -7 200 -16 -6 200 -15 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -8 200 -19 -7 200 -17 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -15 200 -25 -11 200 -22 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -11 200 -23 -10 200 -20 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -13 200 -16 -9 200 -15 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -17 200 -16 -16 200 -13 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -20 207 -25 -20 209 -23 minecraft:cobblestone
execute if score #zs room matches 3 run fill -20 206 -25 -20 208 -21 minecraft:stone
execute if score #zs room matches 3 run fill -20 210 -32 -20 210 -30 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 209 -24 -20 210 -22 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 -30 -20 210 -30 minecraft:oak_log
execute if score #zs room matches 3 run fill -20 201 -36 -20 210 -36 minecraft:oak_log
execute if score #zs room matches 3 run fill -1 201 -30 -1 210 -30 minecraft:oak_log
execute if score #zs room matches 3 run fill -1 201 -27 -1 210 -27 minecraft:oak_log
execute if score #zs room matches 3 run fill -1 201 -34 -1 210 -34 minecraft:oak_log
execute if score #zs room matches 3 run fill -1 201 -30 -1 202 -26 minecraft:stone
execute if score #zs room matches 3 run fill -1 210 -37 -1 210 -35 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -11 209 -40 -7 209 -40 minecraft:stone
execute if score #zs room matches 3 run fill -13 209 -40 -11 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -2 201 -40 -2 204 -40 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill -12 210 -40 -12 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 206 -17 -20 206 -16 minecraft:cobblestone
execute if score #zs room matches 3 run fill -20 201 -3 -20 202 -2 minecraft:stone
execute if score #zs room matches 3 run fill -20 202 -20 -20 203 -15 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill -20 210 -19 -20 210 -18 minecraft:stone
execute if score #zs room matches 3 run fill -20 209 -8 -20 210 -4 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -1 201 -17 -1 204 -15 minecraft:moss_block
execute if score #zs room matches 3 run fill -1 208 -13 -1 210 -9 minecraft:moss_block
execute if score #zs room matches 3 run fill -3 210 -1 -3 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -9 201 -1 -9 210 -1 minecraft:oak_log
execute if score #zs room matches 3 run fill -15 210 -1 -12 210 -1 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -39 -2 210 -21 minecraft:air
execute if score #zs room matches 3 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -20 -2 210 -2 minecraft:air
execute if score #zs room matches 3 run fill -12 201 -34 -10 201 -34 minecraft:podzol
execute if score #zs room matches 3 run fill -13 201 -33 -12 201 -33 minecraft:podzol
execute if score #zs room matches 3 run fill -10 201 -33 -10 201 -32 minecraft:podzol
execute if score #zs room matches 3 run fill -13 201 -32 -13 201 -29 minecraft:podzol
execute if score #zs room matches 3 run fill -9 201 -31 -9 201 -28 minecraft:podzol
execute if score #zs room matches 3 run fill -12 201 -28 -10 201 -28 minecraft:podzol
execute if score #zs room matches 3 run fill -13 201 -11 -11 201 -11 minecraft:podzol
execute if score #zs room matches 3 run fill -12 201 -10 -9 201 -10 minecraft:podzol
execute if score #zs room matches 3 run fill -12 201 -9 -12 201 -3 minecraft:podzol
execute if score #zs room matches 3 run fill -9 201 -9 -9 201 -8 minecraft:podzol
execute if score #zs room matches 3 run fill -8 201 -8 -8 201 -6 minecraft:podzol
execute if score #zs room matches 3 run fill -9 201 -5 -9 201 -4 minecraft:podzol
execute if score #zs room matches 3 run fill -11 201 -4 -10 201 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -3 -11 201 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -33 -11 201 -31 minecraft:dirt
execute if score #zs room matches 4 run fill -11 202 -33 -11 202 -31 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -32 -12 201 -31 minecraft:dirt
execute if score #zs room matches 4 run fill -12 202 -32 -12 202 -31 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 -31 -10 201 -29 minecraft:dirt
execute if score #zs room matches 4 run fill -10 202 -31 -10 202 -29 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -9 -10 201 -8 minecraft:dirt
execute if score #zs room matches 4 run fill -11 202 -9 -10 202 -8 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -7 -11 201 -7 minecraft:dirt
execute if score #zs room matches 4 run fill -11 202 -7 -11 202 -7 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -12 -8 206 -11 minecraft:stone
execute if score #zs room matches 4 run fill -9 207 -12 -8 207 -11 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 -7 -9 207 -6 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -10 208 -7 -9 208 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -6 -11 207 -5 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -11 208 -6 -11 208 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 -5 -10 207 -5 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -10 208 -5 -10 208 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -30 -11 207 -29 minecraft:stone
execute if score #zs room matches 4 run fill -12 208 -30 -11 208 -29 minecraft:podzol
execute if score #zs room matches 4 run fill -8 186 -40 -1 199 -33 minecraft:stone
execute if score #zs room matches 5 run fill -20 186 -9 -14 199 -1 minecraft:stone
execute if score #zs room matches 5 run fill -7 186 -39 -2 186 -34 minecraft:moss_block
execute if score #zs room matches 5 run fill -7 187 -39 -2 188 -34 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -7 189 -39 -2 201 -34 minecraft:air
execute if score #zs room matches 6 run fill -19 186 -8 -15 186 -2 minecraft:moss_block
execute if score #zs room matches 6 run fill -19 187 -8 -15 188 -2 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 6 run fill -19 189 -8 -15 201 -2 minecraft:air
execute if score #zs room matches 6 positioned -9 201 -27 run function rlk:room/prop/f_rock_b
execute if score #zs room matches 6 positioned -8 201 -2 run function rlk:room/prop/f_log_x
execute if score #zs room matches 6 positioned -17 201 -39 run function rlk:room/prop/f_bush_b
execute if score #zs room matches 6 positioned -19 201 -24 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 6 positioned -16 201 -20 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 6 positioned -18 201 -31 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned -14 201 -14 run function rlk:room/prop/f_petal
execute if score #zs room matches 6 positioned -9 201 -35 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned -6 201 -30 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned -8 201 -9 run function rlk:room/prop/f_flower
execute if score #zs room matches 6 positioned -14 201 -32 run function rlk:room/prop/f_petal
execute if score #zs room matches 6 positioned -18 201 -32 run function rlk:room/prop/f_petal
execute if score #zs room matches 6 positioned -15 201 -29 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned -13 201 -27 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned -2 201 -30 run function rlk:room/prop/f_flower
execute if score #zs room matches 6 positioned -11 203 -33 run function rlk:room/prop/f_petal
execute if score #zs room matches 6 positioned -14 201 -25 run function rlk:room/prop/f_moss
execute if score #zs room matches 7 positioned -4 201 -27 run function rlk:room/prop/f_tree_a
return 7
