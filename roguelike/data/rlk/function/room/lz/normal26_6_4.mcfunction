# 구역 건설 (normal26_6, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -60 -1 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -60 -20 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -60 -1 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -60 -2 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -59 -2 208 -41 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -59 -2 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -21 -1 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -40 -1 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -40 -1 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill 19 201 -40 19 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -40 18 209 -40 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -21 18 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -39 18 208 -22 minecraft:air
execute if score #zs room matches 3 run fill 0 209 -39 18 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -18 200 -32 -17 200 -29 minecraft:moss_block
execute if score #zs room matches 4 run fill -16 200 -33 -12 200 -32 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -19 200 -32 -18 200 -31 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -11 200 -28 -8 200 -27 minecraft:moss_block
execute if score #zs room matches 4 run fill -8 200 -29 -5 200 -27 minecraft:gravel
execute if score #zs room matches 4 run fill -16 200 -28 -15 200 -26 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -20 209 -52 -20 209 -47 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 205 -54 -20 206 -53 minecraft:andesite
execute if score #zs room matches 4 run fill -20 210 -57 -20 210 -55 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 201 -50 -20 210 -50 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -20 210 -45 -20 210 -42 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 205 -54 -1 205 -53 minecraft:tuff
execute if score #zs room matches 4 run fill -1 206 -54 -1 207 -49 minecraft:tuff
execute if score #zs room matches 4 run fill -1 210 -48 -1 210 -47 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -5 202 -60 -4 204 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill -13 209 -60 -8 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -5 204 -60 -5 204 -60 minecraft:andesite
execute if score #zs room matches 4 run fill -9 201 -60 -9 210 -60 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -20 209 -29 -20 210 -24 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 210 -29 -20 210 -24 minecraft:tuff
execute if score #zs room matches 4 run fill -20 206 -29 -20 209 -29 minecraft:tuff
execute if score #zs room matches 4 run fill -20 209 -34 -20 210 -30 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 209 -37 -20 210 -32 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 201 -30 -20 210 -30 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -9 210 -21 -8 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -3 201 -21 -1 202 -21 minecraft:tuff
execute if score #zs room matches 4 run fill -15 202 -21 -14 202 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 209 -35 19 210 -30 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 201 -26 19 210 -26 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 19 206 -40 19 206 -38 minecraft:calcite
execute if score #zs room matches 4 run fill 19 210 -21 19 210 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 203 -33 19 205 -28 minecraft:tuff
execute if score #zs room matches 4 run fill 19 210 -39 19 210 -36 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 14 202 -40 19 203 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill 16 209 -40 18 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 6 207 -40 7 208 -40 minecraft:calcite
execute if score #zs room matches 4 run fill 10 204 -40 11 204 -40 minecraft:calcite
execute if score #zs room matches 4 run fill 1 206 -40 1 209 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill 18 204 -40 19 207 -40 minecraft:calcite
execute if score #zs room matches 4 run fill 0 201 -21 5 201 -21 minecraft:tuff
execute if score #zs room matches 4 run fill 2 210 -21 5 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 11 210 -21 14 210 -21 minecraft:andesite
execute if score #zs room matches 4 run fill -20 210 -60 -20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -59 -2 210 -41 minecraft:air
execute if score #zs room matches 4 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -21 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -40 -1 210 -22 minecraft:air
execute if score #zs room matches 4 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -21 18 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -39 18 210 -22 minecraft:air
execute if score #zs room matches 4 run fill -17 201 -59 -11 201 -59 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -58 -16 201 -58 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -58 -10 201 -58 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -57 -18 201 -57 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 -57 -9 201 -57 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -56 -19 201 -55 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -56 -8 201 -55 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 -54 -8 201 -50 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -51 -19 201 -49 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -51 -9 201 -49 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -49 -18 201 -48 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 -49 -10 201 -48 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -48 -16 201 -38 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -48 -11 201 -47 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -47 -13 201 -42 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -45 -18 201 -39 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -45 -12 201 -43 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -44 -19 201 -40 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -44 -11 201 -43 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 -43 -9 201 -43 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -42 -8 201 -42 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -41 -14 201 -41 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 -41 -7 201 -41 minecraft:podzol
execute if score #zs room matches 4 run fill -3 201 -41 -2 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -40 -15 201 -37 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 -40 -7 201 -37 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -40 -4 201 -38 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 -40 -1 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 -38 -6 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 0 201 -38 5 201 -32 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -37 -14 201 -36 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 -37 -8 201 -36 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -37 7 201 -37 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -36 -9 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -36 6 201 -29 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 -35 -10 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -35 -4 201 -32 minecraft:podzol
execute if score #zs room matches 4 run fill 0 201 -31 2 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -31 5 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill 0 201 -30 1 201 -30 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -30 5 201 -28 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 -29 2 201 -29 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -29 4 201 -28 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -28 3 201 -28 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -58 -13 201 -57 minecraft:dirt
execute if score #zs room matches 4 run fill -15 202 -58 -13 202 -57 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -57 -16 201 -56 minecraft:dirt
execute if score #zs room matches 4 run fill -17 202 -57 -16 202 -56 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -57 -11 201 -56 minecraft:dirt
execute if score #zs room matches 4 run fill -12 202 -57 -11 202 -56 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -56 -18 201 -50 minecraft:dirt
execute if score #zs room matches 4 run fill -18 202 -56 -18 202 -50 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 -56 -10 201 -53 minecraft:dirt
execute if score #zs room matches 5 run fill -10 202 -56 -10 202 -53 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -55 -17 201 -55 minecraft:dirt
execute if score #zs room matches 5 run fill -17 202 -55 -17 202 -55 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -55 -11 201 -55 minecraft:dirt
execute if score #zs room matches 5 run fill -11 202 -55 -11 202 -55 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -54 -19 201 -52 minecraft:dirt
execute if score #zs room matches 5 run fill -19 202 -54 -19 202 -52 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -54 -9 201 -52 minecraft:dirt
execute if score #zs room matches 5 run fill -9 202 -54 -9 202 -52 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -51 -17 201 -49 minecraft:dirt
execute if score #zs room matches 5 run fill -17 202 -51 -17 202 -49 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -50 -16 201 -49 minecraft:dirt
execute if score #zs room matches 5 run fill -16 202 -50 -16 202 -49 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 -50 -10 201 -50 minecraft:dirt
execute if score #zs room matches 5 run fill -10 202 -50 -10 202 -50 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -49 -11 201 -49 minecraft:dirt
execute if score #zs room matches 5 run fill -15 202 -49 -11 202 -49 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -48 -13 201 -48 minecraft:dirt
execute if score #zs room matches 5 run fill -15 202 -48 -13 202 -48 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -42 -10 201 -38 minecraft:dirt
execute if score #zs room matches 5 run fill -12 202 -42 -10 202 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 -41 -13 201 -38 minecraft:dirt
execute if score #zs room matches 5 run fill -13 202 -41 -13 202 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -41 -9 201 -37 minecraft:dirt
execute if score #zs room matches 5 run fill -9 202 -41 -9 202 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -40 -14 201 -38 minecraft:dirt
execute if score #zs room matches 5 run fill -14 202 -40 -14 202 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 -40 -8 201 -38 minecraft:dirt
execute if score #zs room matches 5 run fill -8 202 -40 -8 202 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -37 -10 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -11 202 -37 -10 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -56 -13 202 -50 minecraft:dirt
execute if score #zs room matches 5 run fill -15 203 -56 -13 203 -50 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -55 -16 202 -51 minecraft:dirt
execute if score #zs room matches 5 run fill -16 203 -55 -16 203 -51 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -55 -12 202 -52 minecraft:dirt
execute if score #zs room matches 5 run fill -12 203 -55 -12 203 -52 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -54 -17 202 -52 minecraft:dirt
execute if score #zs room matches 5 run fill -17 203 -54 -17 203 -52 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -54 -11 202 -53 minecraft:dirt
execute if score #zs room matches 5 run fill -11 203 -54 -11 203 -53 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -31 3 206 -29 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 3 207 -31 3 207 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -30 2 206 -30 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 2 207 -30 2 207 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -30 4 206 -30 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 4 207 -30 4 207 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -39 3 207 -39 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 3 208 -39 3 208 -39 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -37 -12 207 -37 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -12 208 -37 -12 208 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 -36 -13 207 -36 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -13 208 -36 -13 208 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 0 201 -22 1 207 -22 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 0 208 -22 1 208 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -52 -10 207 -51 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -11 208 -52 -10 208 -51 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -51 -12 207 -50 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -12 208 -51 -12 208 -50 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -50 -11 207 -50 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -11 208 -50 -11 208 -50 minecraft:podzol
execute if score #zs room matches 5 run fill 0 201 -39 2 207 -39 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 0 208 -39 2 208 -39 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 -37 -13 207 -37 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -13 208 -37 -13 208 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -5 201 -37 -4 207 -36 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -5 208 -37 -4 208 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -36 -12 207 -36 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -12 208 -36 -12 208 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -2 201 -24 1 207 -23 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -2 208 -24 1 208 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -2 201 -22 -1 207 -22 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -2 208 -22 -1 208 -22 minecraft:podzol
execute if score #zs room matches 5 positioned -7 201 -51 run function rlk:room/prop/i_house_c_r3
execute if score #zs room matches 5 positioned -17 202 -44 run function rlk:room/prop/i_torii_z
execute if score #zs room matches 5 positioned 5 202 -36 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 5 positioned -14 201 -24 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 5 positioned -4 201 -27 run function rlk:room/prop/i_lantern
execute if score #zs room matches 5 positioned -3 202 -33 run function rlk:room/prop/i_pillar
execute if score #zs room matches 5 positioned -2 201 -29 run function rlk:room/prop/i_lantern
execute if score #zs room matches 5 positioned -12 203 -41 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 5 positioned -7 201 -45 run function rlk:room/prop/i_wall_x
execute if score #zs room matches 5 positioned -14 203 -49 run function rlk:room/prop/i_pillar
execute if score #zs room matches 5 positioned -14 202 -59 run function rlk:room/prop/i_lantern
execute if score #zs room matches 5 positioned 0 202 -33 run function rlk:room/prop/i_lantern
execute if score #zs room matches 5 positioned 7 201 -27 run function rlk:room/prop/i_wall_z
execute if score #zs room matches 5 positioned -8 201 -47 run function rlk:room/prop/i_pillar
execute if score #zs room matches 5 positioned 7 201 -23 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned 17 201 -22 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -10 203 -40 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned 8 201 -32 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -12 201 -26 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -4 202 -39 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned 11 201 -33 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 5 202 -37 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -5 201 -45 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 10 201 -33 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -18 202 -42 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -10 201 -24 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -4 202 -38 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -17 201 -30 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -5 201 -51 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned -6 201 -47 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -17 202 -41 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -1 201 -28 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned 13 201 -39 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned -10 203 -37 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned -10 201 -27 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -6 201 -26 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned 8 201 -37 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -18 201 -31 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -12 204 -53 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -6 201 -34 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned 8 201 -22 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 run setblock -13 209 -37 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -12 209 -50 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -12 209 -36 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -11 209 -52 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -11 209 -50 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -10 209 -52 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -5 209 -37 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -5 209 -36 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -4 209 -36 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -2 209 -24 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -1 209 -23 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -1 209 -22 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 0 209 -24 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 0 209 -22 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 1 209 -39 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 1 209 -24 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 1 209 -23 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 3 208 -31 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 4 208 -30 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 positioned -6 201 -25 run function rlk:room/prop/i_sakura_big
execute if score #zs room matches 6 positioned 1 202 -35 run function rlk:room/prop/i_sakura_big
return 6
