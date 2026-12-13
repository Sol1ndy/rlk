# 구역 건설 (normal3_5, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 2 run fill 1 201 -40 18 209 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 -39 18 208 -21 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -39 18 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill 19 201 -20 19 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 0 201 -1 18 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 0 201 -20 18 208 -2 minecraft:air
execute if score #zs room matches 3 run fill 0 209 -20 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 7 200 -6 11 200 -4 minecraft:moss_block
execute if score #zs room matches 4 run fill 4 200 -8 5 200 -7 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 16 200 -23 17 200 -20 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 12 200 -29 13 200 -28 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -3 200 -15 -2 200 -13 minecraft:moss_block
execute if score #zs room matches 4 run fill 9 200 -7 10 200 -4 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 14 200 -38 15 200 -37 minecraft:moss_block
execute if score #zs room matches 4 run fill 4 200 -10 8 200 -7 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -20 210 -8 -20 210 -8 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 209 -11 -20 210 -10 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 205 -13 -20 208 -10 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 208 -6 -20 208 -4 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -4 -20 210 -4 minecraft:oak_log
execute if score #zs room matches 4 run fill -20 208 -9 -20 210 -4 minecraft:moss_block
execute if score #zs room matches 4 run fill -6 201 -20 -5 201 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -13 205 -20 -10 208 -20 minecraft:stone
execute if score #zs room matches 4 run fill -9 205 -20 -4 206 -20 minecraft:moss_block
execute if score #zs room matches 4 run fill -5 205 -1 -4 207 -1 minecraft:stone
execute if score #zs room matches 4 run fill -12 209 -1 -11 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -14 203 -1 -13 205 -1 minecraft:cobblestone
execute if score #zs room matches 4 run fill -11 207 -1 -9 208 -1 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 -32 0 204 -30 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 0 207 -34 0 208 -30 minecraft:stone
execute if score #zs room matches 4 run fill 0 208 -30 0 208 -30 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 203 -28 0 203 -27 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 201 -39 19 203 -35 minecraft:stone
execute if score #zs room matches 4 run fill 19 201 -39 19 203 -35 minecraft:stone
execute if score #zs room matches 4 run fill 19 203 -27 19 204 -24 minecraft:moss_block
execute if score #zs room matches 4 run fill 11 209 -40 13 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 9 209 -40 9 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 9 208 -40 13 210 -40 minecraft:stone
execute if score #zs room matches 4 run fill 19 203 -16 19 203 -12 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 201 -8 19 210 -8 minecraft:oak_log
execute if score #zs room matches 4 run fill 19 201 -9 19 210 -9 minecraft:oak_log
execute if score #zs room matches 4 run fill 19 201 -16 19 210 -16 minecraft:oak_log
execute if score #zs room matches 4 run fill 4 202 -1 7 203 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill 8 209 -1 9 210 -1 minecraft:stone
execute if score #zs room matches 4 run fill 6 203 -1 11 203 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill 4 210 -1 4 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -20 -1 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -1 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -19 -1 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -39 18 210 -21 minecraft:air
execute if score #zs room matches 4 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -20 18 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 10 201 -36 11 201 -36 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -35 12 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -34 4 201 -34 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -34 13 201 -34 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -33 3 201 -33 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -33 9 201 -33 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 -33 13 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -32 2 201 -30 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 -32 14 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -31 12 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -30 3 201 -28 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -30 11 201 -26 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -28 4 201 -27 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -27 5 201 -26 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -26 10 201 -26 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -25 9 201 -25 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -23 11 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -22 6 201 -21 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -22 13 201 -21 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -21 4 201 -13 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -21 7 201 -21 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -21 11 201 -21 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 -21 14 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -20 5 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 -20 13 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -19 3 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -19 15 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -15 13 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -14 5 201 -12 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -5 2 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -3 3 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 -2 1 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -35 10 201 -34 minecraft:dirt
execute if score #zs room matches 4 run fill 10 202 -35 10 202 -34 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -34 9 201 -34 minecraft:dirt
execute if score #zs room matches 4 run fill 5 202 -34 9 202 -34 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -34 11 201 -33 minecraft:dirt
execute if score #zs room matches 4 run fill 11 202 -34 11 202 -33 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -33 5 201 -33 minecraft:dirt
execute if score #zs room matches 4 run fill 4 202 -33 5 202 -33 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -33 12 201 -32 minecraft:dirt
execute if score #zs room matches 4 run fill 12 202 -33 12 202 -32 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -31 11 201 -31 minecraft:dirt
execute if score #zs room matches 4 run fill 11 202 -31 11 202 -31 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -30 4 201 -29 minecraft:dirt
execute if score #zs room matches 4 run fill 4 202 -30 4 202 -29 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -30 10 201 -27 minecraft:dirt
execute if score #zs room matches 4 run fill 10 202 -30 10 202 -27 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -29 5 201 -28 minecraft:dirt
execute if score #zs room matches 4 run fill 5 202 -29 5 202 -28 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -28 6 201 -27 minecraft:dirt
execute if score #zs room matches 4 run fill 6 202 -28 6 202 -27 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -27 9 201 -27 minecraft:dirt
execute if score #zs room matches 4 run fill 7 202 -27 9 202 -27 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -21 10 201 -19 minecraft:dirt
execute if score #zs room matches 4 run fill 8 202 -21 10 202 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -20 7 201 -16 minecraft:dirt
execute if score #zs room matches 5 run fill 6 202 -20 7 202 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 -20 12 201 -16 minecraft:dirt
execute if score #zs room matches 5 run fill 11 202 -20 12 202 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 -18 5 201 -16 minecraft:dirt
execute if score #zs room matches 5 run fill 5 202 -18 5 202 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -18 10 201 -16 minecraft:dirt
execute if score #zs room matches 5 run fill 10 202 -18 10 202 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 -18 13 201 -16 minecraft:dirt
execute if score #zs room matches 5 run fill 13 202 -18 13 202 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 -16 9 201 -16 minecraft:dirt
execute if score #zs room matches 5 run fill 8 202 -16 9 202 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 -32 6 202 -30 minecraft:dirt
execute if score #zs room matches 5 run fill 5 203 -32 6 203 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -32 11 202 -32 minecraft:dirt
execute if score #zs room matches 5 run fill 10 203 -32 11 203 -32 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 -31 10 202 -31 minecraft:dirt
execute if score #zs room matches 5 run fill 7 203 -31 10 203 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 -30 9 202 -28 minecraft:dirt
execute if score #zs room matches 5 run fill 7 203 -30 9 203 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -29 6 202 -29 minecraft:dirt
execute if score #zs room matches 5 run fill 6 203 -29 6 203 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -39 5 202 -39 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 4 203 -39 5 203 -39 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 -39 9 202 -37 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 9 203 -39 9 203 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -36 5 202 -35 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 4 203 -36 5 203 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -33 10 202 -33 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 10 203 -33 10 203 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 -32 9 202 -32 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 9 203 -32 9 203 -32 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -39 8 202 -35 minecraft:stone
execute if score #zs room matches 5 run fill 6 203 -39 8 203 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -38 5 202 -37 minecraft:stone
execute if score #zs room matches 5 run fill 4 203 -38 5 203 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 -36 9 202 -35 minecraft:stone
execute if score #zs room matches 5 run fill 9 203 -36 9 203 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -33 6 202 -33 minecraft:stone
execute if score #zs room matches 5 run fill 6 203 -33 6 203 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 -32 8 202 -32 minecraft:stone
execute if score #zs room matches 5 run fill 7 203 -32 8 203 -32 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 -7 18 205 -5 minecraft:stone
execute if score #zs room matches 5 run fill 18 206 -7 18 206 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 -18 9 207 -17 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 9 208 -18 9 208 -17 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -32 4 207 -31 minecraft:stone
execute if score #zs room matches 5 run fill 3 208 -32 4 208 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 -18 8 207 -17 minecraft:stone
execute if score #zs room matches 5 run fill 8 208 -18 8 208 -17 minecraft:podzol
execute if score #zs room matches 5 run fill -20 186 -17 -9 199 -12 minecraft:stone
execute if score #zs room matches 6 run fill -7 186 -17 0 199 -12 minecraft:stone
execute if score #zs room matches 6 run fill -20 186 -9 -11 199 -4 minecraft:stone
execute if score #zs room matches 7 run fill -9 186 -9 0 199 -4 minecraft:stone
execute if score #zs room matches 8 run fill -19 186 -16 -10 186 -13 minecraft:moss_block
execute if score #zs room matches 8 run fill -19 187 -16 -10 188 -13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill -19 189 -16 -10 201 -13 minecraft:air
execute if score #zs room matches 8 run fill -6 186 -16 -1 186 -13 minecraft:moss_block
execute if score #zs room matches 8 run fill -6 187 -16 -1 188 -13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill -6 189 -16 -1 201 -13 minecraft:air
execute if score #zs room matches 9 run fill -19 186 -8 -12 186 -5 minecraft:moss_block
execute if score #zs room matches 9 run fill -19 187 -8 -12 188 -5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill -19 189 -8 -12 201 -5 minecraft:air
execute if score #zs room matches 9 run fill -8 186 -8 -1 186 -5 minecraft:moss_block
execute if score #zs room matches 9 run fill -8 187 -8 -1 188 -5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill -8 189 -8 -1 201 -5 minecraft:air
execute if score #zs room matches 9 positioned 16 201 -35 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 9 positioned 14 201 -27 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 9 positioned -17 201 -12 run function rlk:room/prop/f_ruin_a
execute if score #zs room matches 9 positioned -5 201 -9 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 9 positioned 16 201 -16 run function rlk:room/prop/f_log_z
execute if score #zs room matches 9 positioned 14 202 -31 run function rlk:room/prop/f_stump
execute if score #zs room matches 9 positioned -16 201 -17 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned -19 201 -10 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned 7 204 -28 run function rlk:room/prop/f_petal
execute if score #zs room matches 9 positioned -16 201 -5 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned 2 202 -31 run function rlk:room/prop/f_moss
execute if score #zs room matches 9 positioned 16 201 -16 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned -11 201 -17 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 18 201 -9 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned -15 201 -18 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 10 201 -25 run function rlk:room/prop/f_moss
execute if score #zs room matches 9 positioned 9 204 -35 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 10 201 -14 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 6 204 -36 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 8 202 -26 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned 15 201 -12 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned 17 201 -5 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned -8 201 -14 run function rlk:room/prop/f_flower
execute if score #zs room matches 10 positioned 16 201 -24 run function rlk:room/prop/f_tree_b
return 10
