# 구역 건설 (levelup3_3, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -60 -41 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -60 -60 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -41 201 -60 -41 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 -60 -42 209 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 -59 -42 208 -41 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -59 -42 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 -40 -41 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill -60 201 -40 -60 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -59 201 -21 -41 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -59 201 -40 -41 208 -22 minecraft:air
execute if score #zs room matches 3 run fill -59 209 -40 -41 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill -21 201 -40 -21 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -40 201 -40 -22 209 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -40 201 -21 -22 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -40 201 -39 -22 208 -22 minecraft:air
execute if score #zs room matches 4 run fill -40 209 -39 -22 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -57 200 -29 -55 200 -28 minecraft:moss_block
execute if score #zs room matches 4 run fill -51 200 -31 -47 200 -30 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -44 200 -45 -42 200 -43 minecraft:moss_block
execute if score #zs room matches 4 run fill -51 200 -58 -50 200 -55 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -59 200 -27 -55 200 -26 minecraft:moss_block
execute if score #zs room matches 4 run fill -32 200 -33 -31 200 -31 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -60 205 -53 -60 205 -48 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 209 -44 -60 210 -42 minecraft:stone
execute if score #zs room matches 4 run fill -60 210 -49 -60 210 -47 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 210 -59 -60 210 -58 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 203 -46 -60 206 -43 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 201 -46 -60 204 -44 minecraft:moss_block
execute if score #zs room matches 4 run fill -41 201 -42 -41 210 -42 minecraft:oak_log
execute if score #zs room matches 4 run fill -41 203 -60 -41 205 -60 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -41 201 -56 -41 210 -56 minecraft:oak_log
execute if score #zs room matches 4 run fill -41 210 -47 -41 210 -42 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -41 207 -46 -41 208 -44 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -59 202 -60 -56 205 -60 minecraft:stone
execute if score #zs room matches 4 run fill -49 201 -60 -49 210 -60 minecraft:oak_log
execute if score #zs room matches 4 run fill -60 201 -60 -60 210 -60 minecraft:oak_log
execute if score #zs room matches 4 run fill -50 201 -60 -50 210 -60 minecraft:oak_log
execute if score #zs room matches 4 run fill -53 209 -60 -48 210 -60 minecraft:stone
execute if score #zs room matches 4 run fill -60 203 -38 -60 203 -35 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 210 -25 -60 210 -22 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 203 -33 -60 206 -29 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 201 -33 -60 210 -33 minecraft:oak_log
execute if score #zs room matches 4 run fill -60 203 -34 -60 206 -30 minecraft:stone
execute if score #zs room matches 4 run fill -60 202 -23 -60 204 -21 minecraft:stone
execute if score #zs room matches 4 run fill -57 201 -21 -57 210 -21 minecraft:oak_log
execute if score #zs room matches 4 run fill -50 206 -21 -50 207 -21 minecraft:stone
execute if score #zs room matches 4 run fill -54 201 -21 -54 210 -21 minecraft:oak_log
execute if score #zs room matches 4 run fill -56 210 -21 -55 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 207 -34 -21 208 -31 minecraft:stone
execute if score #zs room matches 4 run fill -21 208 -23 -21 209 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill -21 201 -38 -21 210 -38 minecraft:oak_log
execute if score #zs room matches 4 run fill -21 203 -35 -21 203 -32 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -34 209 -40 -30 210 -40 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -29 206 -40 -24 208 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill -30 201 -40 -25 202 -40 minecraft:stone
execute if score #zs room matches 4 run fill -34 201 -40 -30 203 -40 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -29 206 -21 -26 207 -21 minecraft:stone
execute if score #zs room matches 5 run fill -34 203 -21 -30 204 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill -24 204 -21 -21 207 -21 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -60 210 -60 -60 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -41 210 -60 -41 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -60 -42 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -59 -42 210 -41 minecraft:air
execute if score #zs room matches 5 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -21 -41 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -40 -41 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -40 -22 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -21 -22 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -39 -22 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -59 201 -59 -59 201 -58 minecraft:podzol
execute if score #zs room matches 5 run fill -53 201 -59 -52 201 -57 minecraft:podzol
execute if score #zs room matches 5 run fill -58 201 -56 -58 201 -55 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 -56 -53 201 -56 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 -55 -54 201 -55 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 -54 -55 201 -54 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 -49 -57 201 -40 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -48 -58 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 -48 -54 201 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -53 201 -47 -53 201 -44 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 -46 -52 201 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 -44 -50 201 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -43 -49 201 -40 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 -42 -56 201 -42 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 -42 -50 201 -42 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 -42 -48 201 -39 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 -40 -47 201 -39 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 -38 -57 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -38 -49 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -58 201 -37 -58 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 -36 -56 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 -36 -50 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 -35 -51 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -35 -49 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 -35 -38 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 -34 -55 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 -34 -43 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -34 -37 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 -33 -42 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -33 -38 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -33 -36 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -32 -35 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 -31 -44 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 -28 -43 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -28 -37 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 -27 -42 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -27 -38 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 -26 -44 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -41 201 -26 -39 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -58 201 -59 -54 201 -57 minecraft:dirt
execute if score #zs room matches 5 run fill -58 202 -59 -54 202 -57 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 -56 -55 201 -56 minecraft:dirt
execute if score #zs room matches 5 run fill -57 202 -56 -55 202 -56 minecraft:podzol
execute if score #zs room matches 5 run fill -53 201 -43 -53 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -53 202 -43 -53 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 -42 -54 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -55 202 -42 -54 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 -42 -51 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -52 202 -42 -51 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 -41 -56 201 -37 minecraft:dirt
execute if score #zs room matches 5 run fill -56 202 -41 -56 202 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 -41 -50 201 -37 minecraft:dirt
execute if score #zs room matches 5 run fill -50 202 -41 -50 202 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 -39 -57 201 -39 minecraft:dirt
execute if score #zs room matches 5 run fill -57 202 -39 -57 202 -39 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -39 -49 201 -39 minecraft:dirt
execute if score #zs room matches 5 run fill -49 202 -39 -49 202 -39 minecraft:podzol
execute if score #zs room matches 5 run fill -41 201 -33 -39 201 -27 minecraft:dirt
execute if score #zs room matches 5 run fill -41 202 -33 -39 202 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 -32 -42 201 -28 minecraft:dirt
execute if score #zs room matches 5 run fill -42 202 -32 -42 202 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -32 -38 201 -28 minecraft:dirt
execute if score #zs room matches 5 run fill -38 202 -32 -38 202 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 -31 -43 201 -29 minecraft:dirt
execute if score #zs room matches 5 run fill -43 202 -31 -43 202 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -31 -37 201 -29 minecraft:dirt
execute if score #zs room matches 5 run fill -37 202 -31 -37 202 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -56 -59 206 -53 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -59 207 -56 -59 207 -53 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -57 -59 206 -57 minecraft:stone
execute if score #zs room matches 5 run fill -59 207 -57 -59 207 -57 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -52 -59 206 -52 minecraft:stone
execute if score #zs room matches 5 run fill -59 207 -52 -59 207 -52 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -37 -49 207 -37 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -49 208 -37 -49 208 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 -38 -47 207 -37 minecraft:stone
execute if score #zs room matches 5 run fill -48 208 -38 -47 208 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -36 -48 207 -36 minecraft:stone
execute if score #zs room matches 5 run fill -49 208 -36 -48 208 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -35 -35 207 -34 minecraft:stone
execute if score #zs room matches 5 run fill -36 208 -35 -35 208 -34 minecraft:podzol
execute if score #zs room matches 5 positioned -49 201 -50 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 5 positioned -22 201 -24 run function rlk:room/prop/f_stump
execute if score #zs room matches 5 positioned -40 203 -32 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 5 positioned -45 201 -50 run function rlk:room/prop/f_log_z
execute if score #zs room matches 5 positioned -54 201 -49 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 5 positioned -45 201 -47 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -59 202 -39 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned -59 202 -43 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -38 202 -34 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -46 201 -30 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -32 201 -22 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -28 201 -32 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -42 201 -55 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned -26 201 -31 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -42 201 -49 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -47 201 -46 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -56 203 -37 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned -28 201 -25 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -42 201 -50 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned -57 202 -46 run function rlk:room/prop/f_tree_a
execute if score #zs room matches 6 positioned -51 201 -52 run function rlk:room/prop/f_tree_a
execute if score #zs room matches 6 positioned -31 201 -36 run function rlk:room/prop/f_tree_a
execute if score #zs room matches 6 positioned -55 201 -27 run function rlk:room/prop/f_tree_a
execute if score #zs room matches 6 positioned -54 203 -38 run function rlk:room/prop/f_tree_b
execute if score #zs room matches 6 positioned -32 201 -33 run function rlk:room/prop/f_tree_b
execute if score #zs room matches 6 positioned -56 201 -27 run function rlk:room/prop/f_petal
return 6
