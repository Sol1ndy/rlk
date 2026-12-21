# 구역 건설 (normal11_4, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -60 -41 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -60 -60 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 -60 -41 209 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 -41 -41 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 -59 -41 208 -42 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -59 -41 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -60 -21 200 -41 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 -60 -21 209 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -40 201 -41 -21 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -40 201 -59 -21 208 -42 minecraft:air
execute if score #zs room matches 2 run fill -40 209 -59 -21 209 -42 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 -60 -1 200 -41 minecraft:podzol
execute if score #zs room matches 3 run fill -1 201 -60 -1 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -20 201 -60 -2 209 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -20 201 -59 -2 208 -41 minecraft:air
execute if score #zs room matches 4 run fill -20 209 -59 -2 209 -41 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 4 run fill -20 201 -40 -20 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -1 201 -40 -1 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -19 201 -21 -2 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -19 201 -40 -2 208 -22 minecraft:air
execute if score #zs room matches 5 run fill -19 209 -40 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -40 200 -54 -38 200 -53 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -15 200 -47 -13 200 -46 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -13 200 -26 -11 200 -25 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -7 200 -46 -4 200 -43 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -23 200 -58 -22 200 -56 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -22 200 -58 -19 200 -55 minecraft:moss_block
execute if score #zs room matches 5 run fill -28 200 -53 -24 200 -52 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -51 200 -55 -49 200 -53 minecraft:moss_block
execute if score #zs room matches 5 run fill -60 201 -51 -60 210 -51 minecraft:oak_log
execute if score #zs room matches 5 run fill -60 209 -56 -60 210 -54 minecraft:stone
execute if score #zs room matches 5 run fill -60 205 -49 -60 208 -45 minecraft:stone
execute if score #zs room matches 5 run fill -60 205 -50 -60 206 -49 minecraft:stone
execute if score #zs room matches 5 run fill -60 209 -48 -60 210 -43 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 209 -55 -60 210 -50 minecraft:stone
execute if score #zs room matches 5 run fill -59 203 -60 -56 203 -60 minecraft:moss_block
execute if score #zs room matches 5 run fill -50 204 -60 -49 205 -60 minecraft:stone
execute if score #zs room matches 5 run fill -56 210 -60 -53 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -54 207 -41 -49 208 -41 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -60 205 -41 -60 207 -41 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -54 203 -41 -49 203 -41 minecraft:moss_block
execute if score #zs room matches 5 run fill -59 210 -41 -57 210 -41 minecraft:moss_block
execute if score #zs room matches 5 run fill -50 205 -41 -49 206 -41 minecraft:stone
execute if score #zs room matches 5 run fill -48 205 -41 -44 205 -41 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -27 207 -60 -23 209 -60 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -29 205 -60 -29 206 -60 minecraft:moss_block
execute if score #zs room matches 5 run fill -32 209 -60 -31 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -23 210 -60 -21 210 -60 minecraft:cobblestone
execute if score #zs room matches 5 run fill -29 203 -60 -27 204 -60 minecraft:stone
execute if score #zs room matches 5 run fill -34 202 -60 -34 204 -60 minecraft:stone
execute if score #zs room matches 5 run fill -34 201 -41 -33 204 -41 minecraft:cobblestone
execute if score #zs room matches 5 run fill -23 201 -41 -22 202 -41 minecraft:stone
execute if score #zs room matches 5 run fill -40 203 -41 -40 206 -41 minecraft:stone
execute if score #zs room matches 5 run fill -36 207 -41 -31 209 -41 minecraft:moss_block
execute if score #zs room matches 5 run fill -39 206 -41 -35 206 -41 minecraft:cobblestone
execute if score #zs room matches 5 run fill -1 206 -55 -1 208 -53 minecraft:cobblestone
execute if score #zs room matches 5 run fill -1 201 -58 -1 210 -58 minecraft:oak_log
execute if score #zs room matches 5 run fill -1 201 -52 -1 210 -52 minecraft:oak_log
execute if score #zs room matches 5 run fill -9 210 -60 -8 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -15 201 -60 -15 204 -60 minecraft:stone
execute if score #zs room matches 5 run fill -17 203 -60 -14 204 -60 minecraft:cobblestone
execute if score #zs room matches 5 run fill -9 209 -60 -6 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -11 210 -60 -7 210 -60 minecraft:cobblestone
execute if score #zs room matches 5 run fill -17 202 -60 -17 203 -60 minecraft:moss_block
execute if score #zs room matches 5 run fill -20 205 -31 -20 206 -29 minecraft:cobblestone
execute if score #zs room matches 5 run fill -20 210 -31 -20 210 -31 minecraft:cobblestone
execute if score #zs room matches 5 run fill -20 203 -39 -20 205 -38 minecraft:stone
execute if score #zs room matches 5 run fill -1 208 -35 -1 210 -30 minecraft:stone
execute if score #zs room matches 5 run fill -1 209 -29 -1 210 -29 minecraft:cobblestone
execute if score #zs room matches 5 run fill -1 210 -29 -1 210 -29 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 208 -32 -1 210 -32 minecraft:stone
execute if score #zs room matches 5 run fill -14 205 -21 -10 205 -21 minecraft:stone
execute if score #zs room matches 5 run fill -14 206 -21 -12 209 -21 minecraft:cobblestone
execute if score #zs room matches 5 run fill -15 207 -21 -12 207 -21 minecraft:cobblestone
execute if score #zs room matches 6 run fill -16 207 -21 -11 207 -21 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -16 202 -21 -11 205 -21 minecraft:moss_block
execute if score #zs room matches 6 run fill -6 203 -21 -2 205 -21 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -60 210 -60 -60 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -59 210 -60 -41 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -59 210 -41 -41 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -59 210 -59 -41 210 -42 minecraft:air
execute if score #zs room matches 6 run fill -40 210 -60 -21 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -40 210 -41 -21 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -40 210 -59 -21 210 -42 minecraft:air
execute if score #zs room matches 6 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -20 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -20 210 -59 -2 210 -41 minecraft:air
execute if score #zs room matches 6 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -19 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -19 210 -40 -2 210 -22 minecraft:air
execute if score #zs room matches 6 run fill -47 201 -59 -47 201 -53 minecraft:podzol
execute if score #zs room matches 6 run fill -42 201 -59 -41 201 -59 minecraft:podzol
execute if score #zs room matches 6 run fill -41 201 -58 -41 201 -53 minecraft:podzol
execute if score #zs room matches 6 run fill -14 201 -58 -13 201 -51 minecraft:podzol
execute if score #zs room matches 6 run fill -16 201 -57 -15 201 -55 minecraft:podzol
execute if score #zs room matches 6 run fill -40 201 -56 -40 201 -56 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 -56 -17 201 -55 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 -55 -18 201 -54 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 -54 -15 201 -51 minecraft:podzol
execute if score #zs room matches 6 run fill -42 201 -53 -42 201 -52 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 -53 -19 201 -51 minecraft:podzol
execute if score #zs room matches 6 run fill -52 201 -52 -48 201 -52 minecraft:podzol
execute if score #zs room matches 6 run fill -43 201 -52 -43 201 -51 minecraft:podzol
execute if score #zs room matches 6 run fill -16 201 -52 -16 201 -51 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 -52 -7 201 -51 minecraft:podzol
execute if score #zs room matches 6 run fill -51 201 -51 -44 201 -51 minecraft:podzol
execute if score #zs room matches 6 run fill -25 201 -51 -24 201 -43 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 -51 -17 201 -51 minecraft:podzol
execute if score #zs room matches 6 run fill -23 201 -50 -23 201 -44 minecraft:podzol
execute if score #zs room matches 6 run fill -37 201 -47 -35 201 -47 minecraft:podzol
execute if score #zs room matches 6 run fill -38 201 -46 -37 201 -46 minecraft:podzol
execute if score #zs room matches 6 run fill -35 201 -46 -35 201 -46 minecraft:podzol
execute if score #zs room matches 6 run fill -38 201 -45 -38 201 -42 minecraft:podzol
execute if score #zs room matches 6 run fill -34 201 -45 -30 201 -45 minecraft:podzol
execute if score #zs room matches 6 run fill -28 201 -45 -26 201 -44 minecraft:podzol
execute if score #zs room matches 6 run fill -30 201 -44 -30 201 -44 minecraft:podzol
execute if score #zs room matches 6 run fill -29 201 -43 -29 201 -43 minecraft:podzol
execute if score #zs room matches 6 run fill -26 201 -43 -26 201 -43 minecraft:podzol
execute if score #zs room matches 6 run fill -30 201 -42 -30 201 -42 minecraft:podzol
execute if score #zs room matches 6 run fill -20 201 -42 -12 201 -41 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 -40 -16 201 -40 minecraft:podzol
execute if score #zs room matches 6 run fill -4 201 -39 -2 201 -38 minecraft:podzol
execute if score #zs room matches 6 run fill -6 201 -38 -5 201 -37 minecraft:podzol
execute if score #zs room matches 6 run fill -7 201 -37 -7 201 -29 minecraft:podzol
execute if score #zs room matches 6 run fill -6 201 -36 -6 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -8 201 -33 -8 201 -31 minecraft:podzol
execute if score #zs room matches 6 run fill -6 201 -31 -6 201 -28 minecraft:podzol
execute if score #zs room matches 6 run fill -5 201 -29 -4 201 -28 minecraft:podzol
execute if score #zs room matches 6 run fill -3 201 -28 -2 201 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -4 201 -27 -4 201 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -46 201 -59 -46 201 -52 minecraft:dirt
execute if score #zs room matches 6 run fill -46 202 -59 -46 202 -52 minecraft:podzol
execute if score #zs room matches 6 run fill -44 201 -59 -43 201 -59 minecraft:dirt
execute if score #zs room matches 6 run fill -44 202 -59 -43 202 -59 minecraft:podzol
execute if score #zs room matches 6 run fill -43 201 -58 -42 201 -54 minecraft:dirt
execute if score #zs room matches 6 run fill -43 202 -58 -42 202 -54 minecraft:podzol
execute if score #zs room matches 6 run fill -43 201 -53 -43 201 -53 minecraft:dirt
execute if score #zs room matches 6 run fill -43 202 -53 -43 202 -53 minecraft:podzol
execute if score #zs room matches 6 run fill -47 201 -52 -47 201 -52 minecraft:dirt
execute if score #zs room matches 6 run fill -47 202 -52 -47 202 -52 minecraft:podzol
execute if score #zs room matches 6 run fill -45 201 -52 -44 201 -52 minecraft:dirt
execute if score #zs room matches 6 run fill -45 202 -52 -44 202 -52 minecraft:podzol
execute if score #zs room matches 6 run fill -36 201 -46 -36 201 -45 minecraft:dirt
execute if score #zs room matches 6 run fill -36 202 -46 -36 202 -45 minecraft:podzol
execute if score #zs room matches 6 run fill -37 201 -45 -37 201 -42 minecraft:dirt
execute if score #zs room matches 6 run fill -37 202 -45 -37 202 -42 minecraft:podzol
execute if score #zs room matches 6 run fill -35 201 -45 -35 201 -45 minecraft:dirt
execute if score #zs room matches 6 run fill -35 202 -45 -35 202 -45 minecraft:podzol
execute if score #zs room matches 6 run fill -34 201 -44 -31 201 -44 minecraft:dirt
execute if score #zs room matches 6 run fill -34 202 -44 -31 202 -44 minecraft:podzol
execute if score #zs room matches 6 run fill -31 201 -43 -30 201 -43 minecraft:dirt
execute if score #zs room matches 6 run fill -31 202 -43 -30 202 -43 minecraft:podzol
execute if score #zs room matches 6 run fill -31 201 -42 -31 201 -42 minecraft:dirt
execute if score #zs room matches 6 run fill -31 202 -42 -31 202 -42 minecraft:podzol
execute if score #zs room matches 6 run fill -5 201 -36 -5 201 -30 minecraft:dirt
execute if score #zs room matches 6 run fill -5 202 -36 -5 202 -30 minecraft:podzol
execute if score #zs room matches 6 run fill -6 201 -34 -6 201 -32 minecraft:dirt
execute if score #zs room matches 6 run fill -6 202 -34 -6 202 -32 minecraft:podzol
execute if score #zs room matches 6 run fill -4 201 -34 -2 201 -30 minecraft:dirt
execute if score #zs room matches 6 run fill -4 202 -34 -2 202 -30 minecraft:podzol
execute if score #zs room matches 6 run fill -3 201 -29 -2 201 -29 minecraft:dirt
execute if score #zs room matches 6 run fill -3 202 -29 -2 202 -29 minecraft:podzol
execute if score #zs room matches 6 run fill -45 201 -59 -45 202 -55 minecraft:dirt
execute if score #zs room matches 6 run fill -45 203 -59 -45 203 -55 minecraft:podzol
execute if score #zs room matches 6 run fill -44 201 -58 -44 202 -55 minecraft:dirt
execute if score #zs room matches 6 run fill -44 203 -58 -44 203 -55 minecraft:podzol
execute if score #zs room matches 6 run fill -36 201 -44 -35 202 -42 minecraft:dirt
execute if score #zs room matches 6 run fill -36 203 -44 -35 203 -42 minecraft:podzol
execute if score #zs room matches 6 run fill -34 201 -43 -32 202 -42 minecraft:dirt
execute if score #zs room matches 6 run fill -34 203 -43 -32 203 -42 minecraft:podzol
execute if score #zs room matches 6 run fill -31 201 -59 -29 205 -58 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -31 206 -59 -29 206 -58 minecraft:podzol
execute if score #zs room matches 6 run fill -11 201 -29 -10 205 -28 minecraft:stone
execute if score #zs room matches 6 run fill -11 206 -29 -10 206 -28 minecraft:podzol
execute if score #zs room matches 6 run fill -2 201 -56 -2 206 -54 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -2 207 -56 -2 207 -54 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 -54 -16 206 -53 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -17 207 -54 -16 207 -53 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 -53 -18 206 -53 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -18 207 -53 -18 207 -53 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 -52 -17 206 -52 minecraft:stone
execute if score #zs room matches 6 run fill -18 207 -52 -17 207 -52 minecraft:podzol
execute if score #zs room matches 6 run fill -36 201 -57 -35 207 -56 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -36 208 -57 -35 208 -56 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 -55 -59 207 -53 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -59 208 -55 -59 208 -53 minecraft:podzol
execute if score #zs room matches 6 run fill -36 201 -55 -36 207 -55 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -36 208 -55 -36 208 -55 minecraft:podzol
execute if score #zs room matches 6 run fill -37 201 -56 -37 207 -55 minecraft:stone
execute if score #zs room matches 6 run fill -37 208 -56 -37 208 -55 minecraft:podzol
execute if score #zs room matches 6 run fill -45 201 -54 -44 207 -53 minecraft:stone
execute if score #zs room matches 7 run fill -45 208 -54 -44 208 -53 minecraft:podzol
execute if score #zs room matches 7 run fill -4 201 -37 -2 207 -35 minecraft:stone
execute if score #zs room matches 7 run fill -4 208 -37 -2 208 -35 minecraft:podzol
execute if score #zs room matches 7 run fill -60 186 -49 -54 199 -44 minecraft:stone
execute if score #zs room matches 7 run fill -52 186 -49 -48 199 -44 minecraft:stone
execute if score #zs room matches 8 run fill -46 186 -49 -40 199 -44 minecraft:stone
execute if score #zs room matches 8 run fill -21 186 -49 -14 199 -44 minecraft:stone
execute if score #zs room matches 9 run fill -12 186 -49 -1 199 -44 minecraft:stone
execute if score #zs room matches 10 run fill -59 186 -48 -55 186 -45 minecraft:moss_block
execute if score #zs room matches 10 run fill -59 187 -48 -55 188 -45 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 10 run fill -59 189 -48 -55 201 -45 minecraft:air
execute if score #zs room matches 10 run fill -51 186 -48 -49 186 -45 minecraft:moss_block
execute if score #zs room matches 10 run fill -51 187 -48 -49 188 -45 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 10 run fill -51 189 -48 -49 201 -45 minecraft:air
execute if score #zs room matches 10 run fill -45 186 -48 -41 186 -45 minecraft:moss_block
execute if score #zs room matches 10 run fill -45 187 -48 -41 188 -45 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 10 run fill -45 189 -48 -41 201 -45 minecraft:air
execute if score #zs room matches 10 run fill -20 186 -48 -15 186 -45 minecraft:moss_block
execute if score #zs room matches 10 run fill -20 187 -48 -15 188 -45 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 10 run fill -20 189 -48 -15 201 -45 minecraft:air
execute if score #zs room matches 11 run fill -11 186 -48 -2 186 -45 minecraft:moss_block
execute if score #zs room matches 11 run fill -11 187 -48 -2 188 -45 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 11 run fill -11 189 -48 -2 201 -45 minecraft:air
execute if score #zs room matches 11 positioned -39 201 -42 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 11 positioned -20 201 -51 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 11 positioned -6 201 -56 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 11 positioned -4 201 -49 run function rlk:room/prop/f_stump
execute if score #zs room matches 11 positioned -37 201 -49 run function rlk:room/prop/f_rock_b
execute if score #zs room matches 11 positioned -40 201 -48 run function rlk:room/prop/f_log_z
execute if score #zs room matches 11 positioned -4 202 -28 run function rlk:room/prop/f_stump
execute if score #zs room matches 11 positioned -56 201 -53 run function rlk:room/prop/f_bush_b
execute if score #zs room matches 11 positioned -55 201 -57 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 11 positioned -12 201 -38 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 11 positioned -6 201 -53 run function rlk:room/prop/f_bush_b
execute if score #zs room matches 11 positioned -48 201 -56 run function rlk:room/prop/f_grass
execute if score #zs room matches 11 positioned -35 201 -59 run function rlk:room/prop/f_flower
execute if score #zs room matches 11 positioned -16 201 -30 run function rlk:room/prop/f_grass
execute if score #zs room matches 11 positioned -10 201 -25 run function rlk:room/prop/f_grass
execute if score #zs room matches 11 positioned -49 201 -47 run function rlk:room/prop/f_grass
execute if score #zs room matches 11 positioned -52 201 -49 run function rlk:room/prop/f_flower
execute if score #zs room matches 11 positioned -12 202 -52 run function rlk:room/prop/f_grass
execute if score #zs room matches 11 positioned -58 201 -55 run function rlk:room/prop/f_flower
execute if score #zs room matches 11 positioned -27 202 -45 run function rlk:room/prop/f_moss
execute if score #zs room matches 11 positioned -57 201 -53 run function rlk:room/prop/f_grass
execute if score #zs room matches 11 positioned -31 201 -49 run function rlk:room/prop/f_grass
execute if score #zs room matches 11 positioned -39 201 -51 run function rlk:room/prop/f_grass
execute if score #zs room matches 11 positioned -41 202 -53 run function rlk:room/prop/f_petal
execute if score #zs room matches 11 positioned -15 201 -26 run function rlk:room/prop/f_moss
execute if score #zs room matches 11 positioned -23 202 -47 run function rlk:room/prop/f_flower
execute if score #zs room matches 11 positioned -16 201 -24 run function rlk:room/prop/f_moss
execute if score #zs room matches 11 positioned -3 201 -22 run function rlk:room/prop/f_grass
execute if score #zs room matches 11 positioned -14 201 -30 run function rlk:room/prop/f_grass
execute if score #zs room matches 11 positioned -18 201 -27 run function rlk:room/prop/f_grass
execute if score #zs room matches 11 positioned -3 203 -32 run function rlk:room/prop/f_grass
execute if score #zs room matches 11 positioned -42 201 -49 run function rlk:room/prop/f_grass
execute if score #zs room matches 11 positioned -38 201 -48 run function rlk:room/prop/f_moss
execute if score #zs room matches 11 positioned -5 202 -28 run function rlk:room/prop/f_flower
execute if score #zs room matches 12 positioned -8 201 -42 run function rlk:room/prop/f_tree_a
execute if score #zs room matches 12 positioned -9 201 -40 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 12 positioned -13 201 -34 run function rlk:room/prop/f_tree_a
execute if score #zs room matches 12 positioned -9 201 -40 run function rlk:room/prop/f_grass
execute if score #zs room matches 12 positioned -7 201 -38 run function rlk:room/prop/f_petal
return 12
