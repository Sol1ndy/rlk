# 구역 건설 (normal24_3, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -60 -41 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -60 -60 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 -60 -41 209 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 -41 -41 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 -59 -41 208 -42 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -59 -41 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -60 -21 200 -41 minecraft:podzol
execute if score #zs room matches 2 run fill -21 201 -60 -21 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -40 201 -60 -22 209 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -40 201 -59 -22 208 -41 minecraft:air
execute if score #zs room matches 2 run fill -40 209 -59 -22 209 -41 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill -40 201 -40 -40 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -21 201 -40 -21 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -39 201 -21 -22 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -39 201 -40 -22 208 -22 minecraft:air
execute if score #zs room matches 4 run fill -39 209 -40 -22 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -34 200 -47 -33 200 -46 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -42 200 -46 -40 200 -44 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -39 200 -30 -37 200 -28 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -46 200 -48 -42 200 -47 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -58 200 -55 -54 200 -54 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -38 200 -58 -35 200 -57 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -33 200 -30 -32 200 -27 minecraft:moss_block
execute if score #zs room matches 4 run fill -23 200 -28 -22 200 -26 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -60 208 -58 -60 209 -53 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 201 -45 -60 210 -45 minecraft:oak_log
execute if score #zs room matches 4 run fill -60 209 -52 -60 210 -47 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 201 -52 -60 203 -48 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 210 -59 -60 210 -55 minecraft:stone
execute if score #zs room matches 4 run fill -58 206 -60 -53 207 -60 minecraft:stone
execute if score #zs room matches 4 run fill -59 203 -60 -58 203 -60 minecraft:stone
execute if score #zs room matches 4 run fill -42 202 -60 -42 204 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill -43 201 -60 -42 202 -60 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -59 205 -60 -54 208 -60 minecraft:stone
execute if score #zs room matches 4 run fill -53 209 -41 -53 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -49 209 -41 -47 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -47 209 -41 -42 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 201 -50 -21 203 -49 minecraft:moss_block
execute if score #zs room matches 4 run fill -21 201 -51 -21 204 -47 minecraft:moss_block
execute if score #zs room matches 4 run fill -21 201 -60 -21 203 -57 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -33 209 -60 -33 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -37 205 -60 -35 208 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill -30 201 -60 -27 202 -60 minecraft:stone
execute if score #zs room matches 4 run fill -26 203 -60 -22 204 -60 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -36 209 -60 -35 209 -60 minecraft:cobblestone
execute if score #zs room matches 4 run fill -40 205 -40 -40 208 -39 minecraft:moss_block
execute if score #zs room matches 4 run fill -40 210 -28 -40 210 -23 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 201 -34 -40 201 -34 minecraft:moss_block
execute if score #zs room matches 4 run fill -40 203 -28 -40 206 -23 minecraft:moss_block
execute if score #zs room matches 4 run fill -21 209 -38 -21 209 -35 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -21 209 -35 -21 210 -33 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 210 -29 -21 210 -27 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 201 -31 -21 210 -31 minecraft:oak_log
execute if score #zs room matches 4 run fill -21 201 -39 -21 204 -36 minecraft:stone
execute if score #zs room matches 4 run fill -21 201 -38 -21 210 -38 minecraft:oak_log
execute if score #zs room matches 4 run fill -36 209 -21 -34 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -36 205 -21 -32 205 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill -35 203 -21 -33 203 -21 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -35 206 -21 -34 208 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill -31 209 -21 -28 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -36 208 -21 -35 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -60 210 -60 -60 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -60 -41 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -41 -41 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -59 -41 210 -42 minecraft:air
execute if score #zs room matches 4 run fill -21 210 -60 -21 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 -60 -22 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -59 -22 210 -41 minecraft:air
execute if score #zs room matches 5 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -21 -22 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -40 -22 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -50 201 -59 -50 201 -50 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -57 -59 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -47 -35 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -46 -37 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -45 -38 201 -39 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -45 -36 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -45 -28 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 -44 -28 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -42 -27 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -41 -26 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 -40 -25 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -39 -36 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -39 -30 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -38 -31 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -45 -35 201 -39 minecraft:dirt
execute if score #zs room matches 5 run fill -35 202 -45 -35 202 -39 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -44 -36 201 -40 minecraft:dirt
execute if score #zs room matches 5 run fill -36 202 -44 -36 202 -40 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -44 -30 201 -40 minecraft:dirt
execute if score #zs room matches 5 run fill -34 202 -44 -30 202 -40 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -39 -31 201 -39 minecraft:dirt
execute if score #zs room matches 5 run fill -34 202 -39 -31 202 -39 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -54 -36 205 -53 minecraft:stone
execute if score #zs room matches 5 run fill -37 206 -54 -36 206 -53 minecraft:podzol
execute if score #zs room matches 5 run fill -57 186 -60 -52 199 -50 minecraft:stone
execute if score #zs room matches 6 run fill -48 186 -60 -42 199 -56 minecraft:stone
execute if score #zs room matches 6 run fill -48 186 -54 -42 199 -48 minecraft:stone
execute if score #zs room matches 7 run fill -57 186 -48 -52 199 -41 minecraft:stone
execute if score #zs room matches 7 run fill -48 186 -46 -42 199 -41 minecraft:stone
execute if score #zs room matches 8 run fill -34 186 -36 -29 199 -30 minecraft:stone
execute if score #zs room matches 8 run fill -56 186 -59 -53 186 -51 minecraft:moss_block
execute if score #zs room matches 8 run fill -56 187 -59 -53 188 -51 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill -56 189 -59 -53 201 -51 minecraft:air
execute if score #zs room matches 9 run fill -47 186 -59 -43 186 -57 minecraft:moss_block
execute if score #zs room matches 9 run fill -47 187 -59 -43 188 -57 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill -47 189 -59 -43 201 -57 minecraft:air
execute if score #zs room matches 9 run fill -47 186 -53 -43 186 -49 minecraft:moss_block
execute if score #zs room matches 9 run fill -47 187 -53 -43 188 -49 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill -47 189 -53 -43 201 -49 minecraft:air
execute if score #zs room matches 9 run fill -56 186 -47 -53 186 -42 minecraft:moss_block
execute if score #zs room matches 10 run fill -56 187 -47 -53 188 -42 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 10 run fill -56 189 -47 -53 201 -42 minecraft:air
execute if score #zs room matches 10 run fill -47 186 -45 -43 186 -42 minecraft:moss_block
execute if score #zs room matches 10 run fill -47 187 -45 -43 188 -42 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 10 run fill -47 189 -45 -43 201 -42 minecraft:air
execute if score #zs room matches 10 run fill -33 186 -35 -30 186 -31 minecraft:moss_block
execute if score #zs room matches 10 run fill -33 187 -35 -30 188 -31 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 10 run fill -33 189 -35 -30 201 -31 minecraft:air
execute if score #zs room matches 10 positioned -32 201 -36 run function rlk:room/prop/f_stump
execute if score #zs room matches 10 positioned -41 201 -55 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 10 positioned -40 201 -44 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 10 positioned -50 202 -56 run function rlk:room/prop/f_stump
execute if score #zs room matches 10 positioned -35 203 -40 run function rlk:room/prop/f_bush_b
execute if score #zs room matches 10 positioned -37 202 -38 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 10 positioned -53 201 -43 run function rlk:room/prop/f_petal
execute if score #zs room matches 10 positioned -31 201 -36 run function rlk:room/prop/f_flower
execute if score #zs room matches 10 positioned -33 202 -38 run function rlk:room/prop/f_moss
execute if score #zs room matches 10 positioned -23 201 -42 run function rlk:room/prop/f_moss
execute if score #zs room matches 10 positioned -27 201 -32 run function rlk:room/prop/f_flower
execute if score #zs room matches 10 positioned -52 201 -46 run function rlk:room/prop/f_moss
execute if score #zs room matches 10 positioned -22 201 -40 run function rlk:room/prop/f_flower
execute if score #zs room matches 10 positioned -46 201 -43 run function rlk:room/prop/f_moss
execute if score #zs room matches 10 positioned -58 201 -45 run function rlk:room/prop/f_flower
execute if score #zs room matches 10 positioned -56 201 -42 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned -44 201 -53 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned -25 201 -25 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned -27 201 -57 run function rlk:room/prop/f_petal
execute if score #zs room matches 10 positioned -41 201 -52 run function rlk:room/prop/f_flower
execute if score #zs room matches 10 positioned -22 201 -41 run function rlk:room/prop/f_flower
execute if score #zs room matches 11 positioned -34 201 -27 run function rlk:room/prop/f_tree_a
execute if score #zs room matches 11 positioned -39 201 -50 run function rlk:room/prop/f_tree_a
return 11
