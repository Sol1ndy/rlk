# 구역 건설 (normal8_4, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -60 -21 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -60 -40 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -60 -21 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -59 -21 208 -41 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -59 -21 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 -40 -40 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -21 -21 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -40 -21 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -40 -21 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 -60 -1 200 -41 minecraft:podzol
execute if score #zs room matches 3 run fill -1 201 -60 -1 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 -60 -2 209 -60 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 -59 -2 208 -41 minecraft:air
execute if score #zs room matches 3 run fill -20 209 -59 -2 209 -41 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -21 -2 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -40 -2 208 -22 minecraft:air
execute if score #zs room matches 4 run fill -20 209 -40 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -36 200 -59 -34 200 -56 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -37 200 -53 -35 200 -50 minecraft:gravel
execute if score #zs room matches 5 run fill -22 200 -25 -21 200 -24 minecraft:gravel
execute if score #zs room matches 5 run fill -38 200 -42 -37 200 -39 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -17 200 -33 -16 200 -32 minecraft:gravel
execute if score #zs room matches 5 run fill -23 200 -42 -21 200 -41 minecraft:packed_mud
execute if score #zs room matches 5 run fill -40 210 -58 -40 210 -54 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 209 -55 -40 210 -52 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 201 -57 -40 201 -56 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 201 -44 -40 202 -43 minecraft:cobblestone
execute if score #zs room matches 5 run fill -40 209 -57 -40 210 -54 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -30 209 -60 -29 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -28 206 -60 -24 206 -60 minecraft:moss_block
execute if score #zs room matches 5 run fill -32 205 -60 -30 206 -60 minecraft:tuff
execute if score #zs room matches 5 run fill -40 209 -28 -40 210 -24 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 204 -25 -40 205 -22 minecraft:tuff
execute if score #zs room matches 5 run fill -40 201 -26 -40 210 -26 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -27 210 -21 -25 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -28 208 -21 -24 210 -21 minecraft:andesite
execute if score #zs room matches 5 run fill -36 208 -21 -33 209 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill -1 202 -52 -1 202 -50 minecraft:moss_block
execute if score #zs room matches 5 run fill -1 201 -42 -1 210 -42 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -1 201 -50 -1 210 -50 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -1 209 -48 -1 210 -44 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 209 -46 -1 210 -45 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -5 209 -60 -5 209 -60 minecraft:andesite
execute if score #zs room matches 5 run fill -6 209 -60 -2 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -16 205 -60 -15 208 -60 minecraft:tuff
execute if score #zs room matches 5 run fill -1 205 -37 -1 207 -36 minecraft:tuff
execute if score #zs room matches 5 run fill -1 209 -26 -1 210 -22 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 201 -32 -1 210 -32 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -1 209 -33 -1 210 -29 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 209 -30 -1 209 -26 minecraft:andesite
execute if score #zs room matches 5 run fill -6 201 -21 -6 210 -21 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -14 204 -21 -14 205 -21 minecraft:tuff
execute if score #zs room matches 5 run fill -18 209 -21 -18 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -18 201 -21 -13 202 -21 minecraft:cobblestone
execute if score #zs room matches 5 run fill -10 209 -21 -8 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -19 207 -21 -19 208 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 210 -60 -40 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -60 -21 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -59 -21 210 -41 minecraft:air
execute if score #zs room matches 5 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -21 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -40 -21 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -59 -2 210 -41 minecraft:air
execute if score #zs room matches 5 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -40 -2 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -18 201 -52 -16 201 -51 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -51 -15 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill -20 201 -50 -19 201 -50 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -50 -16 201 -50 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -50 -14 201 -48 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -49 -29 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill -20 201 -49 -20 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -48 -32 201 -41 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -48 -21 201 -48 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 -48 -13 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -47 -25 201 -47 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -47 -11 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -46 -16 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -46 -14 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -45 -17 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -45 -11 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 -44 -25 201 -41 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -44 -15 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 -44 -10 201 -44 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -43 -9 201 -41 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -42 -27 201 -41 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 -42 -7 201 -42 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -41 -28 201 -41 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -41 -26 201 -41 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 -41 -8 201 -41 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 -40 -10 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -39 -31 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -38 -32 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -38 -28 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -38 -11 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -37 -35 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -37 -27 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -36 -36 201 -30 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -36 -34 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -36 -28 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -36 -26 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 -36 -13 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -35 -12 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 -34 -13 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -34 -10 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -33 -37 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 -33 -25 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 -33 -10 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -30 -34 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -29 -33 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -29 -9 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -28 -11 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -27 -12 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 -50 -17 201 -46 minecraft:dirt
execute if score #zs room matches 5 run fill -18 202 -50 -17 202 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -49 -19 201 -46 minecraft:dirt
execute if score #zs room matches 5 run fill -19 202 -49 -19 202 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -49 -16 201 -48 minecraft:dirt
execute if score #zs room matches 5 run fill -16 202 -49 -16 202 -48 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -48 -29 201 -48 minecraft:dirt
execute if score #zs room matches 5 run fill -31 202 -48 -29 202 -48 minecraft:podzol
execute if score #zs room matches 5 run fill -20 201 -48 -20 201 -46 minecraft:dirt
execute if score #zs room matches 5 run fill -20 202 -48 -20 202 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -47 -31 201 -42 minecraft:dirt
execute if score #zs room matches 5 run fill -31 202 -47 -31 202 -42 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -47 -27 201 -47 minecraft:dirt
execute if score #zs room matches 5 run fill -28 202 -47 -27 202 -47 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -47 -21 201 -46 minecraft:dirt
execute if score #zs room matches 5 run fill -24 202 -47 -21 202 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -46 -25 201 -45 minecraft:dirt
execute if score #zs room matches 5 run fill -27 202 -46 -25 202 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -45 -12 201 -45 minecraft:dirt
execute if score #zs room matches 5 run fill -15 202 -45 -12 202 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -44 -26 201 -43 minecraft:dirt
execute if score #zs room matches 5 run fill -27 202 -44 -26 202 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -44 -11 201 -39 minecraft:dirt
execute if score #zs room matches 5 run fill -14 202 -44 -11 202 -39 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -43 -28 201 -42 minecraft:dirt
execute if score #zs room matches 5 run fill -28 202 -43 -28 202 -42 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 -43 -10 201 -41 minecraft:dirt
execute if score #zs room matches 5 run fill -10 202 -43 -10 202 -41 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -42 -29 201 -42 minecraft:dirt
execute if score #zs room matches 5 run fill -30 202 -42 -29 202 -42 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -42 -26 201 -42 minecraft:dirt
execute if score #zs room matches 5 run fill -26 202 -42 -26 202 -42 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -36 -29 201 -31 minecraft:dirt
execute if score #zs room matches 5 run fill -33 202 -36 -29 202 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -35 -34 201 -31 minecraft:dirt
execute if score #zs room matches 5 run fill -34 202 -35 -34 202 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -35 -28 201 -31 minecraft:dirt
execute if score #zs room matches 5 run fill -28 202 -35 -28 202 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -33 -11 201 -29 minecraft:dirt
execute if score #zs room matches 5 run fill -12 202 -33 -11 202 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -30 -32 201 -30 minecraft:dirt
execute if score #zs room matches 5 run fill -33 202 -30 -32 202 -30 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -29 -32 201 -28 minecraft:dirt
execute if score #zs room matches 5 run fill -32 202 -29 -32 202 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -27 -32 201 -27 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -32 202 -27 -32 202 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -47 -29 202 -43 minecraft:dirt
execute if score #zs room matches 5 run fill -30 203 -47 -29 203 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -46 -28 202 -44 minecraft:dirt
execute if score #zs room matches 5 run fill -28 203 -46 -28 203 -44 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -30 -31 202 -27 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -31 203 -30 -31 203 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -28 -25 202 -27 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -27 203 -28 -25 203 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -30 -25 202 -29 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -30 203 -30 -25 203 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -28 -28 202 -27 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -30 203 -28 -28 203 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -30 -38 207 -27 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -39 208 -30 -38 208 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -48 -15 207 -46 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -15 208 -48 -15 208 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -47 -16 207 -47 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -16 208 -47 -16 208 -47 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -47 -14 207 -47 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -14 208 -47 -14 208 -47 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -32 -38 207 -31 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -39 208 -32 -38 208 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -40 186 -58 -35 199 -52 minecraft:stone
execute if score #zs room matches 6 run fill -33 186 -58 -20 199 -52 minecraft:stone
execute if score #zs room matches 7 run fill -27 186 -53 -22 199 -50 minecraft:stone
execute if score #zs room matches 8 run fill -8 186 -39 -3 199 -31 minecraft:stone
execute if score #zs room matches 8 run fill -39 186 -57 -36 186 -53 minecraft:dirt
execute if score #zs room matches 8 run fill -39 187 -57 -36 188 -53 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill -39 189 -57 -36 201 -53 minecraft:air
execute if score #zs room matches 9 run fill -32 186 -57 -21 186 -53 minecraft:dirt
execute if score #zs room matches 9 run fill -32 187 -57 -21 188 -53 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill -32 189 -57 -21 201 -53 minecraft:air
execute if score #zs room matches 9 run fill -26 186 -52 -23 186 -51 minecraft:dirt
execute if score #zs room matches 9 run fill -26 187 -52 -23 188 -51 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill -26 189 -52 -23 201 -51 minecraft:air
execute if score #zs room matches 10 run fill -7 186 -38 -4 186 -32 minecraft:dirt
execute if score #zs room matches 10 run fill -7 187 -38 -4 188 -32 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 10 run fill -7 189 -38 -4 201 -32 minecraft:air
execute if score #zs room matches 10 positioned -34 201 -49 run function rlk:room/prop/i_house_c_r1
execute if score #zs room matches 10 positioned -35 201 -25 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned -26 201 -38 run function rlk:room/prop/i_rock
execute if score #zs room matches 10 positioned -10 201 -55 run function rlk:room/prop/i_pillar
execute if score #zs room matches 10 positioned -21 201 -32 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned -9 201 -49 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 10 positioned -14 201 -56 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned -18 202 -45 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 10 positioned -29 203 -34 run function rlk:room/prop/i_rock
execute if score #zs room matches 10 positioned -17 201 -55 run function rlk:room/prop/i_rock
execute if score #zs room matches 10 positioned -15 201 -29 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 10 positioned -16 201 -27 run function rlk:room/prop/i_pillar
execute if score #zs room matches 10 positioned -11 203 -44 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 10 positioned -5 201 -42 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 10 positioned -12 201 -36 run function rlk:room/prop/i_pillar
execute if score #zs room matches 10 positioned -31 201 -24 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 10 positioned -37 201 -42 run function rlk:room/prop/i_torii_z
execute if score #zs room matches 10 positioned -16 201 -59 run function rlk:room/prop/i_torii_x
execute if score #zs room matches 10 positioned -23 201 -25 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 10 positioned -12 201 -55 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -31 201 -59 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -14 201 -54 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -25 201 -55 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -27 201 -24 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -3 201 -31 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -2 201 -59 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -30 201 -53 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -25 201 -39 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -38 201 -38 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -5 201 -32 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -18 201 -24 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -5 201 -59 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -14 203 -40 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -21 201 -26 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -3 201 -33 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -16 201 -24 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -18 201 -38 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -26 202 -48 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -15 201 -34 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -37 201 -41 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -30 201 -22 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -35 201 -54 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -22 201 -32 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -26 201 -37 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -24 201 -55 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -35 202 -29 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -6 201 -40 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -4 201 -52 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -38 201 -54 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -34 201 -23 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -17 201 -59 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 run setblock -39 209 -32 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -39 209 -31 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -39 209 -29 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -39 209 -28 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -39 209 -27 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -38 209 -31 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -38 209 -29 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -38 209 -28 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -38 209 -27 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -15 209 -48 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -15 209 -47 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -15 209 -46 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -14 209 -47 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -30 204 -27 minecraft:dark_oak_fence[east=true] keep
execute if score #zs room matches 10 run setblock -29 204 -27 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 10 run setblock -28 204 -27 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 10 run setblock -27 204 -30 minecraft:dark_oak_fence[east=true] keep
execute if score #zs room matches 10 run setblock -27 204 -27 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 10 run setblock -26 204 -30 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 10 run setblock -26 204 -27 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 10 run setblock -25 204 -30 minecraft:dark_oak_fence[west=true,south=true] keep
execute if score #zs room matches 10 run setblock -25 204 -29 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 10 run setblock -25 204 -28 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 10 run setblock -25 204 -27 minecraft:dark_oak_fence[west=true,north=true] keep
execute if score #zs room matches 11 positioned -18 201 -26 run function rlk:room/prop/i_sakura_big
return 11
