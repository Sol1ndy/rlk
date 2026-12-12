# 구역 건설 (root4_2, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 39 201 -20 39 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 -20 38 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 -1 38 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 21 201 -19 38 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -19 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 22 200 -14 26 200 -11 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 21 200 -9 23 200 -6 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 20 208 -12 20 209 -8 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 20 208 -8 20 210 -5 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 210 -20 20 210 -15 minecraft:stone
execute if score #zs room matches 2 run fill 39 210 -14 39 210 -10 minecraft:cobblestone
execute if score #zs room matches 2 run fill 39 207 -17 39 208 -15 minecraft:cobblestone
execute if score #zs room matches 2 run fill 39 201 -13 39 210 -13 minecraft:oak_log
execute if score #zs room matches 2 run fill 39 202 -12 39 203 -9 minecraft:moss_block
execute if score #zs room matches 2 run fill 39 210 -14 39 210 -9 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 26 207 -20 28 210 -20 minecraft:stone
execute if score #zs room matches 2 run fill 37 203 -20 38 204 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 35 210 -20 36 210 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 21 201 -20 21 201 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 32 207 -20 34 207 -20 minecraft:stone
execute if score #zs room matches 2 run fill 34 201 -20 36 204 -20 minecraft:stone
execute if score #zs room matches 2 run fill 35 207 -1 38 207 -1 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 22 210 -1 27 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 22 209 -1 22 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 21 207 -1 22 208 -1 minecraft:stone
execute if score #zs room matches 2 run fill 33 201 -1 35 201 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -20 38 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -19 38 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 26 201 -5 34 201 -5 minecraft:podzol
execute if score #zs room matches 2 run fill 25 201 -4 26 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 34 201 -4 35 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 27 201 -4 33 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 27 202 -4 33 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 29 201 -17 29 205 -16 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 29 206 -17 29 206 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 30 201 -17 30 205 -16 minecraft:stone
execute if score #zs room matches 2 run fill 30 206 -17 30 206 -16 minecraft:podzol
execute if score #zs room matches 2 positioned 23 201 -17 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 2 positioned 35 201 -15 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 2 positioned 38 201 -6 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned 33 203 -4 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 26 201 -14 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 25 201 -12 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 35 201 -12 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 37 201 -3 run function rlk:room/prop/f_flower
return 3
