# 구역 건설 (levelup8_2, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 0 -41 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 0 -60 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 0 -41 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 19 -41 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 1 -41 208 18 minecraft:air
execute if score #zs room matches 1 run fill -59 209 1 -41 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -21 201 0 -21 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -40 201 0 -22 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -40 201 19 -22 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -40 201 1 -22 208 18 minecraft:air
execute if score #zs room matches 3 run fill -40 209 1 -22 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -31 200 12 -30 200 13 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -25 200 17 -24 200 18 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -39 200 8 -37 200 11 minecraft:moss_block
execute if score #zs room matches 3 run fill -25 200 14 -22 200 15 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -60 208 14 -60 210 16 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill -60 208 4 -60 208 5 minecraft:cobblestone
execute if score #zs room matches 3 run fill -60 202 14 -60 203 18 minecraft:cobblestone
execute if score #zs room matches 3 run fill -60 201 4 -60 203 8 minecraft:moss_block
execute if score #zs room matches 3 run fill -60 206 0 -60 206 1 minecraft:moss_block
execute if score #zs room matches 3 run fill -60 201 13 -60 210 13 minecraft:oak_log
execute if score #zs room matches 3 run fill -56 210 0 -53 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -44 202 0 -42 203 0 minecraft:moss_block
execute if score #zs room matches 3 run fill -48 203 0 -44 205 0 minecraft:cobblestone
execute if score #zs room matches 3 run fill -43 206 0 -41 209 0 minecraft:stone
execute if score #zs room matches 3 run fill -58 201 19 -58 210 19 minecraft:oak_log
execute if score #zs room matches 3 run fill -59 210 19 -56 210 19 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill -53 207 19 -51 208 19 minecraft:stone
execute if score #zs room matches 3 run fill -48 202 19 -45 205 19 minecraft:stone
execute if score #zs room matches 3 run fill -21 201 6 -21 201 7 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill -21 208 16 -21 208 19 minecraft:moss_block
execute if score #zs room matches 3 run fill -21 201 14 -21 210 14 minecraft:oak_log
execute if score #zs room matches 3 run fill -22 203 0 -21 206 0 minecraft:stone
execute if score #zs room matches 3 run fill -37 207 0 -32 210 0 minecraft:stone
execute if score #zs room matches 3 run fill -34 201 0 -34 210 0 minecraft:oak_log
execute if score #zs room matches 3 run fill -36 201 0 -34 201 0 minecraft:cobblestone
execute if score #zs room matches 3 run fill -33 201 0 -33 210 0 minecraft:oak_log
execute if score #zs room matches 3 run fill -31 201 0 -31 210 0 minecraft:oak_log
execute if score #zs room matches 3 run fill -32 210 19 -29 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -30 210 19 -30 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -33 208 19 -33 210 19 minecraft:moss_block
execute if score #zs room matches 3 run fill -29 208 19 -24 210 19 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill -26 204 19 -22 204 19 minecraft:stone
execute if score #zs room matches 3 run fill -23 201 19 -22 204 19 minecraft:stone
execute if score #zs room matches 3 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 0 -41 210 0 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 19 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 1 -41 210 18 minecraft:air
execute if score #zs room matches 4 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 19 -22 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 1 -22 210 18 minecraft:air
execute if score #zs room matches 4 run fill -44 201 1 -43 201 1 minecraft:podzol
execute if score #zs room matches 4 run fill -39 201 1 -37 201 1 minecraft:podzol
execute if score #zs room matches 4 run fill -44 201 2 -44 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -38 201 2 -37 201 2 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 3 -37 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -43 201 5 -38 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -45 201 6 -45 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill -35 201 6 -30 201 6 minecraft:podzol
execute if score #zs room matches 4 run fill -35 201 7 -35 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill -31 201 7 -30 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill -32 201 9 -31 201 9 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 10 -32 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill -47 201 12 -45 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill -47 201 14 -47 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill -45 201 14 -45 201 14 minecraft:podzol
execute if score #zs room matches 4 run fill -44 201 15 -42 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill -40 201 15 -36 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill -42 201 16 -41 201 16 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 16 -36 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -42 201 17 -42 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -51 201 18 -48 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -42 201 1 -40 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill -42 202 1 -40 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill -43 201 2 -43 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill -43 202 2 -43 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill -39 201 2 -39 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill -39 202 2 -39 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill -38 201 3 -38 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill -38 202 3 -38 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 7 -32 201 7 minecraft:dirt
execute if score #zs room matches 4 run fill -34 202 7 -32 202 7 minecraft:podzol
execute if score #zs room matches 4 run fill -32 201 8 -32 201 8 minecraft:dirt
execute if score #zs room matches 4 run fill -32 202 8 -32 202 8 minecraft:podzol
execute if score #zs room matches 4 run fill -46 201 14 -46 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill -46 202 14 -46 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill -45 201 15 -45 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill -45 202 15 -45 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill -44 201 16 -43 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill -44 202 16 -43 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill -40 201 16 -37 201 16 minecraft:dirt
execute if score #zs room matches 4 run fill -40 202 16 -37 202 16 minecraft:podzol
execute if score #zs room matches 4 run fill -41 201 17 -40 201 17 minecraft:dirt
execute if score #zs room matches 4 run fill -41 202 17 -40 202 17 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 17 -37 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill -37 202 17 -37 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill -47 201 18 -47 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill -47 202 18 -47 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill -41 201 18 -41 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill -41 202 18 -41 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill -39 201 17 -38 202 18 minecraft:dirt
execute if score #zs room matches 4 run fill -39 203 17 -38 203 18 minecraft:podzol
execute if score #zs room matches 4 run fill -40 201 18 -40 202 18 minecraft:dirt
execute if score #zs room matches 4 run fill -40 203 18 -40 203 18 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 8 -59 207 8 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -59 208 8 -59 208 8 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 3 -59 207 7 minecraft:stone
execute if score #zs room matches 4 run fill -59 208 3 -59 208 7 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 8 -33 207 9 minecraft:stone
execute if score #zs room matches 4 run fill -34 208 8 -33 208 9 minecraft:podzol
execute if score #zs room matches 4 run fill -55 186 8 -49 199 16 minecraft:stone
execute if score #zs room matches 5 run fill -60 186 13 -54 199 19 minecraft:stone
execute if score #zs room matches 5 run fill -55 186 15 -53 199 19 minecraft:stone
execute if score #zs room matches 5 run fill -54 186 9 -50 186 15 minecraft:moss_block
execute if score #zs room matches 6 run fill -54 187 9 -50 188 15 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 6 run fill -54 189 9 -50 201 15 minecraft:air
execute if score #zs room matches 6 run fill -59 186 14 -55 186 18 minecraft:moss_block
execute if score #zs room matches 6 run fill -59 187 14 -55 188 18 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 6 run fill -59 189 14 -55 201 18 minecraft:air
execute if score #zs room matches 6 run fill -54 186 16 -54 186 18 minecraft:moss_block
execute if score #zs room matches 6 run fill -54 187 16 -54 188 18 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 6 run fill -54 189 16 -54 201 18 minecraft:air
execute if score #zs room matches 6 positioned -28 201 8 run function rlk:room/prop/f_log_z
execute if score #zs room matches 6 positioned -37 202 15 run function rlk:room/prop/f_stump
execute if score #zs room matches 6 positioned -35 201 13 run function rlk:room/prop/f_stump
execute if score #zs room matches 6 positioned -58 201 8 run function rlk:room/prop/f_petal
execute if score #zs room matches 6 positioned -28 201 4 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned -59 201 12 run function rlk:room/prop/f_petal
execute if score #zs room matches 6 positioned -48 201 15 run function rlk:room/prop/f_petal
execute if score #zs room matches 6 positioned -45 202 13 run function rlk:room/prop/f_flower
execute if score #zs room matches 6 positioned -26 201 14 run function rlk:room/prop/f_flower
execute if score #zs room matches 6 positioned -34 201 12 run function rlk:room/prop/f_flower
execute if score #zs room matches 6 positioned -37 202 5 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned -51 201 17 run function rlk:room/prop/f_moss
execute if score #zs room matches 6 positioned -38 201 9 run function rlk:room/prop/f_petal
execute if score #zs room matches 7 positioned -54 201 6 run function rlk:room/prop/f_tree_b
return 7
