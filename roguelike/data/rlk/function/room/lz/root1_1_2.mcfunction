# 구역 건설 (root1_1, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 0 -1 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 19 -1 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 201 1 -1 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -1 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 19 201 0 19 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 0 201 0 18 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 0 201 19 18 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 0 201 1 18 208 18 minecraft:air
execute if score #zs room matches 3 run fill 0 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 6 200 14 8 200 16 minecraft:moss_block
execute if score #zs room matches 3 run fill 8 200 15 10 200 18 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill 8 200 9 10 200 10 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill 0 200 2 2 200 4 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 6 200 2 7 200 4 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 206 1 -20 206 4 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 206 12 -20 208 17 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -20 204 3 -20 207 3 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 202 17 -20 204 17 minecraft:stone
execute if score #zs room matches 4 run fill -20 206 0 -20 208 0 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -20 201 6 -20 210 6 minecraft:oak_log
execute if score #zs room matches 4 run fill -2 204 0 -1 204 0 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -3 204 0 -2 204 0 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 209 0 -19 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 210 0 -18 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -9 210 0 -7 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -15 202 19 -15 203 19 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -4 203 19 -1 206 19 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -17 209 19 -15 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -16 201 19 -13 204 19 minecraft:moss_block
execute if score #zs room matches 4 run fill -2 202 19 -1 205 19 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 209 16 19 210 17 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 204 14 19 205 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 210 2 19 210 6 minecraft:stone
execute if score #zs room matches 4 run fill 19 210 9 19 210 9 minecraft:stone
execute if score #zs room matches 4 run fill 19 208 1 19 209 2 minecraft:moss_block
execute if score #zs room matches 4 run fill 2 205 0 5 208 0 minecraft:moss_block
execute if score #zs room matches 4 run fill 9 201 0 9 210 0 minecraft:oak_log
execute if score #zs room matches 4 run fill 4 201 0 4 210 0 minecraft:oak_log
execute if score #zs room matches 4 run fill 3 207 0 8 207 0 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 8 206 0 13 207 0 minecraft:stone
execute if score #zs room matches 4 run fill 1 206 19 3 206 19 minecraft:moss_block
execute if score #zs room matches 4 run fill 13 210 19 13 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 2 201 19 2 210 19 minecraft:oak_log
execute if score #zs room matches 4 run fill 9 202 19 13 205 19 minecraft:moss_block
execute if score #zs room matches 4 run fill 12 209 19 15 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 12 202 19 16 203 19 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 0 -1 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 19 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 1 -1 210 18 minecraft:air
execute if score #zs room matches 4 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 1 18 210 18 minecraft:air
execute if score #zs room matches 4 run fill -3 201 3 -2 201 3 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 4 -8 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 4 -1 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 5 -7 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 5 -3 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill 0 201 5 0 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 6 -5 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 13 18 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 14 -7 201 14 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 14 -5 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 14 15 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 15 -6 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 15 -2 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 15 14 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 4 -3 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill -7 202 4 -3 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 5 -5 201 5 minecraft:dirt
execute if score #zs room matches 4 run fill -6 202 5 -5 202 5 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 14 -6 201 14 minecraft:dirt
execute if score #zs room matches 4 run fill -6 202 14 -6 202 14 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 3 10 206 4 minecraft:stone
execute if score #zs room matches 4 run fill 9 207 3 10 207 4 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 1 -4 207 1 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -9 208 1 -4 208 1 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 2 -4 207 3 minecraft:stone
execute if score #zs room matches 4 run fill -9 208 2 -4 208 3 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 3 5 207 4 minecraft:stone
execute if score #zs room matches 4 run fill 4 208 3 5 208 4 minecraft:podzol
execute if score #zs room matches 4 positioned 8 201 17 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 4 positioned -6 202 8 run function rlk:room/prop/f_log_z
execute if score #zs room matches 4 positioned -4 201 11 run function rlk:room/prop/f_flower
execute if score #zs room matches 4 positioned -17 201 15 run function rlk:room/prop/f_grass
execute if score #zs room matches 4 positioned 13 201 4 run function rlk:room/prop/f_petal
execute if score #zs room matches 4 positioned -12 201 18 run function rlk:room/prop/f_petal
execute if score #zs room matches 4 positioned -19 201 11 run function rlk:room/prop/f_grass
execute if score #zs room matches 4 positioned -15 201 10 run function rlk:room/prop/f_flower
execute if score #zs room matches 4 positioned -10 201 16 run function rlk:room/prop/f_grass
execute if score #zs room matches 4 positioned -7 201 12 run function rlk:room/prop/f_flower
execute if score #zs room matches 4 positioned 16 202 14 run function rlk:room/prop/f_grass
execute if score #zs room matches 4 positioned -18 201 1 run function rlk:room/prop/f_grass
execute if score #zs room matches 4 positioned -5 202 10 run function rlk:room/prop/f_grass
execute if score #zs room matches 4 positioned -4 201 18 run function rlk:room/prop/f_moss
return 5
