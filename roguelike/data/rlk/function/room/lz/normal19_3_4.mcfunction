# 구역 건설 (normal19_3, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -40 -41 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -40 -60 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -40 -41 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -39 -41 208 -21 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -39 -41 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 -20 -41 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill -60 201 -20 -60 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -41 201 -20 -41 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -1 -42 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -20 -42 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -59 209 -20 -42 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 -60 -21 200 -41 minecraft:podzol
execute if score #zs room matches 3 run fill -40 201 -60 -40 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill -21 201 -60 -21 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill -39 201 -60 -22 209 -60 minecraft:stone
execute if score #zs room matches 4 run fill -39 201 -59 -22 208 -41 minecraft:air
execute if score #zs room matches 4 run fill -39 209 -59 -22 209 -41 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 4 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 5 run fill -40 201 -21 -22 209 -21 minecraft:stone
execute if score #zs room matches 5 run fill -40 201 -40 -22 208 -22 minecraft:air
execute if score #zs room matches 5 run fill -40 209 -40 -22 209 -22 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -33 200 -26 -32 200 -24 minecraft:packed_mud
execute if score #zs room matches 5 run fill -47 200 -37 -45 200 -35 minecraft:packed_mud
execute if score #zs room matches 5 run fill -29 200 -55 -25 200 -54 minecraft:moss_block
execute if score #zs room matches 5 run fill -48 200 -38 -47 200 -37 minecraft:gravel
execute if score #zs room matches 5 run fill -57 200 -10 -55 200 -9 minecraft:packed_mud
execute if score #zs room matches 5 run fill -24 200 -39 -22 200 -38 minecraft:moss_block
execute if score #zs room matches 5 run fill -35 200 -30 -34 200 -29 minecraft:moss_block
execute if score #zs room matches 5 run fill -59 200 -8 -58 200 -7 minecraft:packed_mud
execute if score #zs room matches 5 run fill -36 200 -25 -34 200 -24 minecraft:packed_mud
execute if score #zs room matches 5 run fill -60 209 -40 -60 210 -38 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 205 -33 -60 206 -28 minecraft:tuff
execute if score #zs room matches 5 run fill -60 210 -36 -60 210 -33 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -57 210 -40 -53 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -52 206 -40 -48 206 -40 minecraft:cobblestone
execute if score #zs room matches 5 run fill -60 209 -40 -56 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -47 209 -40 -43 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -55 201 -40 -52 204 -40 minecraft:andesite
execute if score #zs room matches 5 run fill -51 201 -40 -51 210 -40 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -60 207 -13 -60 207 -10 minecraft:tuff
execute if score #zs room matches 5 run fill -60 210 -11 -60 210 -11 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 209 -6 -60 210 -6 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -41 209 -11 -41 210 -9 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -41 209 -14 -41 210 -10 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -41 202 -17 -41 205 -13 minecraft:andesite
execute if score #zs room matches 5 run fill -41 208 -8 -41 210 -8 minecraft:calcite
execute if score #zs room matches 5 run fill -41 201 -14 -41 210 -14 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -41 206 -9 -41 209 -5 minecraft:moss_block
execute if score #zs room matches 5 run fill -45 205 -1 -44 207 -1 minecraft:andesite
execute if score #zs room matches 5 run fill -52 206 -1 -47 206 -1 minecraft:andesite
execute if score #zs room matches 5 run fill -50 207 -1 -49 208 -1 minecraft:andesite
execute if score #zs room matches 5 run fill -52 209 -1 -48 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -46 209 -1 -43 210 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 205 -48 -40 206 -44 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 209 -55 -40 209 -52 minecraft:calcite
execute if score #zs room matches 5 run fill -40 209 -47 -40 210 -46 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 210 -45 -40 210 -45 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 209 -49 -40 210 -44 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 201 -58 -40 210 -58 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -21 209 -56 -21 210 -55 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 202 -46 -21 203 -41 minecraft:calcite
execute if score #zs room matches 5 run fill -21 209 -59 -21 209 -54 minecraft:calcite
execute if score #zs room matches 5 run fill -21 210 -54 -21 210 -50 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 209 -60 -21 210 -60 minecraft:cobblestone
execute if score #zs room matches 5 run fill -22 204 -60 -22 206 -60 minecraft:andesite
execute if score #zs room matches 5 run fill -36 203 -60 -32 206 -60 minecraft:cobblestone
execute if score #zs room matches 5 run fill -24 202 -60 -24 203 -60 minecraft:tuff
execute if score #zs room matches 5 run fill -26 209 -60 -21 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -28 209 -60 -24 210 -60 minecraft:andesite
execute if score #zs room matches 5 run fill -21 209 -39 -21 210 -37 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 209 -27 -21 210 -25 minecraft:calcite
execute if score #zs room matches 5 run fill -21 210 -40 -21 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 206 -29 -21 209 -25 minecraft:moss_block
execute if score #zs room matches 6 run fill -21 204 -39 -21 204 -38 minecraft:calcite
execute if score #zs room matches 6 run fill -27 208 -21 -26 210 -21 minecraft:tuff
execute if score #zs room matches 6 run fill -31 207 -21 -29 210 -21 minecraft:cobblestone
execute if score #zs room matches 6 run fill -26 209 -21 -26 209 -21 minecraft:tuff
execute if score #zs room matches 6 run fill -33 201 -21 -30 204 -21 minecraft:cobblestone
execute if score #zs room matches 6 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -59 210 -40 -41 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -59 210 -39 -41 210 -21 minecraft:air
execute if score #zs room matches 6 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -41 210 -20 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -59 210 -1 -42 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -59 210 -20 -42 210 -2 minecraft:air
execute if score #zs room matches 6 run fill -40 210 -60 -40 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -21 210 -60 -21 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -39 210 -60 -22 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -39 210 -59 -22 210 -41 minecraft:air
execute if score #zs room matches 6 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -40 210 -21 -22 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -40 210 -40 -22 210 -22 minecraft:air
execute if score #zs room matches 6 run fill -39 201 -59 -36 201 -58 minecraft:podzol
execute if score #zs room matches 6 run fill -37 201 -57 -36 201 -54 minecraft:podzol
execute if score #zs room matches 6 run fill -38 201 -54 -38 201 -54 minecraft:podzol
execute if score #zs room matches 6 run fill -32 201 -43 -28 201 -43 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 -42 -31 201 -42 minecraft:podzol
execute if score #zs room matches 6 run fill -29 201 -42 -27 201 -42 minecraft:podzol
execute if score #zs room matches 6 run fill -34 201 -41 -33 201 -40 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 -41 -26 201 -40 minecraft:podzol
execute if score #zs room matches 6 run fill -34 201 -39 -34 201 -37 minecraft:podzol
execute if score #zs room matches 6 run fill -26 201 -39 -26 201 -37 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 -38 -33 201 -36 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 -38 -27 201 -36 minecraft:podzol
execute if score #zs room matches 6 run fill -32 201 -36 -31 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -28 201 -36 -28 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -44 201 -35 -44 201 -34 minecraft:podzol
execute if score #zs room matches 6 run fill -30 201 -35 -29 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -45 201 -34 -45 201 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -43 201 -34 -42 201 -34 minecraft:podzol
execute if score #zs room matches 6 run fill -42 201 -33 -41 201 -33 minecraft:podzol
execute if score #zs room matches 6 run fill -41 201 -32 -41 201 -28 minecraft:podzol
execute if score #zs room matches 6 run fill -44 201 -27 -44 201 -26 minecraft:podzol
execute if score #zs room matches 6 run fill -40 201 -27 -39 201 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -26 201 -27 -24 201 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -43 201 -26 -40 201 -26 minecraft:podzol
execute if score #zs room matches 6 run fill -43 201 -25 -41 201 -25 minecraft:podzol
execute if score #zs room matches 6 run fill -44 201 -20 -42 201 -8 minecraft:podzol
execute if score #zs room matches 6 run fill -46 201 -19 -45 201 -9 minecraft:podzol
execute if score #zs room matches 6 run fill -47 201 -18 -47 201 -10 minecraft:podzol
execute if score #zs room matches 6 run fill -48 201 -17 -48 201 -11 minecraft:podzol
execute if score #zs room matches 6 run fill -30 201 -42 -30 201 -38 minecraft:dirt
execute if score #zs room matches 6 run fill -30 202 -42 -30 202 -38 minecraft:podzol
execute if score #zs room matches 6 run fill -32 201 -41 -31 201 -37 minecraft:dirt
execute if score #zs room matches 6 run fill -32 202 -41 -31 202 -37 minecraft:podzol
execute if score #zs room matches 6 run fill -29 201 -41 -28 201 -38 minecraft:dirt
execute if score #zs room matches 6 run fill -29 202 -41 -28 202 -38 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 -39 -33 201 -39 minecraft:dirt
execute if score #zs room matches 6 run fill -33 202 -39 -33 202 -39 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 -39 -27 201 -39 minecraft:dirt
execute if score #zs room matches 6 run fill -27 202 -39 -27 202 -39 minecraft:podzol
execute if score #zs room matches 6 run fill -28 201 -37 -28 201 -37 minecraft:dirt
execute if score #zs room matches 6 run fill -28 202 -37 -28 202 -37 minecraft:podzol
execute if score #zs room matches 6 run fill -44 201 -33 -43 201 -28 minecraft:dirt
execute if score #zs room matches 6 run fill -44 202 -33 -43 202 -28 minecraft:podzol
execute if score #zs room matches 6 run fill -42 201 -32 -42 201 -27 minecraft:dirt
execute if score #zs room matches 6 run fill -42 202 -32 -42 202 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -25 201 -28 -25 201 -28 minecraft:dirt
execute if score #zs room matches 6 run fill -25 202 -28 -25 202 -28 minecraft:podzol
execute if score #zs room matches 6 run fill -43 201 -27 -43 201 -27 minecraft:dirt
execute if score #zs room matches 6 run fill -43 202 -27 -43 202 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -41 201 -27 -41 201 -27 minecraft:dirt
execute if score #zs room matches 6 run fill -41 202 -27 -41 202 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -26 201 -28 -26 201 -28 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -26 202 -28 -26 202 -28 minecraft:podzol
execute if score #zs room matches 6 run fill -24 201 -28 -24 201 -28 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -24 202 -28 -24 202 -28 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 -33 -22 202 -33 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -27 203 -33 -22 203 -33 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 -32 -22 202 -29 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -27 203 -32 -22 203 -29 minecraft:podzol
execute if score #zs room matches 6 run fill -48 201 -2 -46 205 -2 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -48 206 -2 -46 206 -2 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 -28 -58 206 -23 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -59 207 -28 -58 207 -23 minecraft:podzol
execute if score #zs room matches 6 run fill -39 201 -57 -38 207 -57 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -39 208 -57 -38 208 -57 minecraft:podzol
execute if score #zs room matches 6 run fill -39 201 -56 -38 207 -55 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -39 208 -56 -38 208 -55 minecraft:podzol
execute if score #zs room matches 6 run fill -30 201 -37 -29 207 -36 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -30 208 -37 -29 208 -36 minecraft:podzol
execute if score #zs room matches 6 run fill -40 186 -51 -30 199 -46 minecraft:stone
execute if score #zs room matches 7 run fill -54 186 -21 -50 199 -11 minecraft:stone
execute if score #zs room matches 8 run fill -39 186 -50 -31 186 -47 minecraft:dirt
execute if score #zs room matches 8 run fill -39 187 -50 -31 188 -47 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill -39 189 -50 -31 201 -47 minecraft:air
execute if score #zs room matches 8 run fill -53 186 -20 -51 186 -12 minecraft:dirt
execute if score #zs room matches 8 run fill -53 187 -20 -51 188 -12 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill -53 189 -20 -51 201 -12 minecraft:air
execute if score #zs room matches 9 positioned -28 201 -54 run function rlk:room/prop/i_house_c_r2
execute if score #zs room matches 9 positioned -36 202 -54 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned -36 201 -29 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 9 positioned -55 201 -2 run function rlk:room/prop/i_pillar
execute if score #zs room matches 9 positioned -24 201 -34 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned -36 201 -38 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 9 positioned -34 201 -32 run function rlk:room/prop/i_torii_x
execute if score #zs room matches 9 positioned -26 201 -52 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 9 positioned -59 201 -7 run function rlk:room/prop/i_rock
execute if score #zs room matches 9 positioned -44 201 -23 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned -56 201 -31 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned -27 201 -47 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 9 positioned -51 201 -24 run function rlk:room/prop/i_torii_x
execute if score #zs room matches 9 positioned -54 201 -15 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned -29 201 -28 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 9 positioned -22 201 -26 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned -57 201 -16 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned -53 201 -8 run function rlk:room/prop/i_torii_x
execute if score #zs room matches 9 positioned -44 203 -29 run function rlk:room/prop/i_rock
execute if score #zs room matches 9 positioned -48 201 -21 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned -57 201 -35 run function rlk:room/prop/i_sakura
execute if score #zs room matches 9 positioned -39 201 -33 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned -29 201 -31 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned -29 201 -24 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -50 201 -6 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -23 201 -40 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -28 203 -41 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned -32 201 -51 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -27 201 -54 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -28 201 -27 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -47 201 -21 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -26 201 -52 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -28 201 -55 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -57 201 -12 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -46 201 -26 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -44 201 -23 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned -26 201 -49 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned -32 203 -41 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned -39 201 -52 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -45 202 -14 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -54 201 -37 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -42 202 -9 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned -39 201 -46 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -55 201 -29 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned -38 201 -42 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -53 201 -3 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned -28 201 -52 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -58 201 -10 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -55 201 -13 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -46 201 -21 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -32 201 -46 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -37 201 -28 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -43 203 -31 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -38 202 -59 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -47 202 -17 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 run setblock -59 208 -28 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -59 208 -27 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -59 208 -26 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -59 208 -25 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -59 208 -23 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -58 208 -27 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -58 208 -25 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -58 208 -24 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -58 208 -23 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -48 207 -2 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -47 207 -2 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -46 207 -2 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -39 209 -57 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -39 209 -56 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -39 209 -55 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -38 209 -57 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -30 209 -37 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -29 209 -37 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -29 209 -36 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -27 204 -33 minecraft:dark_oak_fence[east=true,south=true] keep
execute if score #zs room matches 9 run setblock -27 204 -32 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 9 run setblock -27 204 -31 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 9 run setblock -27 204 -30 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 9 run setblock -27 204 -29 minecraft:dark_oak_fence[north=true] keep
execute if score #zs room matches 9 run setblock -26 204 -33 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 9 run setblock -25 204 -33 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 9 run setblock -24 204 -33 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 9 run setblock -23 204 -33 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 9 run setblock -23 204 -29 minecraft:dark_oak_fence[east=true] keep
execute if score #zs room matches 9 run setblock -22 204 -33 minecraft:dark_oak_fence[west=true] keep
execute if score #zs room matches 9 run setblock -22 204 -29 minecraft:dark_oak_fence[west=true] keep
return 10
