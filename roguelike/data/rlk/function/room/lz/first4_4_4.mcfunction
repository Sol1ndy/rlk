# 구역 건설 (first4_4, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -20 -60 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -20 -41 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -19 -41 208 -1 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -19 -41 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 0 -41 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -60 201 0 -60 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -41 201 0 -41 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 19 -42 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -59 201 0 -42 208 18 minecraft:air
execute if score #zs room matches 3 run fill -59 209 0 -42 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 -20 -22 209 -20 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 -1 -22 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 -19 -22 208 -2 minecraft:air
execute if score #zs room matches 4 run fill -40 209 -19 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -56 200 -7 -53 200 -5 minecraft:moss_block
execute if score #zs room matches 4 run fill -27 200 -10 -26 200 -9 minecraft:gravel
execute if score #zs room matches 4 run fill -30 200 -19 -26 200 -18 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -55 200 -9 -53 200 -7 minecraft:gravel
execute if score #zs room matches 4 run fill -55 200 -10 -53 200 -8 minecraft:packed_mud
execute if score #zs room matches 4 run fill -56 200 -4 -53 200 -2 minecraft:packed_mud
execute if score #zs room matches 4 run fill -58 200 -6 -54 200 -4 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -44 200 6 -43 200 8 minecraft:packed_mud
execute if score #zs room matches 4 run fill -60 205 -6 -60 206 -3 minecraft:andesite
execute if score #zs room matches 4 run fill -60 205 -20 -60 205 -16 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 203 -15 -60 205 -13 minecraft:calcite
execute if score #zs room matches 4 run fill -52 203 -20 -47 204 -20 minecraft:cobblestone
execute if score #zs room matches 4 run fill -48 201 -20 -43 201 -20 minecraft:calcite
execute if score #zs room matches 4 run fill -54 204 -20 -51 207 -20 minecraft:moss_block
execute if score #zs room matches 4 run fill -48 202 -20 -44 202 -20 minecraft:andesite
execute if score #zs room matches 4 run fill -60 210 12 -60 210 17 minecraft:calcite
execute if score #zs room matches 4 run fill -60 210 9 -60 210 14 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 210 3 -60 210 5 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 201 9 -60 210 9 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -41 207 8 -41 210 9 minecraft:calcite
execute if score #zs room matches 4 run fill -41 210 3 -41 210 6 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -41 210 1 -41 210 3 minecraft:cobblestone
execute if score #zs room matches 4 run fill -41 206 1 -41 208 1 minecraft:andesite
execute if score #zs room matches 4 run fill -48 209 19 -48 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -52 208 19 -47 208 19 minecraft:calcite
execute if score #zs room matches 4 run fill -45 210 19 -44 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -41 201 19 -41 202 19 minecraft:calcite
execute if score #zs room matches 5 run fill -60 201 19 -60 210 19 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -21 203 -12 -21 206 -8 minecraft:moss_block
execute if score #zs room matches 5 run fill -21 209 -14 -21 210 -14 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 210 -5 -21 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -26 209 -20 -22 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -33 210 -20 -29 210 -20 minecraft:moss_block
execute if score #zs room matches 5 run fill -23 209 -20 -23 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -30 209 -20 -27 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -28 210 -20 -28 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -39 201 -20 -38 201 -20 minecraft:moss_block
execute if score #zs room matches 5 run fill -31 207 -1 -28 210 -1 minecraft:cobblestone
execute if score #zs room matches 5 run fill -34 201 -1 -34 210 -1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -40 209 -1 -35 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -38 202 -1 -34 202 -1 minecraft:tuff
execute if score #zs room matches 5 run fill -40 206 -1 -35 209 -1 minecraft:tuff
execute if score #zs room matches 5 run fill -30 201 -1 -30 210 -1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -20 -41 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -19 -41 210 -1 minecraft:air
execute if score #zs room matches 5 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -41 210 0 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 19 -42 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 0 -42 210 18 minecraft:air
execute if score #zs room matches 5 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -20 -22 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -19 -22 210 -2 minecraft:air
execute if score #zs room matches 5 run fill -54 201 -19 -53 201 -19 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 -19 -44 201 -19 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -19 -36 201 -19 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 -18 -55 201 -17 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -18 -36 201 -17 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -17 -35 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 -16 -56 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 -16 -46 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -16 -36 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -16 -34 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 -15 -47 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 -15 -45 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -15 -37 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -15 -33 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 -14 -55 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 -14 -43 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -14 -32 201 -8 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 -13 -42 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -13 -31 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -40 201 -12 -40 201 -8 minecraft:podzol
execute if score #zs room matches 5 run fill -41 201 -11 -41 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -8 -33 201 -6 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 -1 -52 201 -1 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 0 -55 201 0 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 0 -50 201 0 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 1 -56 201 1 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 1 -49 201 1 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 2 -57 201 2 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 2 -49 201 2 minecraft:podzol
execute if score #zs room matches 5 run fill -58 201 3 -58 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 3 -48 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 6 -57 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 6 -49 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 7 -56 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 7 -50 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 8 -55 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 8 -51 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 13 -50 201 15 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 -19 -50 201 -18 minecraft:dirt
execute if score #zs room matches 5 run fill -52 202 -19 -50 202 -18 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 -19 -39 201 -15 minecraft:dirt
execute if score #zs room matches 5 run fill -43 202 -19 -39 202 -15 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 -18 -53 201 -16 minecraft:dirt
execute if score #zs room matches 5 run fill -54 202 -18 -53 202 -16 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 -18 -44 201 -15 minecraft:dirt
execute if score #zs room matches 5 run fill -44 202 -18 -44 202 -15 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -18 -38 201 -11 minecraft:dirt
execute if score #zs room matches 5 run fill -38 202 -18 -38 202 -11 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 -16 -55 201 -15 minecraft:dirt
execute if score #zs room matches 5 run fill -55 202 -16 -55 202 -15 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 -16 -47 201 -16 minecraft:dirt
execute if score #zs room matches 5 run fill -52 202 -16 -47 202 -16 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 -16 -45 201 -16 minecraft:dirt
execute if score #zs room matches 5 run fill -45 202 -16 -45 202 -16 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -16 -37 201 -16 minecraft:dirt
execute if score #zs room matches 5 run fill -37 202 -16 -37 202 -16 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 -14 -39 201 -14 minecraft:dirt
execute if score #zs room matches 5 run fill -42 202 -14 -39 202 -14 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -14 -34 201 -11 minecraft:dirt
execute if score #zs room matches 5 run fill -37 202 -14 -34 202 -11 minecraft:podzol
execute if score #zs room matches 5 run fill -41 201 -13 -39 201 -13 minecraft:dirt
execute if score #zs room matches 5 run fill -41 202 -13 -39 202 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -13 -33 201 -9 minecraft:dirt
execute if score #zs room matches 5 run fill -33 202 -13 -33 202 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -41 201 -12 -41 201 -12 minecraft:dirt
execute if score #zs room matches 5 run fill -41 202 -12 -41 202 -12 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -12 -39 201 -11 minecraft:dirt
execute if score #zs room matches 5 run fill -39 202 -12 -39 202 -11 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -10 -34 201 -7 minecraft:dirt
execute if score #zs room matches 5 run fill -34 202 -10 -34 202 -7 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 0 -52 201 1 minecraft:dirt
execute if score #zs room matches 5 run fill -54 202 0 -52 202 1 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 1 -55 201 2 minecraft:dirt
execute if score #zs room matches 5 run fill -55 202 1 -55 202 2 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 1 -51 201 2 minecraft:dirt
execute if score #zs room matches 5 run fill -51 202 1 -51 202 2 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 2 -56 201 6 minecraft:dirt
execute if score #zs room matches 5 run fill -56 202 2 -56 202 6 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 2 -50 201 4 minecraft:dirt
execute if score #zs room matches 5 run fill -50 202 2 -50 202 4 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 3 -57 201 5 minecraft:dirt
execute if score #zs room matches 5 run fill -57 202 3 -57 202 5 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 3 -49 201 5 minecraft:dirt
execute if score #zs room matches 5 run fill -49 202 3 -49 202 5 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 6 -55 201 7 minecraft:dirt
execute if score #zs room matches 5 run fill -55 202 6 -55 202 7 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 7 -53 201 8 minecraft:dirt
execute if score #zs room matches 5 run fill -54 202 7 -53 202 8 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 8 -52 201 8 minecraft:dirt
execute if score #zs room matches 5 run fill -52 202 8 -52 202 8 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 14 -51 201 14 minecraft:dirt
execute if score #zs room matches 5 run fill -51 202 14 -51 202 14 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 15 -51 201 15 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -51 202 15 -51 202 15 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -6 -34 201 -6 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -34 202 -6 -34 202 -6 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 13 -51 201 13 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -51 202 13 -51 202 13 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 -17 -50 202 -17 minecraft:dirt
execute if score #zs room matches 5 run fill -52 203 -17 -50 203 -17 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 2 -52 202 5 minecraft:dirt
execute if score #zs room matches 5 run fill -54 203 2 -52 203 5 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 3 -55 202 5 minecraft:dirt
execute if score #zs room matches 5 run fill -55 203 3 -55 203 5 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 3 -51 202 4 minecraft:dirt
execute if score #zs room matches 5 run fill -51 203 3 -51 203 4 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 6 -53 202 6 minecraft:dirt
execute if score #zs room matches 5 run fill -54 203 6 -53 203 6 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -6 -37 202 -6 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -39 203 -6 -37 203 -6 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 9 -58 202 11 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -59 203 9 -58 203 11 minecraft:podzol
execute if score #zs room matches 6 run fill -54 201 10 -52 202 13 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -54 203 10 -52 203 13 minecraft:podzol
execute if score #zs room matches 6 run fill -39 201 -10 -35 202 -7 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -39 203 -10 -35 203 -7 minecraft:podzol
execute if score #zs room matches 6 run fill -36 201 -6 -35 202 -6 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -36 203 -6 -35 203 -6 minecraft:podzol
execute if score #zs room matches 6 run fill -57 201 9 -52 202 9 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -57 203 9 -52 203 9 minecraft:podzol
execute if score #zs room matches 6 run fill -57 201 10 -55 202 15 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -57 203 10 -55 203 15 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 12 -58 202 15 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -59 203 12 -58 203 15 minecraft:podzol
execute if score #zs room matches 6 run fill -54 201 14 -52 202 15 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -54 203 14 -52 203 15 minecraft:podzol
execute if score #zs room matches 6 run fill -22 201 -6 -22 205 -2 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -22 206 -6 -22 206 -2 minecraft:podzol
execute if score #zs room matches 6 run fill -48 201 -19 -46 207 -19 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -48 208 -19 -46 208 -19 minecraft:podzol
execute if score #zs room matches 6 run fill -49 201 -18 -49 207 -17 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -49 208 -18 -49 208 -17 minecraft:podzol
execute if score #zs room matches 6 run fill -45 201 -18 -45 207 -17 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -45 208 -18 -45 208 -17 minecraft:podzol
execute if score #zs room matches 6 run fill -52 201 6 -50 207 6 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -52 208 6 -50 208 6 minecraft:podzol
execute if score #zs room matches 6 run fill -52 201 7 -51 207 7 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -52 208 7 -51 208 7 minecraft:podzol
execute if score #zs room matches 6 run fill -49 201 -19 -49 207 -19 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -49 208 -19 -49 208 -19 minecraft:podzol
execute if score #zs room matches 6 run fill -45 201 -19 -45 207 -19 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -45 208 -19 -45 208 -19 minecraft:podzol
execute if score #zs room matches 6 run fill -48 201 -18 -46 207 -17 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -48 208 -18 -46 208 -17 minecraft:podzol
execute if score #zs room matches 6 run fill -51 201 5 -50 207 5 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -51 208 5 -50 208 5 minecraft:podzol
execute if score #zs room matches 6 positioned -25 201 -12 run function rlk:room/prop/i_shop_r3
execute if score #zs room matches 6 positioned -59 201 -7 run function rlk:room/prop/i_lantern
execute if score #zs room matches 6 positioned -30 201 -10 run function rlk:room/prop/i_lantern
execute if score #zs room matches 6 positioned -45 201 18 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 6 positioned -54 201 -2 run function rlk:room/prop/i_pillar
execute if score #zs room matches 6 positioned -47 201 -1 run function rlk:room/prop/i_pillar
execute if score #zs room matches 6 positioned -38 203 -17 run function rlk:room/prop/i_torii_z
execute if score #zs room matches 6 positioned -26 201 -4 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 6 positioned -53 203 -16 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -52 201 -6 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned -23 201 -14 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -28 201 -7 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -58 201 -15 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned -46 201 -7 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -40 203 -16 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -29 201 -15 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -50 201 10 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -55 201 -11 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -35 201 -2 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned -56 202 -15 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -35 201 -18 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -48 201 -6 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -27 201 -13 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned -42 201 -7 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -28 201 -7 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -37 202 -19 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -55 204 10 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -30 201 -7 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -52 203 1 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned -52 202 -1 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -49 201 -14 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -51 203 2 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -45 201 7 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned -32 201 -3 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -53 204 9 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 run setblock -52 209 6 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -51 209 6 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -51 209 7 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -50 209 5 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -49 209 -19 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -49 209 -17 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -48 209 -19 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -48 209 -18 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -48 209 -17 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -47 209 -18 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -47 209 -17 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -46 209 -19 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -46 209 -18 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -46 209 -17 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -45 209 -19 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -22 207 -6 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -22 207 -5 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -22 207 -4 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -22 207 -2 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -59 204 9 minecraft:dark_oak_fence[east=true] keep
execute if score #zs room matches 6 run setblock -59 204 15 minecraft:dark_oak_fence[east=true] keep
execute if score #zs room matches 6 run setblock -58 204 9 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock -58 204 15 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock -57 204 9 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock -57 204 15 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock -56 204 9 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock -56 204 15 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock -55 204 9 minecraft:dark_oak_fence[west=true] keep
execute if score #zs room matches 6 run setblock -55 204 15 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock -54 204 15 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock -53 204 15 minecraft:dark_oak_fence[west=true] keep
execute if score #zs room matches 6 run setblock -52 204 10 minecraft:dark_oak_fence[south=true] keep
execute if score #zs room matches 6 run setblock -52 204 11 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 6 run setblock -52 204 12 minecraft:dark_oak_fence[north=true] keep
execute if score #zs room matches 6 run setblock -39 204 -9 minecraft:dark_oak_fence[south=true] keep
execute if score #zs room matches 6 run setblock -39 204 -8 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 6 run setblock -39 204 -7 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 6 run setblock -39 204 -6 minecraft:dark_oak_fence[east=true,north=true] keep
execute if score #zs room matches 6 run setblock -38 204 -6 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock -37 204 -6 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock -36 204 -6 minecraft:dark_oak_fence[west=true] keep
return 7
