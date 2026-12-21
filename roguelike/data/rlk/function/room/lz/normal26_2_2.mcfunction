# 구역 건설 (normal26_2, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -20 -40 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 -20 -21 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 -1 -21 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 -19 -21 208 -2 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -19 -21 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill -1 201 -20 -1 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -20 201 -20 -2 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -20 201 -19 -2 208 -1 minecraft:air
execute if score #zs room matches 2 run fill -20 209 -19 -2 209 -1 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill -20 201 0 -20 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -1 201 0 -1 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -19 201 19 -2 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -19 201 0 -2 208 18 minecraft:air
execute if score #zs room matches 4 run fill -19 209 0 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -8 200 12 -5 200 13 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -11 200 -12 -10 200 -11 minecraft:moss_block
execute if score #zs room matches 4 run fill -8 200 -19 -5 200 -17 minecraft:moss_block
execute if score #zs room matches 4 run fill -24 200 -17 -23 200 -16 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -15 200 -11 -11 200 -9 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -40 205 -6 -40 205 -2 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 -14 -40 204 -9 minecraft:moss_block
execute if score #zs room matches 4 run fill -40 209 -19 -40 210 -19 minecraft:stone
execute if score #zs room matches 4 run fill -40 203 -13 -40 206 -8 minecraft:moss_block
execute if score #zs room matches 4 run fill -40 207 -15 -40 207 -14 minecraft:moss_block
execute if score #zs room matches 4 run fill -40 201 -18 -40 210 -18 minecraft:oak_log
execute if score #zs room matches 4 run fill -29 210 -20 -27 210 -20 minecraft:moss_block
execute if score #zs room matches 4 run fill -27 201 -20 -27 210 -20 minecraft:oak_log
execute if score #zs room matches 4 run fill -39 201 -20 -36 204 -20 minecraft:stone
execute if score #zs room matches 4 run fill -33 209 -20 -31 210 -20 minecraft:moss_block
execute if score #zs room matches 4 run fill -36 203 -20 -35 203 -20 minecraft:stone
execute if score #zs room matches 4 run fill -34 203 -1 -31 203 -1 minecraft:stone
execute if score #zs room matches 4 run fill -27 202 -1 -22 205 -1 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -32 201 -1 -27 202 -1 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -1 205 -11 -1 207 -11 minecraft:moss_block
execute if score #zs room matches 4 run fill -1 207 -20 -1 207 -15 minecraft:moss_block
execute if score #zs room matches 4 run fill -1 209 -14 -1 210 -10 minecraft:stone
execute if score #zs room matches 4 run fill -2 201 -20 -2 210 -20 minecraft:oak_log
execute if score #zs room matches 4 run fill -7 210 -20 -4 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -13 201 -20 -13 210 -20 minecraft:oak_log
execute if score #zs room matches 4 run fill -20 201 13 -20 204 17 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -20 207 6 -20 209 8 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 203 16 -20 205 17 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 208 0 -20 208 5 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -20 210 3 -20 210 4 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 202 15 -20 202 18 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -1 201 7 -1 201 12 minecraft:cobblestone
execute if score #zs room matches 4 run fill -1 201 8 -1 210 8 minecraft:oak_log
execute if score #zs room matches 4 run fill -1 203 1 -1 203 3 minecraft:stone
execute if score #zs room matches 4 run fill -3 202 19 -3 202 19 minecraft:moss_block
execute if score #zs room matches 4 run fill -3 209 19 -2 210 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill -8 207 19 -3 208 19 minecraft:moss_block
execute if score #zs room matches 4 run fill -19 210 19 -17 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -5 209 19 -5 209 19 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -6 209 19 -4 210 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -20 -21 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -1 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -19 -21 210 -2 minecraft:air
execute if score #zs room matches 4 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 -19 -2 210 -1 minecraft:air
execute if score #zs room matches 4 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 0 -2 210 18 minecraft:air
execute if score #zs room matches 4 run fill -28 201 -14 -24 201 -14 minecraft:podzol
execute if score #zs room matches 4 run fill -29 201 -13 -28 201 -13 minecraft:podzol
execute if score #zs room matches 4 run fill -24 201 -13 -23 201 -13 minecraft:podzol
execute if score #zs room matches 4 run fill -29 201 -12 -29 201 -9 minecraft:podzol
execute if score #zs room matches 4 run fill -23 201 -12 -23 201 -9 minecraft:podzol
execute if score #zs room matches 4 run fill -28 201 -9 -24 201 -9 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 -5 -7 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 -4 -13 201 3 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 -4 -4 201 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -3 -7 201 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 -2 -10 201 3 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 1 -12 201 4 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 2 -14 201 3 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 2 -11 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 3 -18 201 4 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 4 -19 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 5 -10 201 9 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 12 -10 201 16 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 13 -17 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 15 -14 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 16 -15 201 16 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 16 -11 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 17 -12 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 18 -12 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -27 201 -13 -25 201 -10 minecraft:dirt
execute if score #zs room matches 4 run fill -27 202 -13 -25 202 -10 minecraft:podzol
execute if score #zs room matches 4 run fill -28 201 -12 -28 201 -10 minecraft:dirt
execute if score #zs room matches 4 run fill -28 202 -12 -28 202 -10 minecraft:podzol
execute if score #zs room matches 4 run fill -24 201 -12 -24 201 -10 minecraft:dirt
execute if score #zs room matches 5 run fill -24 202 -12 -24 202 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -4 -7 201 -4 minecraft:dirt
execute if score #zs room matches 5 run fill -12 202 -4 -7 202 -4 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -3 -10 201 -3 minecraft:dirt
execute if score #zs room matches 5 run fill -12 202 -3 -10 202 -3 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -2 -11 201 0 minecraft:dirt
execute if score #zs room matches 5 run fill -12 202 -2 -11 202 0 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 1 -11 201 1 minecraft:dirt
execute if score #zs room matches 5 run fill -11 202 1 -11 202 1 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 4 -13 201 8 minecraft:dirt
execute if score #zs room matches 5 run fill -17 202 4 -13 202 8 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 5 -18 201 8 minecraft:dirt
execute if score #zs room matches 5 run fill -18 202 5 -18 202 8 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 5 -12 201 8 minecraft:dirt
execute if score #zs room matches 5 run fill -12 202 5 -12 202 8 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 13 -11 201 15 minecraft:dirt
execute if score #zs room matches 5 run fill -13 202 13 -11 202 15 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 14 -14 201 14 minecraft:dirt
execute if score #zs room matches 5 run fill -16 202 14 -14 202 14 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 16 -12 201 16 minecraft:dirt
execute if score #zs room matches 5 run fill -14 202 16 -12 202 16 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 13 -14 202 13 minecraft:dirt
execute if score #zs room matches 5 run fill -15 203 13 -14 203 13 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 13 -16 202 13 minecraft:stone
execute if score #zs room matches 5 run fill -16 203 13 -16 203 13 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 9 -16 203 9 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -18 204 9 -16 204 9 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 9 -12 203 11 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -12 204 9 -12 204 11 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 10 -13 203 11 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -15 204 10 -13 204 11 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 9 -19 203 12 minecraft:stone
execute if score #zs room matches 5 run fill -19 204 9 -19 204 12 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 9 -13 203 9 minecraft:stone
execute if score #zs room matches 5 run fill -15 204 9 -13 204 9 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 10 -16 203 12 minecraft:stone
execute if score #zs room matches 5 run fill -18 204 10 -16 204 12 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 12 -12 203 12 minecraft:stone
execute if score #zs room matches 5 run fill -15 204 12 -12 204 12 minecraft:podzol
execute if score #zs room matches 5 run fill -19 186 -20 -15 199 -14 minecraft:stone
execute if score #zs room matches 5 run fill -19 186 -12 -15 199 -7 minecraft:stone
execute if score #zs room matches 6 run fill -28 186 -7 -20 199 -1 minecraft:stone
execute if score #zs room matches 6 run fill -19 186 -5 -15 199 0 minecraft:stone
execute if score #zs room matches 7 run fill -8 186 -1 -4 199 5 minecraft:stone
execute if score #zs room matches 7 run fill -8 186 7 -4 199 13 minecraft:stone
execute if score #zs room matches 8 run fill -8 186 15 -4 199 19 minecraft:stone
execute if score #zs room matches 8 run fill -18 186 -19 -16 186 -15 minecraft:moss_block
execute if score #zs room matches 8 run fill -18 187 -19 -16 188 -15 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill -18 189 -19 -16 201 -15 minecraft:air
execute if score #zs room matches 8 run fill -18 186 -11 -16 186 -8 minecraft:moss_block
execute if score #zs room matches 8 run fill -18 187 -11 -16 188 -8 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill -18 189 -11 -16 201 -8 minecraft:air
execute if score #zs room matches 8 run fill -27 186 -6 -21 186 -2 minecraft:moss_block
execute if score #zs room matches 8 run fill -27 187 -6 -21 188 -2 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill -27 189 -6 -21 201 -2 minecraft:air
execute if score #zs room matches 9 run fill -18 186 -4 -16 186 -1 minecraft:moss_block
execute if score #zs room matches 9 run fill -18 187 -4 -16 188 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill -18 189 -4 -16 201 -1 minecraft:air
execute if score #zs room matches 9 run fill -7 186 0 -5 186 4 minecraft:moss_block
execute if score #zs room matches 9 run fill -7 187 0 -5 188 4 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill -7 189 0 -5 201 4 minecraft:air
execute if score #zs room matches 9 run fill -7 186 8 -5 186 12 minecraft:moss_block
execute if score #zs room matches 9 run fill -7 187 8 -5 188 12 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill -7 189 8 -5 201 12 minecraft:air
execute if score #zs room matches 9 run fill -7 186 16 -5 186 18 minecraft:moss_block
execute if score #zs room matches 9 run fill -7 187 16 -5 188 18 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill -7 189 16 -5 201 18 minecraft:air
execute if score #zs room matches 9 positioned -34 201 -9 run function rlk:room/prop/f_rock_b
execute if score #zs room matches 9 positioned -16 203 5 run function rlk:room/prop/f_bush_b
execute if score #zs room matches 9 positioned -28 201 -8 run function rlk:room/prop/f_stump
execute if score #zs room matches 9 positioned -39 201 -9 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 9 positioned -16 203 14 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 9 positioned -36 201 -3 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 9 positioned -6 201 -19 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned -10 202 -1 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned -12 203 15 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned -12 202 -5 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned -21 201 -10 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned -6 201 1 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned -6 201 18 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned -15 201 -3 run function rlk:room/prop/f_moss
execute if score #zs room matches 9 positioned -5 201 -9 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned -21 201 -3 run function rlk:room/prop/f_petal
execute if score #zs room matches 9 positioned -12 202 -5 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned -10 202 12 run function rlk:room/prop/f_moss
execute if score #zs room matches 9 positioned -4 201 12 run function rlk:room/prop/f_flower
execute if score #zs room matches 10 positioned -24 201 -17 run function rlk:room/prop/f_tree_a
execute if score #zs room matches 10 positioned -8 201 -15 run function rlk:room/prop/f_tree_a
return 10
