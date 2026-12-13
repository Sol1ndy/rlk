# 구역 건설 (levelup2_4, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -60 -21 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -60 -40 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -60 -21 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -59 -21 208 -41 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -59 -21 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 -40 -40 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -40 -22 208 -21 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -40 -22 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill -40 201 -20 -40 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -39 201 -1 -22 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -39 201 -20 -22 208 -2 minecraft:air
execute if score #zs room matches 3 run fill -39 209 -20 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -20 200 -60 -1 200 -41 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 -60 -1 209 -41 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -60 -2 209 -60 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -41 -2 209 -41 minecraft:stone
execute if score #zs room matches 5 run fill -20 201 -59 -2 208 -42 minecraft:air
execute if score #zs room matches 5 run fill -20 209 -59 -2 209 -42 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -33 200 -9 -31 200 -8 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -23 200 -45 -20 200 -44 minecraft:gravel
execute if score #zs room matches 5 run fill -39 200 -56 -37 200 -55 minecraft:packed_mud
execute if score #zs room matches 5 run fill -24 200 -59 -23 200 -56 minecraft:gravel
execute if score #zs room matches 5 run fill -20 200 -55 -19 200 -52 minecraft:gravel
execute if score #zs room matches 5 run fill -26 200 -52 -24 200 -50 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 209 -59 -40 210 -55 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 201 -46 -40 210 -46 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -40 209 -53 -40 210 -52 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 201 -56 -40 202 -55 minecraft:cobblestone
execute if score #zs room matches 5 run fill -37 207 -60 -32 210 -60 minecraft:calcite
execute if score #zs room matches 5 run fill -29 210 -60 -29 210 -60 minecraft:cobblestone
execute if score #zs room matches 5 run fill -32 210 -60 -28 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -34 210 -60 -29 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 201 -30 -40 210 -30 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -40 201 -31 -40 210 -31 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -40 201 -23 -40 201 -23 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 202 -35 -40 203 -32 minecraft:tuff
execute if score #zs room matches 5 run fill -40 203 -36 -40 204 -34 minecraft:cobblestone
execute if score #zs room matches 5 run fill -21 201 -33 -21 210 -33 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -21 201 -32 -21 202 -31 minecraft:calcite
execute if score #zs room matches 5 run fill -21 201 -40 -21 201 -35 minecraft:calcite
execute if score #zs room matches 5 run fill -21 205 -33 -21 207 -29 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 209 -15 -40 210 -12 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 210 -11 -40 210 -7 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 203 -11 -40 204 -10 minecraft:andesite
execute if score #zs room matches 5 run fill -21 209 -6 -21 210 -4 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 209 -11 -21 210 -11 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 203 -13 -21 205 -10 minecraft:tuff
execute if score #zs room matches 5 run fill -21 207 -19 -21 207 -17 minecraft:cobblestone
execute if score #zs room matches 5 run fill -21 210 -11 -21 210 -9 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -26 210 -1 -21 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -38 202 -1 -33 202 -1 minecraft:andesite
execute if score #zs room matches 5 run fill -29 205 -1 -25 207 -1 minecraft:tuff
execute if score #zs room matches 5 run fill -24 201 -1 -24 210 -1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -25 209 -1 -25 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -24 210 -1 -21 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 206 -59 -1 206 -58 minecraft:calcite
execute if score #zs room matches 5 run fill -1 208 -50 -1 210 -50 minecraft:cobblestone
execute if score #zs room matches 5 run fill -1 210 -58 -1 210 -58 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -14 201 -60 -12 202 -60 minecraft:andesite
execute if score #zs room matches 5 run fill -8 203 -60 -3 205 -60 minecraft:tuff
execute if score #zs room matches 5 run fill -6 201 -60 -6 210 -60 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -9 201 -60 -4 201 -60 minecraft:cobblestone
execute if score #zs room matches 5 run fill -18 201 -60 -15 203 -60 minecraft:andesite
execute if score #zs room matches 5 run fill -15 209 -41 -11 210 -41 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -16 201 -41 -15 201 -41 minecraft:cobblestone
execute if score #zs room matches 5 run fill -6 209 -41 -4 210 -41 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -6 210 -41 -2 210 -41 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 210 -60 -40 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -60 -21 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -59 -21 210 -41 minecraft:air
execute if score #zs room matches 5 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -40 -22 210 -21 minecraft:air
execute if score #zs room matches 5 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -20 -22 210 -2 minecraft:air
execute if score #zs room matches 5 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -41 -2 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -59 -2 210 -42 minecraft:air
execute if score #zs room matches 5 run fill -18 201 -59 -18 201 -57 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -59 -12 201 -57 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -57 -13 201 -57 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -54 -35 201 -53 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -52 -35 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 -52 -10 201 -51 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -51 -11 201 -47 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -51 -8 201 -51 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -50 -9 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 -46 -12 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -45 -33 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -45 -10 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -44 -33 201 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 -44 -10 201 -44 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -43 -34 201 -42 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -42 -39 201 -41 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -42 -35 201 -41 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -41 -36 201 -41 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -30 -33 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -29 -31 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -28 -34 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -28 -30 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -27 -31 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 -26 -29 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -23 -35 201 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -23 -31 201 -21 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -22 -36 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -22 -32 201 -21 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -21 -33 201 -21 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -20 -33 201 -20 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -8 -37 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -59 -13 201 -58 minecraft:dirt
execute if score #zs room matches 5 run fill -17 202 -59 -13 202 -58 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -52 -36 201 -43 minecraft:dirt
execute if score #zs room matches 5 run fill -39 202 -52 -36 202 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 -50 -10 201 -46 minecraft:dirt
execute if score #zs room matches 5 run fill -10 202 -50 -10 202 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -46 -11 201 -46 minecraft:dirt
execute if score #zs room matches 5 run fill -11 202 -46 -11 202 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -45 -35 201 -43 minecraft:dirt
execute if score #zs room matches 5 run fill -35 202 -45 -35 202 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -44 -34 201 -44 minecraft:dirt
execute if score #zs room matches 5 run fill -34 202 -44 -34 202 -44 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -42 -36 201 -42 minecraft:dirt
execute if score #zs room matches 5 run fill -38 202 -42 -36 202 -42 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -28 -33 201 -25 minecraft:dirt
execute if score #zs room matches 5 run fill -33 202 -28 -33 202 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -27 -32 201 -26 minecraft:dirt
execute if score #zs room matches 5 run fill -32 202 -27 -32 202 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -26 -31 201 -25 minecraft:dirt
execute if score #zs room matches 5 run fill -31 202 -26 -31 202 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -23 -33 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -34 202 -23 -33 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -22 -35 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -35 202 -22 -35 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -21 -38 205 -19 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -39 206 -21 -38 206 -19 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -6 -25 205 -6 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -27 206 -6 -25 206 -6 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -5 -26 205 -5 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -26 206 -5 -26 206 -5 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 -57 -7 205 -56 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -8 206 -57 -7 206 -56 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -56 -9 205 -55 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -9 206 -56 -9 206 -55 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 -55 -8 205 -55 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -8 206 -55 -8 206 -55 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -7 -26 205 -7 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -26 206 -7 -26 206 -7 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -24 -31 207 -24 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -33 208 -24 -31 208 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -23 -32 207 -23 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -32 208 -23 -32 208 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -25 -32 207 -25 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -32 208 -25 -32 208 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -16 -35 207 -14 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -35 208 -16 -35 208 -14 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -15 -36 207 -15 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -36 208 -15 -36 208 -15 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -15 -34 207 -15 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -34 208 -15 -34 208 -15 minecraft:podzol
execute if score #zs room matches 5 run fill -21 186 -55 -13 199 -48 minecraft:stone
execute if score #zs room matches 6 run fill -35 186 -10 -31 199 -1 minecraft:stone
execute if score #zs room matches 7 run fill -20 186 -54 -14 186 -49 minecraft:dirt
execute if score #zs room matches 8 run fill -20 187 -54 -14 188 -49 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill -20 189 -54 -14 201 -49 minecraft:air
execute if score #zs room matches 8 run fill -34 186 -9 -32 186 -2 minecraft:dirt
execute if score #zs room matches 8 run fill -34 187 -9 -32 188 -2 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill -34 189 -9 -32 201 -2 minecraft:air
execute if score #zs room matches 9 positioned -26 201 -11 run function rlk:room/prop/i_house_a_r3
execute if score #zs room matches 9 positioned -26 201 -18 run function rlk:room/prop/i_house_a_r3
execute if score #zs room matches 9 positioned -7 201 -49 run function rlk:room/prop/i_house_c_r3
execute if score #zs room matches 9 positioned -33 201 -18 run function rlk:room/prop/i_pillar
execute if score #zs room matches 9 positioned -18 201 -45 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 9 positioned -25 201 -39 run function rlk:room/prop/i_pillar
execute if score #zs room matches 9 positioned -33 201 -34 run function rlk:room/prop/i_rock
execute if score #zs room matches 9 positioned -23 201 -49 run function rlk:room/prop/i_pillar
execute if score #zs room matches 9 positioned -34 201 -56 run function rlk:room/prop/i_rock
execute if score #zs room matches 9 positioned -5 201 -45 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 9 positioned -34 201 -37 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned -8 201 -47 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 9 positioned -17 201 -48 run function rlk:room/prop/i_rock
execute if score #zs room matches 9 positioned -37 201 -38 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned -31 201 -19 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 9 positioned -4 201 -57 run function rlk:room/prop/i_sakura
execute if score #zs room matches 9 positioned -31 201 -16 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 9 positioned -32 201 -31 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned -31 201 -39 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 9 positioned -29 201 -59 run function rlk:room/prop/i_wall_z
execute if score #zs room matches 9 positioned -34 202 -21 run function rlk:room/prop/i_pillar
execute if score #zs room matches 9 positioned -28 201 -32 run function rlk:room/prop/i_pillar
execute if score #zs room matches 9 positioned -28 201 -24 run function rlk:room/prop/i_pillar
execute if score #zs room matches 9 positioned -31 201 -6 run function rlk:room/prop/i_pillar
execute if score #zs room matches 9 positioned -36 201 -57 run function rlk:room/prop/i_pillar
execute if score #zs room matches 9 positioned -25 201 -42 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 9 positioned -39 202 -7 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -22 201 -55 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -30 201 -45 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -23 201 -37 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -34 201 -50 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -22 201 -11 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -31 202 -29 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -18 201 -54 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -39 201 -36 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned -4 201 -57 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -10 201 -54 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -3 201 -57 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -9 201 -58 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -22 201 -28 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -33 203 -25 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -26 201 -55 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -8 201 -42 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned -6 201 -51 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -33 201 -39 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -27 201 -16 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -34 201 -14 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned -25 201 -16 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -30 201 -19 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -22 201 -21 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -25 201 -4 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -30 201 -13 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned -7 201 -48 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -18 201 -44 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned -24 201 -2 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -4 201 -46 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -26 201 -53 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned -29 201 -41 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -39 201 -32 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -25 201 -30 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -13 201 -53 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -22 201 -11 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned -27 201 -3 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -38 201 -32 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 run setblock -39 207 -19 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -38 207 -20 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -38 207 -19 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -36 209 -15 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -35 209 -16 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -35 209 -15 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -34 209 -15 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -32 209 -25 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -32 209 -24 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -31 209 -24 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -27 207 -6 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -26 207 -7 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -26 207 -6 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -26 207 -5 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -9 207 -55 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -8 207 -57 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -8 207 -56 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -7 207 -56 minecraft:short_grass keep
return 10
