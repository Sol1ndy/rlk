# 구역 건설 (normal28_2, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -20 -1 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -1 -1 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -19 -1 208 -2 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -19 -1 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill 19 201 -20 19 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 0 201 -20 18 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 0 201 -1 18 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 0 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 3 run fill 0 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 16 200 -4 18 200 -3 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -14 200 -16 -13 200 -14 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 11 200 -16 15 200 -14 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -20 203 -3 -20 205 -2 minecraft:moss_block
execute if score #zs room matches 3 run fill -20 210 -16 -20 210 -14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 201 -20 -20 201 -20 minecraft:cobblestone
execute if score #zs room matches 3 run fill -20 209 -16 -20 210 -13 minecraft:moss_block
execute if score #zs room matches 3 run fill -20 205 -6 -20 206 -1 minecraft:cobblestone
execute if score #zs room matches 3 run fill -20 201 -15 -20 202 -11 minecraft:moss_block
execute if score #zs room matches 3 run fill -7 201 -20 -7 210 -20 minecraft:oak_log
execute if score #zs room matches 3 run fill -4 202 -20 -1 204 -20 minecraft:cobblestone
execute if score #zs room matches 3 run fill -16 206 -20 -14 207 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill -20 201 -1 -20 210 -1 minecraft:oak_log
execute if score #zs room matches 3 run fill -11 206 -1 -8 208 -1 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill -9 203 -1 -6 206 -1 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill 19 207 -9 19 210 -5 minecraft:moss_block
execute if score #zs room matches 3 run fill 19 201 -7 19 210 -7 minecraft:oak_log
execute if score #zs room matches 3 run fill 19 209 -17 19 210 -15 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 208 -18 19 210 -16 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill 19 210 -4 19 210 -4 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 6 206 -20 7 207 -20 minecraft:moss_block
execute if score #zs room matches 3 run fill 3 201 -20 5 201 -20 minecraft:moss_block
execute if score #zs room matches 3 run fill 8 210 -20 13 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 11 207 -20 13 209 -20 minecraft:stone
execute if score #zs room matches 3 run fill 1 208 -20 5 210 -20 minecraft:moss_block
execute if score #zs room matches 3 run fill 10 201 -20 10 210 -20 minecraft:oak_log
execute if score #zs room matches 3 run fill 0 205 -1 0 206 -1 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill 0 207 -1 2 208 -1 minecraft:moss_block
execute if score #zs room matches 3 run fill 4 210 -1 8 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 3 202 -1 4 205 -1 minecraft:stone
execute if score #zs room matches 3 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -20 -1 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -1 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -19 -1 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 4 run fill -17 201 -19 -17 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -14 -15 201 -14 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -13 -16 201 -13 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -8 -18 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -7 -17 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -7 5 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 -5 3 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 -4 -1 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -4 3 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -19 -18 201 -14 minecraft:dirt
execute if score #zs room matches 4 run fill -19 202 -19 -18 202 -14 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -14 -17 201 -14 minecraft:dirt
execute if score #zs room matches 4 run fill -17 202 -14 -17 202 -14 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -6 -18 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill -19 202 -6 -18 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 0 201 -4 2 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill 0 202 -4 2 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 -12 -9 205 -11 minecraft:stone
execute if score #zs room matches 4 run fill -10 206 -12 -9 206 -11 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -11 -11 205 -10 minecraft:stone
execute if score #zs room matches 4 run fill -11 206 -11 -11 206 -10 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 -10 -10 205 -10 minecraft:stone
execute if score #zs room matches 4 run fill -10 206 -10 -10 206 -10 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 -19 1 206 -19 minecraft:stone
execute if score #zs room matches 4 run fill -2 207 -19 1 207 -19 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -12 -16 207 -11 minecraft:stone
execute if score #zs room matches 4 run fill -17 208 -12 -16 208 -11 minecraft:podzol
execute if score #zs room matches 4 run fill 5 186 -20 10 199 -10 minecraft:stone
execute if score #zs room matches 5 run fill 6 186 -19 9 186 -11 minecraft:moss_block
execute if score #zs room matches 5 run fill 6 187 -19 9 188 -11 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 6 189 -19 9 201 -11 minecraft:air
execute if score #zs room matches 5 positioned -7 201 -7 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 5 positioned -19 203 -15 run function rlk:room/prop/f_stump
execute if score #zs room matches 5 positioned 10 201 -8 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 5 positioned -3 201 -11 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -19 201 -12 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -18 202 -7 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned -15 201 -12 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 8 201 -15 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned -5 201 -18 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned -10 201 -15 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -14 201 -18 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -6 201 -10 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned 5 201 -19 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned -7 201 -3 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 14 201 -19 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned -14 201 -8 run function rlk:room/prop/f_tree_a
execute if score #zs room matches 6 positioned -14 201 -4 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 6 positioned -11 201 -6 run function rlk:room/prop/f_tree_b
return 6
