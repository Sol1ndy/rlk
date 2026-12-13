# 구역 건설 (root7_1, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 3 run fill -16 200 -19 -13 200 -18 minecraft:moss_block
execute if score #zs room matches 3 run fill -5 200 -5 -3 200 -4 minecraft:moss_block
execute if score #zs room matches 3 run fill -16 200 -17 -13 200 -14 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -20 208 -19 -20 208 -15 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill -20 201 -10 -20 210 -10 minecraft:oak_log
execute if score #zs room matches 3 run fill -20 201 -15 -20 210 -15 minecraft:oak_log
execute if score #zs room matches 3 run fill -20 210 -3 -20 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 206 -4 -20 208 -4 minecraft:cobblestone
execute if score #zs room matches 3 run fill -20 209 -5 -20 210 -4 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -18 205 -20 -14 206 -20 minecraft:moss_block
execute if score #zs room matches 3 run fill -6 205 -20 -1 205 -20 minecraft:stone
execute if score #zs room matches 3 run fill -13 204 -20 -9 207 -20 minecraft:stone
execute if score #zs room matches 3 run fill -4 206 -20 -4 207 -20 minecraft:stone
execute if score #zs room matches 3 run fill -11 207 -1 -11 210 -1 minecraft:stone
execute if score #zs room matches 3 run fill -12 206 -1 -11 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -2 205 -1 -1 206 -1 minecraft:cobblestone
execute if score #zs room matches 3 run fill -9 203 -1 -8 203 -1 minecraft:moss_block
execute if score #zs room matches 3 run fill 19 208 -13 19 210 -12 minecraft:moss_block
execute if score #zs room matches 3 run fill 19 205 -15 19 205 -11 minecraft:stone
execute if score #zs room matches 3 run fill 19 209 -7 19 210 -7 minecraft:stone
execute if score #zs room matches 3 run fill 19 205 -12 19 207 -7 minecraft:cobblestone
execute if score #zs room matches 3 run fill 19 210 -19 19 210 -19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 210 -11 19 210 -11 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill 12 204 -20 15 206 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill 9 208 -20 9 208 -20 minecraft:stone
execute if score #zs room matches 3 run fill 18 205 -20 19 206 -20 minecraft:stone
execute if score #zs room matches 3 run fill 1 210 -20 1 210 -20 minecraft:cobblestone
execute if score #zs room matches 3 run fill 8 210 -1 9 210 -1 minecraft:stone
execute if score #zs room matches 3 run fill 4 204 -1 9 204 -1 minecraft:stone
execute if score #zs room matches 3 run fill 1 208 -1 1 210 -1 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill 10 205 -1 15 207 -1 minecraft:cobblestone
execute if score #zs room matches 3 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -20 -1 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -1 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -19 -1 210 -2 minecraft:air
execute if score #zs room matches 3 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 0 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 0 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 0 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 3 run fill 9 201 -19 15 201 -17 minecraft:podzol
execute if score #zs room matches 3 run fill 8 201 -18 8 201 -15 minecraft:podzol
execute if score #zs room matches 3 run fill 16 201 -18 16 201 -17 minecraft:podzol
execute if score #zs room matches 3 run fill 7 201 -17 7 201 -15 minecraft:podzol
execute if score #zs room matches 3 run fill 17 201 -17 17 201 -17 minecraft:podzol
execute if score #zs room matches 3 run fill 9 201 -16 13 201 -15 minecraft:podzol
execute if score #zs room matches 3 run fill -18 201 -8 -15 201 -7 minecraft:podzol
execute if score #zs room matches 3 run fill -19 201 -7 -19 201 -2 minecraft:podzol
execute if score #zs room matches 3 run fill -18 201 -6 -18 201 -6 minecraft:podzol
execute if score #zs room matches 3 run fill -14 201 -6 -10 201 -6 minecraft:podzol
execute if score #zs room matches 3 run fill -11 201 -5 -10 201 -2 minecraft:podzol
execute if score #zs room matches 3 run fill -17 201 -6 -15 201 -2 minecraft:dirt
execute if score #zs room matches 3 run fill -17 202 -6 -15 202 -2 minecraft:podzol
execute if score #zs room matches 3 run fill -18 201 -5 -18 201 -2 minecraft:dirt
execute if score #zs room matches 3 run fill -18 202 -5 -18 202 -2 minecraft:podzol
execute if score #zs room matches 3 run fill -14 201 -5 -12 201 -2 minecraft:dirt
execute if score #zs room matches 3 run fill -14 202 -5 -12 202 -2 minecraft:podzol
execute if score #zs room matches 3 run fill 3 201 -19 5 205 -19 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 3 206 -19 5 206 -19 minecraft:podzol
execute if score #zs room matches 3 run fill 2 201 -19 2 205 -18 minecraft:stone
execute if score #zs room matches 3 run fill 2 206 -19 2 206 -18 minecraft:podzol
execute if score #zs room matches 3 run fill 3 201 -18 5 205 -18 minecraft:stone
execute if score #zs room matches 3 run fill 3 206 -18 5 206 -18 minecraft:podzol
execute if score #zs room matches 3 run fill -9 201 -19 -7 206 -19 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -9 207 -19 -7 207 -19 minecraft:podzol
execute if score #zs room matches 3 run fill -11 201 -19 -10 206 -18 minecraft:stone
execute if score #zs room matches 3 run fill -11 207 -19 -10 207 -18 minecraft:podzol
execute if score #zs room matches 3 run fill -9 201 -18 -7 206 -18 minecraft:stone
execute if score #zs room matches 3 run fill -9 207 -18 -7 207 -18 minecraft:podzol
execute if score #zs room matches 3 positioned -14 201 -17 run function rlk:room/prop/f_bush_b
execute if score #zs room matches 3 positioned 8 201 -9 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned 8 201 -7 run function rlk:room/prop/f_flower
execute if score #zs room matches 3 positioned -10 201 -7 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned 3 201 -13 run function rlk:room/prop/f_flower
execute if score #zs room matches 3 positioned 9 202 -18 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned 0 201 -7 run function rlk:room/prop/f_flower
execute if score #zs room matches 3 positioned -3 201 -5 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned -4 201 -13 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned -13 203 -2 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned -1 201 -17 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned -18 202 -6 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned -15 201 -15 run function rlk:room/prop/f_grass
execute if score #zs room matches 4 positioned -5 201 -11 run function rlk:room/prop/f_tree_a
return 4
