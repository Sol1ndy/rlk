# 구역 건설 (boss1_2, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 5 run fill -12 200 -17 -9 200 -14 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -22 200 -19 -18 200 -17 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -35 200 -29 -31 200 -27 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -23 200 -15 -22 200 -12 minecraft:moss_block
execute if score #zs room matches 5 run fill -27 200 -19 -25 200 -16 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -30 200 -8 -29 200 -5 minecraft:moss_block
execute if score #zs room matches 5 run fill -30 200 -8 -27 200 -6 minecraft:moss_block
execute if score #zs room matches 5 run fill -18 200 -33 -15 200 -32 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -33 200 -10 -32 200 -7 minecraft:moss_block
execute if score #zs room matches 5 run fill -26 200 -14 -24 200 -11 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -12 200 -30 -9 200 -27 minecraft:moss_block
execute if score #zs room matches 5 run fill -32 200 -12 -30 200 -11 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -8 200 -15 -5 200 -13 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -7 200 -29 -3 200 -27 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -40 203 -22 -40 204 -21 minecraft:cobblestone
execute if score #zs room matches 5 run fill -40 207 -30 -40 209 -25 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -40 209 -40 -40 210 -36 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 210 -30 -40 210 -25 minecraft:stone
execute if score #zs room matches 5 run fill -40 205 -32 -40 207 -27 minecraft:cobblestone
execute if score #zs room matches 5 run fill -31 204 -40 -28 207 -40 minecraft:cobblestone
execute if score #zs room matches 5 run fill -38 207 -40 -34 210 -40 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 205 -40 -35 208 -40 minecraft:stone
execute if score #zs room matches 5 run fill -30 209 -40 -27 210 -40 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 210 -16 -40 210 -12 minecraft:cobblestone
execute if score #zs room matches 5 run fill -40 201 -17 -40 210 -17 minecraft:oak_log
execute if score #zs room matches 5 run fill -40 207 -8 -40 209 -8 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -40 209 -6 -40 210 -2 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -39 201 -1 -36 202 -1 minecraft:cobblestone
execute if score #zs room matches 5 run fill -40 209 -1 -40 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -37 201 -1 -37 210 -1 minecraft:oak_log
execute if score #zs room matches 5 run fill -29 204 -1 -25 204 -1 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -1 204 -24 -1 204 -24 minecraft:moss_block
execute if score #zs room matches 5 run fill -1 209 -24 -1 210 -22 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 208 -27 -1 209 -26 minecraft:moss_block
execute if score #zs room matches 5 run fill -1 207 -33 -1 210 -30 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -1 204 -31 -1 206 -31 minecraft:moss_block
execute if score #zs room matches 5 run fill -1 206 -22 -1 208 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill -18 201 -40 -18 210 -40 minecraft:oak_log
execute if score #zs room matches 5 run fill -11 209 -40 -9 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -7 208 -40 -2 209 -40 minecraft:cobblestone
execute if score #zs room matches 5 run fill -6 201 -40 -3 201 -40 minecraft:stone
execute if score #zs room matches 5 run fill -1 203 -16 -1 205 -15 minecraft:moss_block
execute if score #zs room matches 5 run fill -1 201 -19 -1 210 -19 minecraft:oak_log
execute if score #zs room matches 5 run fill -1 206 -13 -1 208 -10 minecraft:moss_block
execute if score #zs room matches 5 run fill -1 201 -12 -1 204 -10 minecraft:moss_block
execute if score #zs room matches 5 run fill -1 209 -17 -1 210 -16 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 207 -18 -1 210 -13 minecraft:cobblestone
execute if score #zs room matches 5 run fill -14 208 -1 -14 210 -1 minecraft:cobblestone
execute if score #zs room matches 5 run fill -14 201 -1 -14 210 -1 minecraft:oak_log
execute if score #zs room matches 5 run fill -20 208 -1 -17 210 -1 minecraft:cobblestone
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
execute if score #zs room matches 5 positioned -13 201 -4 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned -11 201 -19 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -26 201 -9 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -6 201 -21 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -34 201 -8 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -37 201 -14 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -30 201 -29 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -14 201 -15 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -34 201 -17 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -30 201 -10 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned -19 201 -20 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -16 201 -29 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -19 201 -34 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -10 201 -19 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -8 201 -27 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned -23 201 -38 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned -8 201 -14 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -14 201 -17 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned -35 201 -4 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned -19 201 -6 run function rlk:room/prop/f_petal
return 6
