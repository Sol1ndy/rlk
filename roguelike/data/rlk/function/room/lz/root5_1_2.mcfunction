# 구역 건설 (root5_1, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -1 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -20 201 0 -20 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -1 201 0 -1 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -19 201 19 -2 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -19 201 0 -2 208 18 minecraft:air
execute if score #zs room matches 3 run fill -19 209 0 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -16 200 10 -14 200 12 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -13 200 0 -12 200 1 minecraft:moss_block
execute if score #zs room matches 3 run fill -17 200 9 -14 200 11 minecraft:moss_block
execute if score #zs room matches 3 run fill -20 201 -5 -20 210 -5 minecraft:oak_log
execute if score #zs room matches 3 run fill -20 202 -8 -20 202 -3 minecraft:moss_block
execute if score #zs room matches 3 run fill -20 209 -4 -20 210 -2 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -1 205 -5 -1 205 -1 minecraft:cobblestone
execute if score #zs room matches 3 run fill -1 209 -18 -1 210 -13 minecraft:cobblestone
execute if score #zs room matches 3 run fill -1 201 -15 -1 210 -15 minecraft:oak_log
execute if score #zs room matches 3 run fill -1 210 -9 -1 210 -7 minecraft:moss_block
execute if score #zs room matches 3 run fill -11 205 -20 -9 205 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -13 201 -20 -13 210 -20 minecraft:oak_log
execute if score #zs room matches 4 run fill -7 201 -20 -7 201 -20 minecraft:moss_block
execute if score #zs room matches 4 run fill -10 204 -20 -6 205 -20 minecraft:stone
execute if score #zs room matches 4 run fill -20 210 11 -20 210 16 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 206 10 -20 208 15 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -20 203 15 -20 204 18 minecraft:moss_block
execute if score #zs room matches 4 run fill -1 204 0 -1 205 2 minecraft:stone
execute if score #zs room matches 4 run fill -1 201 18 -1 202 18 minecraft:cobblestone
execute if score #zs room matches 4 run fill -1 207 15 -1 210 19 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -11 207 19 -10 208 19 minecraft:moss_block
execute if score #zs room matches 4 run fill -13 205 19 -8 206 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill -18 206 19 -17 209 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill -11 210 19 -7 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -10 207 19 -8 209 19 minecraft:stone
execute if score #zs room matches 4 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -19 -2 210 -1 minecraft:air
execute if score #zs room matches 4 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 0 -2 210 18 minecraft:air
execute if score #zs room matches 4 run fill -18 201 -12 -16 201 -8 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -11 -19 201 -8 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -11 -15 201 -1 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -7 -16 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -6 -16 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -6 -12 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -5 -13 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -2 -16 201 0 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -2 -2 201 -1 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -1 -17 201 0 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 0 -18 201 1 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 0 -5 201 4 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 1 -19 201 1 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 5 -6 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 6 -6 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 7 -2 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -7 -18 201 -5 minecraft:dirt
execute if score #zs room matches 4 run fill -19 202 -7 -18 202 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -6 -17 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill -17 202 -6 -17 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -5 -16 201 -3 minecraft:dirt
execute if score #zs room matches 4 run fill -16 202 -5 -16 202 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -4 -18 201 -1 minecraft:dirt
execute if score #zs room matches 4 run fill -18 202 -4 -18 202 -1 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 0 -2 201 6 minecraft:dirt
execute if score #zs room matches 4 run fill -4 202 0 -2 202 6 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 5 -5 201 6 minecraft:dirt
execute if score #zs room matches 4 run fill -5 202 5 -5 202 6 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 6 -17 206 8 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -18 207 6 -17 207 8 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 -17 -9 206 -16 minecraft:stone
execute if score #zs room matches 4 run fill -10 207 -17 -9 207 -16 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 5 -17 206 5 minecraft:stone
execute if score #zs room matches 4 run fill -19 207 5 -17 207 5 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 6 -19 206 8 minecraft:stone
execute if score #zs room matches 4 run fill -19 207 6 -19 207 8 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 0 -19 207 0 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -19 208 0 -19 208 0 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -16 -16 207 -15 minecraft:stone
execute if score #zs room matches 4 run fill -17 208 -16 -16 208 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -4 -19 207 -1 minecraft:stone
execute if score #zs room matches 4 run fill -19 208 -4 -19 208 -1 minecraft:podzol
execute if score #zs room matches 4 positioned -5 201 13 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 4 positioned -6 201 -7 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 4 positioned -14 201 -18 run function rlk:room/prop/f_flower
execute if score #zs room matches 4 positioned -13 201 -3 run function rlk:room/prop/f_moss
execute if score #zs room matches 4 positioned -8 201 -6 run function rlk:room/prop/f_flower
execute if score #zs room matches 4 positioned -18 201 -13 run function rlk:room/prop/f_grass
execute if score #zs room matches 4 positioned -16 201 3 run function rlk:room/prop/f_petal
execute if score #zs room matches 4 positioned -17 203 -2 run function rlk:room/prop/f_grass
execute if score #zs room matches 4 positioned -13 201 -15 run function rlk:room/prop/f_petal
execute if score #zs room matches 4 positioned -7 201 3 run function rlk:room/prop/f_moss
execute if score #zs room matches 4 positioned -4 201 12 run function rlk:room/prop/f_grass
execute if score #zs room matches 4 positioned -6 201 -8 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned -15 201 12 run function rlk:room/prop/f_tree_a
return 5
