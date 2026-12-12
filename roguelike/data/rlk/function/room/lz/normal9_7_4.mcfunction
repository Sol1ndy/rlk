# 구역 건설 (normal9_7, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -40 -41 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -40 -60 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -40 -41 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -21 -41 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -39 -41 208 -22 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -39 -41 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -40 -22 209 -40 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -39 -22 208 -21 minecraft:air
execute if score #zs room matches 2 run fill -40 209 -39 -22 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill -40 201 -20 -40 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -39 201 -1 -22 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -39 201 -20 -22 208 -2 minecraft:air
execute if score #zs room matches 4 run fill -39 209 -20 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -55 200 -30 -53 200 -28 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -51 200 -31 -47 200 -28 minecraft:gravel
execute if score #zs room matches 4 run fill -47 200 -24 -46 200 -23 minecraft:moss_block
execute if score #zs room matches 4 run fill -34 200 -30 -33 200 -27 minecraft:packed_mud
execute if score #zs room matches 4 run fill -35 200 -27 -33 200 -24 minecraft:moss_block
execute if score #zs room matches 4 run fill -49 200 -29 -45 200 -26 minecraft:packed_mud
execute if score #zs room matches 4 run fill -34 200 -8 -30 200 -5 minecraft:gravel
execute if score #zs room matches 4 run fill -33 200 -10 -30 200 -8 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 205 -28 -60 207 -23 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 209 -40 -60 210 -35 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -52 207 -40 -51 209 -40 minecraft:andesite
execute if score #zs room matches 4 run fill -59 210 -40 -56 210 -40 minecraft:andesite
execute if score #zs room matches 4 run fill -58 209 -40 -57 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -49 201 -21 -44 201 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill -59 208 -21 -58 208 -21 minecraft:andesite
execute if score #zs room matches 4 run fill -46 201 -21 -42 201 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill -45 207 -21 -45 208 -21 minecraft:andesite
execute if score #zs room matches 4 run fill -21 206 -29 -21 209 -28 minecraft:cobblestone
execute if score #zs room matches 4 run fill -21 201 -21 -21 210 -21 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -36 209 -40 -32 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -23 210 -40 -22 210 -40 minecraft:calcite
execute if score #zs room matches 4 run fill -36 206 -40 -35 207 -40 minecraft:tuff
execute if score #zs room matches 4 run fill -25 205 -40 -22 206 -40 minecraft:andesite
execute if score #zs room matches 4 run fill -22 205 -40 -21 206 -40 minecraft:tuff
execute if score #zs room matches 4 run fill -40 205 -15 -40 208 -13 minecraft:cobblestone
execute if score #zs room matches 4 run fill -40 204 -12 -40 205 -8 minecraft:cobblestone
execute if score #zs room matches 4 run fill -40 210 -4 -40 210 -2 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 207 -2 -40 210 -1 minecraft:andesite
execute if score #zs room matches 4 run fill -21 205 -19 -21 205 -16 minecraft:cobblestone
execute if score #zs room matches 4 run fill -21 202 -8 -21 204 -7 minecraft:tuff
execute if score #zs room matches 4 run fill -21 206 -17 -21 209 -13 minecraft:tuff
execute if score #zs room matches 4 run fill -21 210 -6 -21 210 -4 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -34 201 -1 -34 202 -1 minecraft:andesite
execute if score #zs room matches 4 run fill -35 205 -1 -31 205 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill -26 209 -1 -22 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -40 -41 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -21 -41 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -39 -41 210 -22 minecraft:air
execute if score #zs room matches 4 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 -40 -22 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 -39 -22 210 -21 minecraft:air
execute if score #zs room matches 4 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -20 -22 210 -2 minecraft:air
execute if score #zs room matches 4 run fill -52 201 -39 -52 201 -37 minecraft:podzol
execute if score #zs room matches 4 run fill -41 201 -39 -40 201 -39 minecraft:podzol
execute if score #zs room matches 4 run fill -32 201 -39 -31 201 -39 minecraft:podzol
execute if score #zs room matches 4 run fill -42 201 -38 -41 201 -37 minecraft:podzol
execute if score #zs room matches 4 run fill -31 201 -38 -30 201 -37 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 -36 -59 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill -53 201 -36 -53 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill -42 201 -36 -42 201 -32 minecraft:podzol
execute if score #zs room matches 4 run fill -30 201 -36 -30 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill -58 201 -35 -58 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill -54 201 -35 -54 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 -35 -31 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill -57 201 -34 -55 201 -34 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 -34 -35 201 -34 minecraft:podzol
execute if score #zs room matches 4 run fill -41 201 -33 -41 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill -38 201 -33 -38 201 -29 minecraft:podzol
execute if score #zs room matches 4 run fill -40 201 -31 -40 201 -30 minecraft:podzol
execute if score #zs room matches 4 run fill -39 201 -30 -39 201 -29 minecraft:podzol
execute if score #zs room matches 4 run fill -25 201 -26 -22 201 -26 minecraft:podzol
execute if score #zs room matches 4 run fill -30 201 -25 -26 201 -25 minecraft:podzol
execute if score #zs room matches 4 run fill -23 201 -25 -22 201 -24 minecraft:podzol
execute if score #zs room matches 4 run fill -30 201 -24 -29 201 -24 minecraft:podzol
execute if score #zs room matches 4 run fill -29 201 -23 -29 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill -23 201 -23 -23 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill -28 201 -22 -24 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill -27 201 -21 -25 201 -21 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 -13 -34 201 -13 minecraft:podzol
execute if score #zs room matches 4 run fill -26 201 -10 -22 201 -10 minecraft:podzol
execute if score #zs room matches 4 run fill -26 201 -9 -26 201 -9 minecraft:podzol
execute if score #zs room matches 4 run fill -27 201 -8 -27 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill -26 201 -7 -25 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill -24 201 -6 -24 201 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -23 201 -2 -22 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 -39 -59 201 -37 minecraft:dirt
execute if score #zs room matches 4 run fill -59 202 -39 -59 202 -37 minecraft:podzol
execute if score #zs room matches 4 run fill -53 201 -39 -53 201 -37 minecraft:dirt
execute if score #zs room matches 4 run fill -53 202 -39 -53 202 -37 minecraft:podzol
execute if score #zs room matches 4 run fill -39 201 -39 -37 201 -39 minecraft:dirt
execute if score #zs room matches 4 run fill -39 202 -39 -37 202 -39 minecraft:podzol
execute if score #zs room matches 4 run fill -33 201 -39 -33 201 -36 minecraft:dirt
execute if score #zs room matches 4 run fill -33 202 -39 -33 202 -36 minecraft:podzol
execute if score #zs room matches 4 run fill -40 201 -38 -38 201 -38 minecraft:dirt
execute if score #zs room matches 4 run fill -40 202 -38 -38 202 -38 minecraft:podzol
execute if score #zs room matches 4 run fill -32 201 -38 -32 201 -36 minecraft:dirt
execute if score #zs room matches 4 run fill -32 202 -38 -32 202 -36 minecraft:podzol
execute if score #zs room matches 4 run fill -40 201 -37 -39 201 -37 minecraft:dirt
execute if score #zs room matches 4 run fill -40 202 -37 -39 202 -37 minecraft:podzol
execute if score #zs room matches 4 run fill -58 201 -36 -58 201 -36 minecraft:dirt
execute if score #zs room matches 4 run fill -58 202 -36 -58 202 -36 minecraft:podzol
execute if score #zs room matches 4 run fill -54 201 -36 -54 201 -36 minecraft:dirt
execute if score #zs room matches 4 run fill -54 202 -36 -54 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -41 201 -36 -40 201 -34 minecraft:dirt
execute if score #zs room matches 5 run fill -41 202 -36 -40 202 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -36 -34 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -34 202 -36 -34 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -36 -31 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -31 202 -36 -31 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 -35 -55 201 -35 minecraft:dirt
execute if score #zs room matches 5 run fill -57 202 -35 -55 202 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -35 -35 201 -35 minecraft:dirt
execute if score #zs room matches 5 run fill -37 202 -35 -35 202 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -34 -38 201 -34 minecraft:dirt
execute if score #zs room matches 5 run fill -38 202 -34 -38 202 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -40 201 -33 -39 201 -32 minecraft:dirt
execute if score #zs room matches 5 run fill -40 202 -33 -39 202 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -31 -39 201 -31 minecraft:dirt
execute if score #zs room matches 5 run fill -39 202 -31 -39 202 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 -25 -24 201 -23 minecraft:dirt
execute if score #zs room matches 5 run fill -25 202 -25 -24 202 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -24 -26 201 -23 minecraft:dirt
execute if score #zs room matches 5 run fill -28 202 -24 -26 202 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -14 -35 201 -14 minecraft:dirt
execute if score #zs room matches 5 run fill -35 202 -14 -35 202 -14 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 -9 -22 201 -9 minecraft:dirt
execute if score #zs room matches 5 run fill -25 202 -9 -22 202 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -8 -25 201 -8 minecraft:dirt
execute if score #zs room matches 5 run fill -26 202 -8 -25 202 -8 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -7 -24 201 -7 minecraft:dirt
execute if score #zs room matches 5 run fill -24 202 -7 -24 202 -7 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 -6 -23 201 -3 minecraft:dirt
execute if score #zs room matches 5 run fill -23 202 -6 -23 202 -3 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 -4 -22 201 -3 minecraft:dirt
execute if score #zs room matches 5 run fill -22 202 -4 -22 202 -3 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -14 -36 201 -14 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -36 202 -14 -36 202 -14 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -14 -34 201 -14 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -34 202 -14 -34 202 -14 minecraft:podzol
execute if score #zs room matches 5 run fill -58 201 -39 -54 202 -37 minecraft:dirt
execute if score #zs room matches 5 run fill -58 203 -39 -54 203 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -38 -37 202 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -37 203 -38 -37 203 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -37 -38 202 -35 minecraft:dirt
execute if score #zs room matches 5 run fill -38 203 -37 -38 203 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 -36 -55 202 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -57 203 -36 -55 203 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -36 -39 202 -34 minecraft:dirt
execute if score #zs room matches 5 run fill -39 203 -36 -39 203 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -36 -35 202 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -36 203 -36 -35 203 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -15 -35 202 -15 minecraft:dirt
execute if score #zs room matches 5 run fill -35 203 -15 -35 203 -15 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -8 -22 202 -8 minecraft:dirt
execute if score #zs room matches 5 run fill -24 203 -8 -22 203 -8 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 -7 -22 202 -7 minecraft:dirt
execute if score #zs room matches 5 run fill -23 203 -7 -22 203 -7 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 -6 -22 202 -5 minecraft:dirt
execute if score #zs room matches 5 run fill -22 203 -6 -22 203 -5 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -15 -36 202 -15 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -36 203 -15 -36 203 -15 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -15 -34 202 -15 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -34 203 -15 -34 203 -15 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -20 -37 203 -19 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -39 204 -20 -37 204 -19 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -16 -33 203 -16 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -33 204 -16 -33 204 -16 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -20 -33 203 -17 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -36 204 -20 -33 204 -17 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -18 -37 203 -16 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -39 204 -18 -37 204 -16 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -16 -34 203 -16 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -36 204 -16 -34 204 -16 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 -32 -51 205 -32 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -51 206 -32 -51 206 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 -34 -51 205 -33 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -51 206 -34 -51 206 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 -33 -52 205 -33 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -52 206 -33 -52 206 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 -33 -50 205 -33 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -50 206 -33 -50 206 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -14 -31 206 -13 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -31 207 -14 -31 207 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -13 -32 206 -13 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -32 207 -13 -32 207 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -14 -30 206 -13 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -30 207 -14 -30 207 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -12 -31 206 -12 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -32 207 -12 -31 207 -12 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -39 -34 207 -37 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -36 208 -39 -34 208 -37 minecraft:podzol
execute if score #zs room matches 5 positioned -25 201 -14 run function rlk:room/prop/i_shop_r3
execute if score #zs room matches 5 positioned -26 203 -23 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 5 positioned -28 201 -19 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 5 positioned -36 205 -18 run function rlk:room/prop/i_rock
execute if score #zs room matches 5 positioned -32 201 -8 run function rlk:room/prop/i_sakura
execute if score #zs room matches 5 positioned -52 201 -29 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 5 positioned -41 201 -27 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 5 positioned -25 202 -26 run function rlk:room/prop/i_wall_x
execute if score #zs room matches 5 positioned -46 201 -32 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -38 201 -27 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -56 201 -23 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned -38 205 -19 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned -22 201 -33 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -36 201 -27 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -37 201 -32 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned -34 205 -17 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -30 202 -38 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -56 201 -27 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned -35 204 -36 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -36 201 -27 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned -29 201 -20 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -27 202 -7 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -43 201 -39 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -58 201 -27 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -26 201 -36 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -24 201 -17 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -24 201 -32 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned -29 201 -2 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -31 201 -5 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned -25 201 -19 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned -50 201 -39 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -45 201 -39 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned -44 201 -26 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -25 201 -35 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned -41 201 -28 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 run setblock -51 207 -33 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -51 207 -32 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -36 209 -39 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -36 209 -38 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -36 209 -37 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -35 209 -38 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -35 209 -37 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -34 209 -39 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -34 209 -38 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -34 209 -37 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -32 208 -12 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -31 208 -14 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -31 208 -13 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -31 208 -12 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -30 208 -14 minecraft:cherry_leaves[persistent=true] keep
return 6
