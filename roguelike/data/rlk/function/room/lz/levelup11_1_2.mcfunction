# 구역 건설 (levelup11_1, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -19 18 208 -1 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -19 18 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 0 0 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 19 201 0 19 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 19 18 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 0 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 0 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 13 200 3 14 200 4 minecraft:moss_block
execute if score #zs room matches 3 run fill 12 200 -5 16 200 -2 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill 8 200 11 12 200 13 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill 14 200 1 16 200 4 minecraft:moss_block
execute if score #zs room matches 3 run fill 0 210 -18 0 210 -14 minecraft:moss_block
execute if score #zs room matches 3 run fill 0 202 -19 0 202 -18 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill 0 203 -15 0 203 -10 minecraft:stone
execute if score #zs room matches 3 run fill 0 209 -13 0 210 -13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 202 -9 0 202 -6 minecraft:cobblestone
execute if score #zs room matches 3 run fill 19 209 -15 19 210 -13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 201 -20 19 210 -20 minecraft:oak_log
execute if score #zs room matches 3 run fill 19 201 -19 19 210 -19 minecraft:oak_log
execute if score #zs room matches 3 run fill 19 201 -19 19 204 -14 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill 19 201 -8 19 201 -7 minecraft:stone
execute if score #zs room matches 3 run fill 7 210 -20 11 210 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill 12 208 -20 13 210 -20 minecraft:moss_block
execute if score #zs room matches 3 run fill 8 201 -20 8 210 -20 minecraft:oak_log
execute if score #zs room matches 3 run fill 6 209 -20 8 210 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill 6 210 -20 9 210 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill 0 208 1 0 210 1 minecraft:cobblestone
execute if score #zs room matches 3 run fill 0 203 13 0 205 15 minecraft:moss_block
execute if score #zs room matches 3 run fill 0 210 1 0 210 1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 202 13 19 202 18 minecraft:moss_block
execute if score #zs room matches 3 run fill 19 208 15 19 209 15 minecraft:moss_block
execute if score #zs room matches 3 run fill 19 208 14 19 210 15 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill 19 205 16 19 205 18 minecraft:stone
execute if score #zs room matches 3 run fill 19 210 5 19 210 8 minecraft:moss_block
execute if score #zs room matches 3 run fill 4 201 19 4 202 19 minecraft:cobblestone
execute if score #zs room matches 3 run fill 3 206 19 6 207 19 minecraft:stone
execute if score #zs room matches 3 run fill 6 206 19 10 206 19 minecraft:stone
execute if score #zs room matches 3 run fill 4 206 19 6 206 19 minecraft:stone
execute if score #zs room matches 3 run fill 8 208 19 9 209 19 minecraft:moss_block
execute if score #zs room matches 3 run fill 4 208 19 9 209 19 minecraft:cobblestone
execute if score #zs room matches 3 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 -19 18 210 -1 minecraft:air
execute if score #zs room matches 3 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 0 18 210 18 minecraft:air
execute if score #zs room matches 3 run fill 6 201 -19 6 201 -19 minecraft:podzol
execute if score #zs room matches 3 run fill 12 201 -19 12 201 -19 minecraft:podzol
execute if score #zs room matches 3 run fill 5 201 -18 5 201 -18 minecraft:podzol
execute if score #zs room matches 3 run fill 13 201 -18 13 201 -18 minecraft:podzol
execute if score #zs room matches 3 run fill 4 201 -17 4 201 -13 minecraft:podzol
execute if score #zs room matches 3 run fill 14 201 -17 14 201 -13 minecraft:podzol
execute if score #zs room matches 3 run fill 6 201 -15 13 201 -15 minecraft:podzol
execute if score #zs room matches 3 run fill 5 201 -14 5 201 -12 minecraft:podzol
execute if score #zs room matches 3 run fill 5 201 -10 5 201 -2 minecraft:podzol
execute if score #zs room matches 3 run fill 3 201 -9 4 201 -3 minecraft:podzol
execute if score #zs room matches 3 run fill 2 201 -8 2 201 -4 minecraft:podzol
execute if score #zs room matches 3 run fill 1 201 -6 1 201 -6 minecraft:podzol
execute if score #zs room matches 3 run fill 6 201 -6 9 201 -6 minecraft:podzol
execute if score #zs room matches 3 run fill 6 201 -5 8 201 -5 minecraft:podzol
execute if score #zs room matches 3 run fill 14 201 7 18 201 8 minecraft:podzol
execute if score #zs room matches 3 run fill 14 201 9 14 201 11 minecraft:podzol
execute if score #zs room matches 3 run fill 15 201 11 18 201 11 minecraft:podzol
execute if score #zs room matches 3 run fill 7 201 -19 11 201 -18 minecraft:dirt
execute if score #zs room matches 3 run fill 7 202 -19 11 202 -18 minecraft:podzol
execute if score #zs room matches 3 run fill 6 201 -18 6 201 -16 minecraft:dirt
execute if score #zs room matches 3 run fill 6 202 -18 6 202 -16 minecraft:podzol
execute if score #zs room matches 3 run fill 12 201 -18 12 201 -16 minecraft:dirt
execute if score #zs room matches 3 run fill 12 202 -18 12 202 -16 minecraft:podzol
execute if score #zs room matches 3 run fill 5 201 -17 5 201 -15 minecraft:dirt
execute if score #zs room matches 3 run fill 5 202 -17 5 202 -15 minecraft:podzol
execute if score #zs room matches 3 run fill 13 201 -17 13 201 -16 minecraft:dirt
execute if score #zs room matches 3 run fill 13 202 -17 13 202 -16 minecraft:podzol
execute if score #zs room matches 3 run fill 7 201 -16 11 201 -16 minecraft:dirt
execute if score #zs room matches 3 run fill 7 202 -16 11 202 -16 minecraft:podzol
execute if score #zs room matches 3 run fill 15 201 9 18 201 10 minecraft:dirt
execute if score #zs room matches 3 run fill 15 202 9 18 202 10 minecraft:podzol
execute if score #zs room matches 3 run fill 7 201 -17 11 202 -17 minecraft:dirt
execute if score #zs room matches 3 run fill 7 203 -17 11 203 -17 minecraft:podzol
execute if score #zs room matches 3 run fill 3 201 6 4 205 7 minecraft:stone
execute if score #zs room matches 3 run fill 3 206 6 4 206 7 minecraft:podzol
execute if score #zs room matches 3 run fill 18 201 -19 18 207 -19 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 18 208 -19 18 208 -19 minecraft:podzol
execute if score #zs room matches 3 run fill 18 201 -18 18 207 -14 minecraft:stone
execute if score #zs room matches 3 run fill 18 208 -18 18 208 -14 minecraft:podzol
execute if score #zs room matches 3 positioned 18 201 -9 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 3 positioned 15 202 7 run function rlk:room/prop/f_bush_b
execute if score #zs room matches 3 positioned 12 201 1 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned 11 201 -12 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned 1 201 -12 run function rlk:room/prop/f_moss
execute if score #zs room matches 3 positioned 6 201 4 run function rlk:room/prop/f_moss
execute if score #zs room matches 3 positioned 2 201 -12 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned 3 201 -18 run function rlk:room/prop/f_moss
execute if score #zs room matches 3 positioned 2 201 -15 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned 2 202 -4 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned 11 204 -17 run function rlk:room/prop/f_moss
execute if score #zs room matches 3 positioned 16 201 17 run function rlk:room/prop/f_grass
execute if score #zs room matches 4 positioned 9 201 5 run function rlk:room/prop/f_tree_a
return 4
