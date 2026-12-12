# 구역 건설 (normal16_6, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -60 -1 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -60 -20 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -1 201 -60 -1 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -60 -2 209 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -59 -2 208 -41 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -59 -2 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill -20 201 -40 -20 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 201 -21 -1 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 201 -40 -1 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -40 -1 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill 19 201 -40 19 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 0 201 -40 18 209 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 0 201 -39 18 208 -21 minecraft:air
execute if score #zs room matches 3 run fill 0 209 -39 18 209 -21 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 4 run fill 0 201 -20 0 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 19 201 -20 19 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 1 201 -1 18 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 1 201 -20 18 208 -2 minecraft:air
execute if score #zs room matches 5 run fill 1 209 -20 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 8 200 -24 11 200 -23 minecraft:moss_block
execute if score #zs room matches 5 run fill 2 200 -20 3 200 -17 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -15 200 -24 -11 200 -22 minecraft:moss_block
execute if score #zs room matches 5 run fill -2 200 -37 0 200 -34 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 14 200 -37 18 200 -36 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -17 200 -26 -14 200 -23 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -20 210 -55 -20 210 -51 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 201 -60 -20 210 -60 minecraft:oak_log
execute if score #zs room matches 5 run fill -20 207 -56 -20 210 -53 minecraft:moss_block
execute if score #zs room matches 5 run fill -1 201 -51 -1 210 -51 minecraft:oak_log
execute if score #zs room matches 5 run fill -1 210 -57 -1 210 -53 minecraft:cobblestone
execute if score #zs room matches 5 run fill -1 201 -59 -1 210 -59 minecraft:oak_log
execute if score #zs room matches 5 run fill -1 208 -50 -1 209 -45 minecraft:cobblestone
execute if score #zs room matches 5 run fill -1 209 -45 -1 210 -43 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -4 202 -60 -2 204 -60 minecraft:stone
execute if score #zs room matches 5 run fill -6 210 -60 -3 210 -60 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -16 208 -60 -13 209 -60 minecraft:moss_block
execute if score #zs room matches 5 run fill -16 201 -60 -16 210 -60 minecraft:oak_log
execute if score #zs room matches 5 run fill -20 210 -39 -20 210 -35 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 201 -30 -20 203 -26 minecraft:stone
execute if score #zs room matches 5 run fill -20 201 -23 -20 203 -22 minecraft:moss_block
execute if score #zs room matches 5 run fill -18 204 -21 -13 205 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill -5 202 -21 -2 202 -21 minecraft:stone
execute if score #zs room matches 5 run fill -12 201 -21 -12 210 -21 minecraft:oak_log
execute if score #zs room matches 5 run fill -10 203 -21 -7 204 -21 minecraft:cobblestone
execute if score #zs room matches 5 run fill -8 201 -21 -6 201 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill -19 205 -21 -15 205 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill 19 204 -22 19 204 -21 minecraft:cobblestone
execute if score #zs room matches 5 run fill 19 210 -29 19 210 -24 minecraft:cobblestone
execute if score #zs room matches 5 run fill 19 210 -26 19 210 -23 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 210 -32 19 210 -30 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 201 -38 19 201 -36 minecraft:stone
execute if score #zs room matches 5 run fill 6 201 -40 6 210 -40 minecraft:oak_log
execute if score #zs room matches 5 run fill 5 203 -40 10 206 -40 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 6 201 -40 8 204 -40 minecraft:moss_block
execute if score #zs room matches 5 run fill 19 210 -40 19 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 201 -40 5 204 -40 minecraft:stone
execute if score #zs room matches 5 run fill 7 210 -40 9 210 -40 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 0 202 -16 0 203 -14 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 203 -11 0 206 -10 minecraft:stone
execute if score #zs room matches 5 run fill 0 210 -4 0 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 210 -9 0 210 -7 minecraft:stone
execute if score #zs room matches 5 run fill 19 203 -17 19 204 -17 minecraft:stone
execute if score #zs room matches 5 run fill 19 201 -14 19 202 -11 minecraft:stone
execute if score #zs room matches 5 run fill 19 209 -4 19 210 -4 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 210 -17 19 210 -12 minecraft:stone
execute if score #zs room matches 5 run fill 2 209 -1 4 210 -1 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 16 209 -1 18 210 -1 minecraft:cobblestone
execute if score #zs room matches 5 run fill 5 206 -1 7 207 -1 minecraft:cobblestone
execute if score #zs room matches 5 run fill 17 204 -1 19 205 -1 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 14 207 -1 19 208 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill -20 210 -60 -20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -59 -2 210 -41 minecraft:air
execute if score #zs room matches 5 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -21 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -40 -1 210 -22 minecraft:air
execute if score #zs room matches 5 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 -39 18 210 -21 minecraft:air
execute if score #zs room matches 5 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -20 18 210 -2 minecraft:air
execute if score #zs room matches 5 run fill -9 201 -46 -9 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -45 -10 201 -45 minecraft:podzol
execute if score #zs room matches 6 run fill -8 201 -45 -7 201 -45 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 -44 -11 201 -44 minecraft:podzol
execute if score #zs room matches 6 run fill -7 201 -44 -6 201 -44 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 -43 -12 201 -43 minecraft:podzol
execute if score #zs room matches 6 run fill -6 201 -43 -6 201 -40 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 -42 -16 201 -42 minecraft:podzol
execute if score #zs room matches 6 run fill -14 201 -42 -12 201 -42 minecraft:podzol
execute if score #zs room matches 6 run fill -5 201 -42 -5 201 -42 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 -41 -18 201 -40 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 -41 -12 201 -40 minecraft:podzol
execute if score #zs room matches 6 run fill -11 201 -40 -11 201 -37 minecraft:podzol
execute if score #zs room matches 6 run fill -7 201 -40 -7 201 -39 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 -39 -19 201 -37 minecraft:podzol
execute if score #zs room matches 6 run fill -10 201 -39 -8 201 -39 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 -38 -18 201 -36 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 -38 -12 201 -36 minecraft:podzol
execute if score #zs room matches 6 run fill -9 201 -38 -9 201 -38 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 -36 -16 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -14 201 -36 -13 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 -35 -15 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 -33 4 201 -33 minecraft:podzol
execute if score #zs room matches 6 run fill 0 201 -32 3 201 -32 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 -32 6 201 -32 minecraft:podzol
execute if score #zs room matches 6 run fill -1 201 -31 2 201 -23 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 -31 7 201 -28 minecraft:podzol
execute if score #zs room matches 6 run fill -2 201 -30 -2 201 -24 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 -30 3 201 -21 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 -30 5 201 -28 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 -30 8 201 -28 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 -29 4 201 -21 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 -28 9 201 -28 minecraft:podzol
execute if score #zs room matches 6 run fill -3 201 -26 -3 201 -26 minecraft:podzol
execute if score #zs room matches 6 run fill 0 201 -22 2 201 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 -21 2 201 -21 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 -17 10 201 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 11 201 -16 12 201 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 13 201 -15 13 201 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 -13 8 201 -11 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 -10 8 201 -9 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 -8 8 201 -8 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 -7 8 201 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 14 201 -4 16 201 -3 minecraft:podzol
execute if score #zs room matches 6 run fill 14 201 -2 15 201 -2 minecraft:podzol
execute if score #zs room matches 6 run fill -10 201 -44 -8 201 -40 minecraft:dirt
execute if score #zs room matches 6 run fill -10 202 -44 -8 202 -40 minecraft:podzol
execute if score #zs room matches 6 run fill -11 201 -43 -11 201 -41 minecraft:dirt
execute if score #zs room matches 6 run fill -11 202 -43 -11 202 -41 minecraft:podzol
execute if score #zs room matches 6 run fill -7 201 -43 -7 201 -41 minecraft:dirt
execute if score #zs room matches 6 run fill -7 202 -43 -7 202 -41 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 -42 -15 201 -36 minecraft:dirt
execute if score #zs room matches 6 run fill -15 202 -42 -15 202 -36 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 -41 -16 201 -37 minecraft:dirt
execute if score #zs room matches 6 run fill -17 202 -41 -16 202 -37 minecraft:podzol
execute if score #zs room matches 6 run fill -14 201 -41 -13 201 -37 minecraft:dirt
execute if score #zs room matches 6 run fill -14 202 -41 -13 202 -37 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 -39 -18 201 -39 minecraft:dirt
execute if score #zs room matches 6 run fill -18 202 -39 -18 202 -39 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 -39 -12 201 -39 minecraft:dirt
execute if score #zs room matches 6 run fill -12 202 -39 -12 202 -39 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 -39 4 205 -39 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 3 206 -39 4 206 -39 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 -38 2 205 -37 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 2 206 -38 2 206 -37 minecraft:podzol
execute if score #zs room matches 6 run fill -4 201 -51 -2 205 -46 minecraft:stone
execute if score #zs room matches 6 run fill -4 206 -51 -2 206 -46 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 -39 2 205 -39 minecraft:stone
execute if score #zs room matches 6 run fill 2 206 -39 2 206 -39 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 -38 4 205 -37 minecraft:stone
execute if score #zs room matches 6 run fill 3 206 -38 4 206 -37 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 -4 5 206 -2 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 5 207 -4 5 207 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 -32 4 206 -30 minecraft:stone
execute if score #zs room matches 6 run fill 4 207 -32 4 207 -30 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 -31 3 206 -31 minecraft:stone
execute if score #zs room matches 6 run fill 3 207 -31 3 207 -31 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 -31 5 206 -31 minecraft:stone
execute if score #zs room matches 6 run fill 5 207 -31 5 207 -31 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 -4 8 206 -2 minecraft:stone
execute if score #zs room matches 6 run fill 6 207 -4 8 207 -2 minecraft:podzol
execute if score #zs room matches 6 run fill -14 201 -50 -13 207 -50 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -14 208 -50 -13 208 -50 minecraft:podzol
execute if score #zs room matches 6 run fill -13 201 -49 -13 207 -49 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -13 208 -49 -13 208 -49 minecraft:podzol
execute if score #zs room matches 6 run fill -13 201 -51 -13 207 -51 minecraft:stone
execute if score #zs room matches 6 run fill -13 208 -51 -13 208 -51 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 -50 -12 207 -50 minecraft:stone
execute if score #zs room matches 6 run fill -12 208 -50 -12 208 -50 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 -45 -14 207 -44 minecraft:stone
execute if score #zs room matches 6 run fill -15 208 -45 -14 208 -44 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 -6 6 207 -5 minecraft:stone
execute if score #zs room matches 6 run fill 5 208 -6 6 208 -5 minecraft:podzol
execute if score #zs room matches 6 positioned 13 201 -17 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 6 positioned 16 201 -19 run function rlk:room/prop/f_ruin_a
execute if score #zs room matches 6 positioned -11 203 -42 run function rlk:room/prop/f_ruin_a
execute if score #zs room matches 6 positioned 7 201 -19 run function rlk:room/prop/f_stump
execute if score #zs room matches 6 positioned -9 201 -50 run function rlk:room/prop/f_rock_b
execute if score #zs room matches 6 positioned -2 201 -35 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 6 positioned 8 202 -30 run function rlk:room/prop/f_petal
execute if score #zs room matches 6 positioned -19 201 -35 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned -18 201 -47 run function rlk:room/prop/f_petal
execute if score #zs room matches 6 positioned 13 202 -7 run function rlk:room/prop/f_moss
execute if score #zs room matches 6 positioned -18 203 -39 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned 8 201 -37 run function rlk:room/prop/f_flower
execute if score #zs room matches 6 positioned 15 202 -4 run function rlk:room/prop/f_moss
execute if score #zs room matches 6 positioned 3 202 -32 run function rlk:room/prop/f_moss
execute if score #zs room matches 6 positioned 7 201 -27 run function rlk:room/prop/f_moss
execute if score #zs room matches 6 positioned 6 201 -17 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned -12 201 -25 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned 2 202 -26 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned -15 201 -46 run function rlk:room/prop/f_petal
execute if score #zs room matches 6 positioned 2 201 -34 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned 18 201 -10 run function rlk:room/prop/f_petal
execute if score #zs room matches 6 positioned 13 202 -6 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned 17 201 -3 run function rlk:room/prop/f_petal
execute if score #zs room matches 6 positioned 18 201 -8 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned -19 201 -48 run function rlk:room/prop/f_flower
execute if score #zs room matches 6 positioned 5 201 -14 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned 17 201 -14 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned 8 202 -28 run function rlk:room/prop/f_petal
execute if score #zs room matches 6 positioned -3 201 -23 run function rlk:room/prop/f_flower
execute if score #zs room matches 6 positioned -2 201 -44 run function rlk:room/prop/f_flower
return 7
