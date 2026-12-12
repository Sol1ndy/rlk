# 구역 건설 (root3_1, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 2 run fill 0 201 -1 18 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 0 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 0 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -2 200 -8 2 200 -6 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 1 200 -3 2 200 -2 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -14 200 -9 -12 200 -6 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -6 200 -15 -2 200 -14 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill 4 200 -4 6 200 -3 minecraft:moss_block
execute if score #zs room matches 3 run fill -20 204 -12 -20 206 -8 minecraft:stone
execute if score #zs room matches 3 run fill -20 208 -16 -20 209 -16 minecraft:cobblestone
execute if score #zs room matches 3 run fill -20 208 -17 -20 209 -15 minecraft:moss_block
execute if score #zs room matches 3 run fill -20 210 -20 -20 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -8 204 -20 -8 205 -20 minecraft:stone
execute if score #zs room matches 3 run fill -16 202 -20 -16 204 -20 minecraft:moss_block
execute if score #zs room matches 3 run fill -11 206 -20 -8 208 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill -8 208 -20 -6 208 -20 minecraft:moss_block
execute if score #zs room matches 3 run fill -16 202 -20 -12 203 -20 minecraft:moss_block
execute if score #zs room matches 3 run fill -15 202 -1 -11 202 -1 minecraft:stone
execute if score #zs room matches 3 run fill -15 208 -1 -13 210 -1 minecraft:cobblestone
execute if score #zs room matches 3 run fill -5 208 -1 -5 208 -1 minecraft:cobblestone
execute if score #zs room matches 3 run fill -8 201 -1 -5 202 -1 minecraft:moss_block
execute if score #zs room matches 3 run fill -7 204 -1 -7 204 -1 minecraft:cobblestone
execute if score #zs room matches 3 run fill 19 205 -10 19 205 -6 minecraft:moss_block
execute if score #zs room matches 3 run fill 19 209 -20 19 210 -19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 209 -6 19 210 -4 minecraft:cobblestone
execute if score #zs room matches 3 run fill 19 201 -8 19 210 -8 minecraft:oak_log
execute if score #zs room matches 3 run fill 19 208 -19 19 209 -15 minecraft:cobblestone
execute if score #zs room matches 3 run fill 4 205 -20 6 205 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill 10 201 -20 15 204 -20 minecraft:cobblestone
execute if score #zs room matches 3 run fill 1 204 -20 3 207 -20 minecraft:cobblestone
execute if score #zs room matches 3 run fill 5 210 -20 8 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 5 209 -1 6 210 -1 minecraft:cobblestone
execute if score #zs room matches 3 run fill 19 209 -1 19 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 16 209 -1 16 210 -1 minecraft:stone
execute if score #zs room matches 3 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -20 -1 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -1 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -19 -1 210 -2 minecraft:air
execute if score #zs room matches 3 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 0 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 0 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 0 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 3 run fill -19 201 -19 -9 201 -17 minecraft:podzol
execute if score #zs room matches 3 run fill -1 201 -19 -1 201 -15 minecraft:podzol
execute if score #zs room matches 3 run fill 4 201 -19 9 201 -19 minecraft:podzol
execute if score #zs room matches 3 run fill 17 201 -19 18 201 -19 minecraft:podzol
execute if score #zs room matches 3 run fill 4 201 -18 8 201 -15 minecraft:podzol
execute if score #zs room matches 3 run fill 18 201 -18 18 201 -17 minecraft:podzol
execute if score #zs room matches 3 run fill 14 201 -17 17 201 -17 minecraft:podzol
execute if score #zs room matches 3 run fill -19 201 -16 -18 201 -14 minecraft:podzol
execute if score #zs room matches 3 run fill -15 201 -16 -9 201 -15 minecraft:podzol
execute if score #zs room matches 3 run fill 0 201 -16 3 201 -15 minecraft:podzol
execute if score #zs room matches 3 run fill 13 201 -16 13 201 -15 minecraft:podzol
execute if score #zs room matches 3 run fill 9 201 -15 12 201 -15 minecraft:podzol
execute if score #zs room matches 3 run fill -17 201 -14 -15 201 -12 minecraft:podzol
execute if score #zs room matches 3 run fill 5 201 -14 5 201 -13 minecraft:podzol
execute if score #zs room matches 3 run fill -18 201 -13 -18 201 -13 minecraft:podzol
execute if score #zs room matches 3 run fill 10 201 -19 16 201 -18 minecraft:dirt
execute if score #zs room matches 3 run fill 10 202 -19 16 202 -18 minecraft:podzol
execute if score #zs room matches 3 run fill 9 201 -18 9 201 -16 minecraft:dirt
execute if score #zs room matches 3 run fill 9 202 -18 9 202 -16 minecraft:podzol
execute if score #zs room matches 3 run fill 17 201 -18 17 201 -18 minecraft:dirt
execute if score #zs room matches 3 run fill 17 202 -18 17 202 -18 minecraft:podzol
execute if score #zs room matches 3 run fill 10 201 -17 13 201 -17 minecraft:dirt
execute if score #zs room matches 3 run fill 10 202 -17 13 202 -17 minecraft:podzol
execute if score #zs room matches 3 run fill 10 201 -16 12 201 -16 minecraft:dirt
execute if score #zs room matches 3 run fill 10 202 -16 12 202 -16 minecraft:podzol
execute if score #zs room matches 3 run fill 3 201 -19 3 206 -19 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 3 207 -19 3 207 -19 minecraft:podzol
execute if score #zs room matches 3 run fill 0 201 -19 2 206 -17 minecraft:stone
execute if score #zs room matches 3 run fill 0 207 -19 2 207 -17 minecraft:podzol
execute if score #zs room matches 3 run fill 3 201 -18 3 206 -17 minecraft:stone
execute if score #zs room matches 3 run fill 3 207 -18 3 207 -17 minecraft:podzol
execute if score #zs room matches 3 run fill -17 201 -16 -16 207 -15 minecraft:stone
execute if score #zs room matches 3 run fill -17 208 -16 -16 208 -15 minecraft:podzol
execute if score #zs room matches 3 positioned -5 201 -4 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 3 positioned -10 202 -17 run function rlk:room/prop/f_stump
execute if score #zs room matches 3 positioned 5 201 -5 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 3 positioned -18 201 -11 run function rlk:room/prop/f_moss
execute if score #zs room matches 3 positioned 0 201 -9 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned -5 201 -13 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned -3 201 -4 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned -10 201 -13 run function rlk:room/prop/f_petal
execute if score #zs room matches 3 positioned -4 201 -16 run function rlk:room/prop/f_petal
execute if score #zs room matches 3 positioned 17 202 -19 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned 7 202 -16 run function rlk:room/prop/f_flower
execute if score #zs room matches 3 positioned -13 201 -9 run function rlk:room/prop/f_petal
return 4
