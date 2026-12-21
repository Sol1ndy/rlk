# 구역 건설 (normal17_4, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -20 -60 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -41 201 -20 -41 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 -20 -42 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 -19 -42 208 -1 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -19 -42 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 0 -41 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -60 201 0 -60 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -59 201 19 -41 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -59 201 0 -41 208 18 minecraft:air
execute if score #zs room matches 2 run fill -59 209 0 -41 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill -21 201 0 -21 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -40 201 0 -22 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -40 201 19 -22 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -40 201 1 -22 208 18 minecraft:air
execute if score #zs room matches 4 run fill -40 209 1 -22 209 18 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -47 200 1 -44 200 3 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -37 200 7 -34 200 8 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -40 200 12 -37 200 15 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -28 200 1 -26 200 4 minecraft:moss_block
execute if score #zs room matches 4 run fill -47 200 1 -46 200 2 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -45 200 -2 -42 200 0 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -58 200 10 -55 200 11 minecraft:moss_block
execute if score #zs room matches 4 run fill -55 200 12 -53 200 14 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -60 204 -13 -60 207 -13 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 201 -4 -60 202 -1 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -60 201 -13 -60 201 -10 minecraft:moss_block
execute if score #zs room matches 4 run fill -41 201 -15 -41 210 -15 minecraft:oak_log
execute if score #zs room matches 4 run fill -41 204 -16 -41 207 -12 minecraft:cobblestone
execute if score #zs room matches 4 run fill -41 205 -4 -41 206 -4 minecraft:stone
execute if score #zs room matches 4 run fill -41 206 -15 -41 208 -11 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -41 201 -13 -41 203 -13 minecraft:moss_block
execute if score #zs room matches 4 run fill -41 209 -20 -41 210 -16 minecraft:moss_block
execute if score #zs room matches 4 run fill -57 201 -20 -57 210 -20 minecraft:oak_log
execute if score #zs room matches 4 run fill -49 209 -20 -44 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -58 201 -20 -55 204 -20 minecraft:stone
execute if score #zs room matches 4 run fill -60 207 7 -60 208 11 minecraft:stone
execute if score #zs room matches 4 run fill -60 209 11 -60 209 14 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -60 203 15 -60 204 15 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -60 202 14 -60 205 15 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 201 4 -60 210 4 minecraft:oak_log
execute if score #zs room matches 4 run fill -60 201 4 -60 210 4 minecraft:oak_log
execute if score #zs room matches 4 run fill -60 209 19 -57 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -49 209 19 -46 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -55 201 19 -55 210 19 minecraft:oak_log
execute if score #zs room matches 4 run fill -60 201 19 -60 210 19 minecraft:oak_log
execute if score #zs room matches 4 run fill -46 202 19 -42 202 19 minecraft:moss_block
execute if score #zs room matches 4 run fill -21 201 11 -21 202 16 minecraft:moss_block
execute if score #zs room matches 4 run fill -29 202 0 -29 202 0 minecraft:cobblestone
execute if score #zs room matches 4 run fill -27 201 0 -27 210 0 minecraft:oak_log
execute if score #zs room matches 4 run fill -28 207 0 -25 210 0 minecraft:moss_block
execute if score #zs room matches 4 run fill -32 209 0 -28 210 0 minecraft:stone
execute if score #zs room matches 4 run fill -39 210 0 -35 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -34 208 19 -34 210 19 minecraft:moss_block
execute if score #zs room matches 4 run fill -25 201 19 -22 201 19 minecraft:moss_block
execute if score #zs room matches 4 run fill -34 203 19 -29 203 19 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -41 210 -20 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -20 -42 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -19 -42 210 -1 minecraft:air
execute if score #zs room matches 4 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 19 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 0 -41 210 18 minecraft:air
execute if score #zs room matches 4 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 19 -22 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 1 -22 210 18 minecraft:air
execute if score #zs room matches 5 run fill -44 201 -17 -44 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 -16 -42 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -14 -45 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 -14 -42 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 -13 -49 201 -11 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -10 -48 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 -9 -42 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 10 -24 201 10 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 11 -33 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 11 -25 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 12 -32 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 12 -26 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 13 -45 201 14 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 13 -27 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 14 -42 201 14 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 15 -46 201 15 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 15 -41 201 15 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 16 -49 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill -41 201 16 -41 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill -40 201 18 -40 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 -14 -43 201 -10 minecraft:dirt
execute if score #zs room matches 5 run fill -44 202 -14 -43 202 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 -13 -45 201 -12 minecraft:dirt
execute if score #zs room matches 5 run fill -48 202 -13 -45 202 -12 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 -13 -42 201 -10 minecraft:dirt
execute if score #zs room matches 5 run fill -42 202 -13 -42 202 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 -11 -47 201 -11 minecraft:dirt
execute if score #zs room matches 5 run fill -48 202 -11 -47 202 -11 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 -10 -47 201 -10 minecraft:dirt
execute if score #zs room matches 5 run fill -47 202 -10 -47 202 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 11 -26 201 11 minecraft:dirt
execute if score #zs room matches 5 run fill -32 202 11 -26 202 11 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 12 -27 201 12 minecraft:dirt
execute if score #zs room matches 5 run fill -31 202 12 -27 202 12 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 15 -43 201 15 minecraft:dirt
execute if score #zs room matches 5 run fill -45 202 15 -43 202 15 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 16 -46 201 16 minecraft:dirt
execute if score #zs room matches 5 run fill -48 202 16 -46 202 16 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 16 -42 201 16 minecraft:dirt
execute if score #zs room matches 5 run fill -43 202 16 -42 202 16 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 17 -48 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill -48 202 17 -48 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 17 -42 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill -42 202 17 -42 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill -41 201 18 -41 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill -41 202 18 -41 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 16 -44 202 18 minecraft:dirt
execute if score #zs room matches 5 run fill -45 203 16 -44 203 18 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 17 -46 202 18 minecraft:dirt
execute if score #zs room matches 5 run fill -47 203 17 -46 203 18 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 17 -43 202 18 minecraft:dirt
execute if score #zs room matches 5 run fill -43 203 17 -43 203 18 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 -11 -45 207 -11 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -46 208 -11 -45 208 -11 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 -10 -45 207 -10 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -45 208 -10 -45 208 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 -10 -46 207 -10 minecraft:stone
execute if score #zs room matches 5 run fill -46 208 -10 -46 208 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 18 -49 207 18 minecraft:stone
execute if score #zs room matches 5 run fill -51 208 18 -49 208 18 minecraft:podzol
execute if score #zs room matches 5 run fill -50 186 -7 -41 199 0 minecraft:stone
execute if score #zs room matches 6 run fill -41 186 2 -35 199 8 minecraft:stone
execute if score #zs room matches 7 run fill -33 186 2 -27 199 8 minecraft:stone
execute if score #zs room matches 7 run fill -25 186 2 -21 199 8 minecraft:stone
execute if score #zs room matches 8 run fill -28 186 4 -24 199 8 minecraft:stone
execute if score #zs room matches 8 run fill -49 186 -6 -42 186 -1 minecraft:moss_block
execute if score #zs room matches 8 run fill -49 187 -6 -42 188 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill -49 189 -6 -42 201 -1 minecraft:air
execute if score #zs room matches 8 run fill -40 186 3 -36 186 7 minecraft:moss_block
execute if score #zs room matches 8 run fill -40 187 3 -36 188 7 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill -40 189 3 -36 201 7 minecraft:air
execute if score #zs room matches 9 run fill -32 186 3 -28 186 7 minecraft:moss_block
execute if score #zs room matches 9 run fill -32 187 3 -28 188 7 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill -32 189 3 -28 201 7 minecraft:air
execute if score #zs room matches 9 run fill -24 186 3 -22 186 7 minecraft:moss_block
execute if score #zs room matches 9 run fill -24 187 3 -22 188 7 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill -24 189 3 -22 201 7 minecraft:air
execute if score #zs room matches 9 run fill -27 186 5 -25 186 7 minecraft:moss_block
execute if score #zs room matches 9 run fill -27 187 5 -25 188 7 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill -27 189 5 -25 201 7 minecraft:air
execute if score #zs room matches 9 positioned -45 201 4 run function rlk:room/prop/f_ruin_a
execute if score #zs room matches 9 positioned -55 201 0 run function rlk:room/prop/f_log_x
execute if score #zs room matches 9 positioned -28 203 11 run function rlk:room/prop/f_stump
execute if score #zs room matches 9 positioned -33 201 8 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 9 positioned -43 204 18 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned -23 201 6 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned -35 201 13 run function rlk:room/prop/f_moss
execute if score #zs room matches 9 positioned -40 201 17 run function rlk:room/prop/f_moss
execute if score #zs room matches 9 positioned -48 202 -9 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned -51 201 -1 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned -41 201 12 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned -50 201 12 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned -44 201 6 run function rlk:room/prop/f_moss
execute if score #zs room matches 9 positioned -54 201 8 run function rlk:room/prop/f_petal
execute if score #zs room matches 9 positioned -48 201 -7 run function rlk:room/prop/f_moss
execute if score #zs room matches 9 positioned -42 201 8 run function rlk:room/prop/f_flower
execute if score #zs room matches 9 positioned -24 201 9 run function rlk:room/prop/f_grass
execute if score #zs room matches 9 positioned -47 201 2 run function rlk:room/prop/f_petal
execute if score #zs room matches 10 positioned -53 201 16 run function rlk:room/prop/f_tree_b
execute if score #zs room matches 10 positioned -52 201 4 run function rlk:room/prop/f_tree_a
execute if score #zs room matches 10 positioned -55 201 3 run function rlk:room/prop/f_tree_b
execute if score #zs room matches 10 positioned -39 201 10 run function rlk:room/prop/f_tree_a
execute if score #zs room matches 10 positioned -51 201 17 run function rlk:room/prop/f_grass
return 10
