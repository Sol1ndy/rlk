# 구역 건설 (normal6_5, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -60 -1 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -60 -20 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -60 -1 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -59 -1 208 -41 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -59 -1 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -21 -2 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill -19 201 -40 -2 208 -22 minecraft:air
execute if score #zs room matches 3 run fill -19 209 -40 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 -60 19 200 -41 minecraft:podzol
execute if score #zs room matches 3 run fill 19 201 -60 19 209 -41 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 -60 18 209 -60 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 -41 18 209 -41 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 -59 18 208 -42 minecraft:air
execute if score #zs room matches 4 run fill 0 209 -59 18 209 -42 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -11 200 -48 -7 200 -46 minecraft:moss_block
execute if score #zs room matches 4 run fill -4 200 -42 -3 200 -41 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -6 200 -53 -4 200 -50 minecraft:packed_mud
execute if score #zs room matches 4 run fill -19 200 -25 -17 200 -22 minecraft:moss_block
execute if score #zs room matches 4 run fill -18 200 -32 -16 200 -31 minecraft:packed_mud
execute if score #zs room matches 4 run fill -13 200 -48 -12 200 -46 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 5 200 -45 9 200 -43 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 8 200 -55 12 200 -53 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 209 -57 -20 210 -54 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 210 -51 -20 210 -51 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 201 -50 -20 202 -50 minecraft:calcite
execute if score #zs room matches 4 run fill -20 210 -44 -20 210 -43 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -6 201 -60 -6 210 -60 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -11 201 -60 -11 210 -60 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -20 201 -33 -20 210 -33 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -20 209 -31 -20 210 -30 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 209 -37 -20 210 -36 minecraft:tuff
execute if score #zs room matches 4 run fill -20 210 -35 -20 210 -31 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 201 -27 -1 210 -27 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -1 203 -33 -1 203 -33 minecraft:moss_block
execute if score #zs room matches 4 run fill -1 204 -39 -1 207 -34 minecraft:moss_block
execute if score #zs room matches 4 run fill -1 210 -21 -1 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -12 204 -21 -10 205 -21 minecraft:andesite
execute if score #zs room matches 4 run fill -4 208 -21 -2 209 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill -17 208 -21 -14 210 -21 minecraft:tuff
execute if score #zs room matches 5 run fill -18 210 -21 -14 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 201 -51 19 202 -50 minecraft:tuff
execute if score #zs room matches 5 run fill 19 209 -54 19 210 -53 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 202 -60 19 203 -60 minecraft:tuff
execute if score #zs room matches 5 run fill 19 209 -48 19 210 -43 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 209 -57 19 210 -54 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 14 209 -60 16 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 3 210 -60 6 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 16 208 -41 17 208 -41 minecraft:calcite
execute if score #zs room matches 5 run fill 14 202 -41 15 202 -41 minecraft:andesite
execute if score #zs room matches 5 run fill 3 206 -41 8 209 -41 minecraft:tuff
execute if score #zs room matches 5 run fill 2 210 -41 5 210 -41 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 15 205 -41 15 205 -41 minecraft:cobblestone
execute if score #zs room matches 5 run fill -20 210 -60 -20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -60 -1 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -59 -1 210 -41 minecraft:air
execute if score #zs room matches 5 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -40 -2 210 -22 minecraft:air
execute if score #zs room matches 5 run fill 19 210 -60 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 -60 18 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 -41 18 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 -59 18 210 -42 minecraft:air
execute if score #zs room matches 5 run fill -9 201 -59 -9 201 -57 minecraft:podzol
execute if score #zs room matches 5 run fill -1 201 -59 -1 201 -57 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 -58 -8 201 -56 minecraft:podzol
execute if score #zs room matches 5 run fill -2 201 -58 -2 201 -56 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 -56 -6 201 -55 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 -56 -3 201 -55 minecraft:podzol
execute if score #zs room matches 5 run fill -5 201 -55 -5 201 -55 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -54 -17 201 -44 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -53 -16 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -52 -15 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -51 3 201 -51 minecraft:podzol
execute if score #zs room matches 5 run fill -1 201 -50 0 201 -50 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -50 5 201 -50 minecraft:podzol
execute if score #zs room matches 5 run fill -1 201 -49 -1 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 -49 5 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill -2 201 -48 -2 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -48 6 201 -47 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -47 5 201 -47 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -46 3 201 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -1 201 -45 -1 201 -44 minecraft:podzol
execute if score #zs room matches 5 run fill 0 201 -44 0 201 -44 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -43 2 201 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 -38 -4 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -37 -9 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -3 201 -37 -3 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 -36 -10 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -2 201 -34 -2 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -32 -11 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -31 -14 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -31 -11 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -31 -9 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -3 201 -31 -3 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -30 -15 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 -30 -4 201 -30 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -29 -12 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 -29 -8 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -28 -13 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -25 -15 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 -22 -2 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 -59 -2 201 -59 minecraft:dirt
execute if score #zs room matches 5 run fill -8 202 -59 -2 202 -59 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 -58 -3 201 -57 minecraft:dirt
execute if score #zs room matches 5 run fill -7 202 -58 -3 202 -57 minecraft:podzol
execute if score #zs room matches 5 run fill -5 201 -56 -5 201 -56 minecraft:dirt
execute if score #zs room matches 5 run fill -5 202 -56 -5 202 -56 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -50 3 201 -50 minecraft:dirt
execute if score #zs room matches 5 run fill 1 202 -50 3 202 -50 minecraft:podzol
execute if score #zs room matches 5 run fill 0 201 -49 0 201 -49 minecraft:dirt
execute if score #zs room matches 5 run fill 0 202 -49 0 202 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -49 4 201 -48 minecraft:dirt
execute if score #zs room matches 5 run fill 4 202 -49 4 202 -48 minecraft:podzol
execute if score #zs room matches 5 run fill -1 201 -48 -1 201 -46 minecraft:dirt
execute if score #zs room matches 5 run fill -1 202 -48 -1 202 -46 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 -48 5 201 -48 minecraft:dirt
execute if score #zs room matches 5 run fill 5 202 -48 5 202 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -47 3 201 -47 minecraft:dirt
execute if score #zs room matches 5 run fill 3 202 -47 3 202 -47 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -46 2 201 -44 minecraft:dirt
execute if score #zs room matches 5 run fill 2 202 -46 2 202 -44 minecraft:podzol
execute if score #zs room matches 5 run fill 0 201 -45 0 201 -45 minecraft:dirt
execute if score #zs room matches 5 run fill 0 202 -45 0 202 -45 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -44 1 201 -44 minecraft:dirt
execute if score #zs room matches 5 run fill 1 202 -44 1 202 -44 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 -37 -4 201 -37 minecraft:dirt
execute if score #zs room matches 5 run fill -8 202 -37 -4 202 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -36 -8 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -9 202 -36 -8 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 -36 -3 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -4 202 -36 -3 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -35 -9 201 -32 minecraft:dirt
execute if score #zs room matches 5 run fill -9 202 -35 -9 202 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -3 201 -35 -3 201 -32 minecraft:dirt
execute if score #zs room matches 5 run fill -3 202 -35 -3 202 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 -32 -8 201 -31 minecraft:dirt
execute if score #zs room matches 5 run fill -8 202 -32 -8 202 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 -32 -4 201 -31 minecraft:dirt
execute if score #zs room matches 5 run fill -4 202 -32 -4 202 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 -31 -5 201 -31 minecraft:dirt
execute if score #zs room matches 5 run fill -7 202 -31 -5 202 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -3 201 -23 -2 201 -23 minecraft:dirt
execute if score #zs room matches 5 run fill -3 202 -23 -2 202 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 -23 -4 201 -23 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -4 202 -23 -4 202 -23 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -49 3 202 -48 minecraft:dirt
execute if score #zs room matches 5 run fill 1 203 -49 3 203 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 0 201 -48 0 202 -46 minecraft:dirt
execute if score #zs room matches 5 run fill 0 203 -48 0 203 -46 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -47 2 202 -47 minecraft:dirt
execute if score #zs room matches 5 run fill 1 203 -47 2 203 -47 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -46 1 202 -45 minecraft:dirt
execute if score #zs room matches 5 run fill 1 203 -46 1 203 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 -36 -5 202 -32 minecraft:dirt
execute if score #zs room matches 5 run fill -7 203 -36 -5 203 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 -35 -8 202 -33 minecraft:dirt
execute if score #zs room matches 5 run fill -8 203 -35 -8 203 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 -35 -4 202 -33 minecraft:dirt
execute if score #zs room matches 5 run fill -4 203 -35 -4 203 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -27 -7 202 -27 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -9 203 -27 -7 203 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -6 201 -27 -2 202 -24 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -6 203 -27 -2 203 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -26 -7 202 -24 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -9 203 -26 -7 203 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -57 -13 205 -57 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -14 206 -57 -13 206 -57 minecraft:podzol
execute if score #zs room matches 6 run fill -14 201 -56 -13 205 -56 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -14 206 -56 -13 206 -56 minecraft:podzol
execute if score #zs room matches 6 run fill 18 201 -51 18 207 -51 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 18 208 -51 18 208 -51 minecraft:podzol
execute if score #zs room matches 6 run fill -14 201 -30 -13 207 -29 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -14 208 -30 -13 208 -29 minecraft:podzol
execute if score #zs room matches 6 run fill 18 201 -50 18 207 -47 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 18 208 -50 18 208 -47 minecraft:podzol
execute if score #zs room matches 6 run fill -2 201 -39 -2 207 -35 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -2 208 -39 -2 208 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -13 201 -31 -12 207 -31 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -13 208 -31 -12 208 -31 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 -30 -12 207 -30 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -12 208 -30 -12 208 -30 minecraft:podzol
execute if score #zs room matches 6 positioned -15 201 -40 run function rlk:room/prop/i_house_b_r1
execute if score #zs room matches 6 positioned 9 201 -54 run function rlk:room/prop/i_house_c_r2
execute if score #zs room matches 6 positioned -12 201 -39 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 6 positioned -6 204 -32 run function rlk:room/prop/i_lantern
execute if score #zs room matches 6 positioned -1 202 -45 run function rlk:room/prop/i_pillar
execute if score #zs room matches 6 positioned -1 201 -54 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 6 positioned 16 201 -59 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 6 positioned -13 201 -43 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 6 positioned -8 201 -43 run function rlk:room/prop/i_shop
execute if score #zs room matches 6 positioned 18 201 -57 run function rlk:room/prop/i_pillar
execute if score #zs room matches 6 positioned -9 203 -35 run function rlk:room/prop/i_lantern
execute if score #zs room matches 6 positioned -6 202 -55 run function rlk:room/prop/i_wall_x
execute if score #zs room matches 6 positioned -19 201 -59 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 6 positioned -10 202 -28 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 6 positioned 11 201 -47 run function rlk:room/prop/i_lantern
execute if score #zs room matches 6 positioned 12 201 -43 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned 11 201 -50 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -15 202 -49 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned -5 204 -25 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 6 201 -55 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned -11 201 -47 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 11 201 -49 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -2 202 -32 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned 17 201 -45 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned -2 201 -51 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 6 201 -42 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 7 201 -55 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned -3 201 -30 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 7 201 -51 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -16 201 -42 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -8 201 -54 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 11 201 -51 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 16 201 -57 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned -10 202 -29 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned -3 201 -43 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -10 201 -41 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned -15 202 -52 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -14 201 -48 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -2 201 -30 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -5 204 -27 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -14 201 -51 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 run setblock -14 207 -57 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -14 207 -56 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -14 209 -29 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -13 207 -56 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -13 209 -30 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -13 209 -29 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -2 209 -39 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -2 209 -35 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 18 209 -51 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 18 209 -50 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 18 209 -48 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -9 204 -27 minecraft:dark_oak_fence[east=true,south=true] keep
execute if score #zs room matches 6 run setblock -9 204 -26 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 6 run setblock -9 204 -25 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 6 run setblock -9 204 -24 minecraft:dark_oak_fence[east=true,north=true] keep
execute if score #zs room matches 6 run setblock -8 204 -27 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock -8 204 -24 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock -7 204 -27 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock -7 204 -24 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock -6 204 -27 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock -6 204 -24 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock -5 204 -27 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock -5 204 -24 minecraft:dark_oak_fence[west=true] keep
execute if score #zs room matches 6 run setblock -4 204 -27 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock -3 204 -27 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock -2 204 -27 minecraft:dark_oak_fence[west=true] keep
execute if score #zs room matches 7 positioned 14 201 -49 run function rlk:room/prop/i_sakura_big
return 7
