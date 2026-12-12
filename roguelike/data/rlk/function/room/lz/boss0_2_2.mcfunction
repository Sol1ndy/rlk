# 구역 건설 (boss0_2, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -40 -40 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 -40 -21 209 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 -39 -21 208 -21 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -39 -21 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 -20 -40 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -39 201 -1 -21 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -39 201 -20 -21 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -20 -21 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill -1 201 -40 -1 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -20 201 -40 -2 209 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -20 201 -39 -2 208 -21 minecraft:air
execute if score #zs room matches 3 run fill -20 209 -39 -2 209 -21 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 -20 -1 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -20 201 -1 -2 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -20 201 -20 -2 208 -2 minecraft:air
execute if score #zs room matches 4 run fill -20 209 -20 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -13 200 -26 -12 200 -25 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -6 200 -12 -2 200 -11 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -26 200 -29 -24 200 -26 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -13 200 -13 -12 200 -11 minecraft:moss_block
execute if score #zs room matches 5 run fill -28 200 -10 -25 200 -9 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -27 200 -14 -26 200 -12 minecraft:moss_block
execute if score #zs room matches 5 run fill -26 200 -36 -25 200 -33 minecraft:moss_block
execute if score #zs room matches 5 run fill -22 200 -25 -18 200 -22 minecraft:moss_block
execute if score #zs room matches 5 run fill -6 200 -22 -5 200 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill -35 200 -34 -33 200 -32 minecraft:moss_block
execute if score #zs room matches 5 run fill -5 200 -23 -2 200 -22 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -38 200 -39 -37 200 -38 minecraft:moss_block
execute if score #zs room matches 5 run fill -36 200 -32 -33 200 -29 minecraft:moss_block
execute if score #zs room matches 5 run fill -4 200 -32 -2 200 -30 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -14 200 -14 -12 200 -13 minecraft:moss_block
execute if score #zs room matches 5 run fill -28 200 -30 -25 200 -28 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -40 208 -39 -40 210 -39 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 202 -34 -40 203 -29 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -40 210 -33 -40 210 -30 minecraft:stone
execute if score #zs room matches 5 run fill -40 210 -33 -40 210 -33 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -40 210 -34 -40 210 -31 minecraft:stone
execute if score #zs room matches 5 run fill -33 208 -40 -30 210 -40 minecraft:stone
execute if score #zs room matches 5 run fill -35 201 -40 -35 210 -40 minecraft:oak_log
execute if score #zs room matches 5 run fill -32 203 -40 -29 206 -40 minecraft:cobblestone
execute if score #zs room matches 5 run fill -27 201 -40 -27 210 -40 minecraft:oak_log
execute if score #zs room matches 5 run fill -30 205 -40 -26 205 -40 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 210 -5 -40 210 -3 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 210 -18 -40 210 -18 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -40 206 -3 -40 208 -3 minecraft:stone
execute if score #zs room matches 5 run fill -40 204 -8 -40 207 -3 minecraft:stone
execute if score #zs room matches 5 run fill -40 203 -18 -40 205 -15 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -40 209 -8 -40 210 -6 minecraft:stone
execute if score #zs room matches 5 run fill -39 202 -1 -37 205 -1 minecraft:cobblestone
execute if score #zs room matches 5 run fill -36 210 -1 -32 210 -1 minecraft:stone
execute if score #zs room matches 5 run fill -39 209 -1 -34 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -39 207 -1 -35 209 -1 minecraft:stone
execute if score #zs room matches 5 run fill -1 209 -36 -1 210 -35 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 210 -23 -1 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 201 -39 -1 210 -39 minecraft:oak_log
execute if score #zs room matches 5 run fill -1 209 -26 -1 210 -25 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 209 -36 -1 210 -36 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -10 202 -40 -7 202 -40 minecraft:moss_block
execute if score #zs room matches 5 run fill -19 210 -40 -15 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -12 207 -40 -7 207 -40 minecraft:moss_block
execute if score #zs room matches 5 run fill -11 201 -40 -7 202 -40 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -16 204 -40 -14 207 -40 minecraft:moss_block
execute if score #zs room matches 5 run fill -13 204 -40 -11 207 -40 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -1 210 -6 -1 210 -2 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 201 -17 -1 210 -17 minecraft:oak_log
execute if score #zs room matches 5 run fill -1 202 -10 -1 202 -9 minecraft:moss_block
execute if score #zs room matches 5 run fill -1 205 -6 -1 206 -2 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -4 203 -1 -2 206 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill -20 210 -1 -20 210 -1 minecraft:stone
execute if score #zs room matches 5 run fill -7 202 -1 -4 205 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill -17 209 -1 -13 210 -1 minecraft:stone
execute if score #zs room matches 5 run fill -9 210 -1 -6 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -8 210 -1 -8 210 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -40 -21 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -39 -21 210 -21 minecraft:air
execute if score #zs room matches 5 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -1 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -20 -21 210 -2 minecraft:air
execute if score #zs room matches 5 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -39 -2 210 -21 minecraft:air
execute if score #zs room matches 5 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -20 -2 210 -2 minecraft:air
execute if score #zs room matches 5 positioned -19 201 -27 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -10 201 -6 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned -21 201 -30 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -13 201 -38 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned -35 201 -18 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -30 201 -16 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -5 201 -3 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -8 201 -33 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -15 201 -32 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -3 201 -6 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned -3 201 -17 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned -20 201 -26 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -11 201 -8 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned -8 201 -15 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned -34 201 -39 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -10 201 -23 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -39 201 -3 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -35 201 -22 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -33 201 -4 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -8 201 -19 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -34 201 -13 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -13 201 -23 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -39 201 -21 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -9 201 -15 run function rlk:room/prop/f_petal
return 6
