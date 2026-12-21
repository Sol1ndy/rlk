# 구역 건설 (normal19_5, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 0 -40 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 0 -21 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 19 -21 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 1 -21 208 18 minecraft:air
execute if score #zs room matches 1 run fill -39 209 1 -21 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -1 201 0 -1 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -20 201 0 -2 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -20 201 19 -2 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -20 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 3 run fill -20 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -36 200 12 -32 200 13 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -10 200 16 -8 200 17 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -40 202 12 -40 205 16 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill -40 205 3 -40 208 3 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill -40 209 13 -40 210 15 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -40 207 15 -40 208 17 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill -26 210 0 -26 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -30 210 0 -29 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -32 209 0 -27 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -27 205 19 -26 208 19 minecraft:moss_block
execute if score #zs room matches 3 run fill -25 201 19 -25 210 19 minecraft:oak_log
execute if score #zs room matches 3 run fill -31 210 19 -26 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -38 210 19 -38 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -31 207 19 -31 208 19 minecraft:moss_block
execute if score #zs room matches 3 run fill -1 206 9 -1 207 10 minecraft:moss_block
execute if score #zs room matches 3 run fill -1 204 13 -1 204 16 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill -1 201 11 -1 210 11 minecraft:oak_log
execute if score #zs room matches 3 run fill -1 201 13 -1 210 13 minecraft:oak_log
execute if score #zs room matches 3 run fill -20 207 0 -16 210 0 minecraft:moss_block
execute if score #zs room matches 3 run fill -5 208 0 -5 209 0 minecraft:stone
execute if score #zs room matches 3 run fill -10 210 0 -9 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -5 209 0 -4 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -15 210 19 -11 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -12 208 19 -11 210 19 minecraft:moss_block
execute if score #zs room matches 3 run fill -16 208 19 -12 208 19 minecraft:moss_block
execute if score #zs room matches 3 run fill -9 210 19 -5 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -10 207 19 -6 207 19 minecraft:stone
execute if score #zs room matches 3 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 0 -21 210 0 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 19 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 1 -21 210 18 minecraft:air
execute if score #zs room matches 3 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -20 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -20 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -20 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 3 run fill -27 201 1 -26 201 2 minecraft:podzol
execute if score #zs room matches 3 run fill -17 201 1 -17 201 5 minecraft:podzol
execute if score #zs room matches 3 run fill -25 201 2 -25 201 5 minecraft:podzol
execute if score #zs room matches 3 run fill -4 201 2 -2 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill -26 201 3 -26 201 4 minecraft:podzol
execute if score #zs room matches 4 run fill -24 201 4 -24 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 4 -18 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -23 201 5 -19 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 6 -5 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 8 -2 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 14 -15 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill -22 201 15 -16 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 15 -14 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -22 201 16 -22 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -25 201 1 -18 201 1 minecraft:dirt
execute if score #zs room matches 4 run fill -25 202 1 -18 202 1 minecraft:podzol
execute if score #zs room matches 4 run fill -24 201 2 -18 201 3 minecraft:dirt
execute if score #zs room matches 4 run fill -24 202 2 -18 202 3 minecraft:podzol
execute if score #zs room matches 4 run fill -23 201 4 -19 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill -23 202 4 -19 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill -21 201 16 -15 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill -21 202 16 -15 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill -32 201 7 -31 206 8 minecraft:stone
execute if score #zs room matches 4 run fill -32 207 7 -31 207 8 minecraft:podzol
execute if score #zs room matches 4 run fill -12 186 9 -4 199 15 minecraft:stone
execute if score #zs room matches 5 run fill -30 186 11 -25 199 19 minecraft:stone
execute if score #zs room matches 5 run fill -11 186 10 -5 186 14 minecraft:moss_block
execute if score #zs room matches 5 run fill -11 187 10 -5 188 14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -11 189 10 -5 201 14 minecraft:air
execute if score #zs room matches 6 run fill -29 186 12 -26 186 18 minecraft:moss_block
execute if score #zs room matches 6 run fill -29 187 12 -26 188 18 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 6 run fill -29 189 12 -26 201 18 minecraft:air
execute if score #zs room matches 6 positioned -9 202 7 run function rlk:room/prop/f_stump
execute if score #zs room matches 6 positioned -11 201 17 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 6 positioned -33 201 15 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 6 positioned -27 201 9 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 6 positioned -15 201 7 run function rlk:room/prop/f_log_x
execute if score #zs room matches 6 positioned -34 201 13 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 6 positioned -4 202 4 run function rlk:room/prop/f_ruin_a
execute if score #zs room matches 6 positioned -19 203 3 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned -24 203 1 run function rlk:room/prop/f_flower
execute if score #zs room matches 6 positioned -11 201 14 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned -20 201 7 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned -20 203 1 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned -10 201 4 run function rlk:room/prop/f_moss
execute if score #zs room matches 6 positioned -14 201 4 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned -20 201 10 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned -28 201 18 run function rlk:room/prop/f_flower
execute if score #zs room matches 6 positioned -35 201 5 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned -7 201 16 run function rlk:room/prop/f_grass
execute if score #zs room matches 7 positioned -32 201 11 run function rlk:room/prop/f_tree_a
return 7
