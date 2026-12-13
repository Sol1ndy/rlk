# 구역 건설 (normal15_2, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -20 -60 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -20 -41 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -1 -41 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -19 -41 208 -2 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -19 -41 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 -40 -40 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -40 -22 209 -40 minecraft:stone
execute if score #zs room matches 3 run fill -39 201 -39 -22 208 -21 minecraft:air
execute if score #zs room matches 3 run fill -39 209 -39 -22 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 -1 -22 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 -20 -22 208 -2 minecraft:air
execute if score #zs room matches 4 run fill -40 209 -20 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -37 200 -16 -36 200 -14 minecraft:moss_block
execute if score #zs room matches 4 run fill -36 200 -32 -34 200 -30 minecraft:gravel
execute if score #zs room matches 4 run fill -34 200 -32 -31 200 -30 minecraft:gravel
execute if score #zs room matches 4 run fill -39 200 -34 -35 200 -32 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 209 -11 -60 210 -8 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 202 -12 -60 204 -8 minecraft:calcite
execute if score #zs room matches 4 run fill -47 210 -20 -47 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -51 210 -20 -49 210 -20 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 209 -20 -57 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -47 201 -1 -46 203 -1 minecraft:andesite
execute if score #zs room matches 4 run fill -52 202 -1 -51 202 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill -56 209 -1 -56 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -50 205 -1 -49 205 -1 minecraft:cobblestone
execute if score #zs room matches 4 run fill -43 206 -1 -41 207 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill -40 205 -35 -40 207 -33 minecraft:moss_block
execute if score #zs room matches 4 run fill -40 203 -31 -40 205 -30 minecraft:calcite
execute if score #zs room matches 4 run fill -40 201 -35 -40 210 -35 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -40 209 -32 -40 210 -27 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 207 -39 -21 207 -34 minecraft:andesite
execute if score #zs room matches 4 run fill -21 203 -24 -21 205 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill -21 206 -24 -21 206 -21 minecraft:tuff
execute if score #zs room matches 4 run fill -21 210 -29 -21 210 -26 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 201 -29 -21 210 -29 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -21 208 -26 -21 208 -22 minecraft:tuff
execute if score #zs room matches 4 run fill -32 209 -40 -29 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -27 209 -40 -24 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -36 210 -40 -31 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -28 201 -40 -28 210 -40 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -21 204 -13 -21 204 -10 minecraft:cobblestone
execute if score #zs room matches 4 run fill -21 210 -8 -21 210 -7 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 201 -6 -21 210 -6 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -21 209 -14 -21 210 -13 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 209 -19 -21 210 -15 minecraft:moss_block
execute if score #zs room matches 4 run fill -26 203 -1 -26 205 -1 minecraft:andesite
execute if score #zs room matches 4 run fill -35 202 -1 -31 205 -1 minecraft:tuff
execute if score #zs room matches 4 run fill -33 209 -1 -28 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -29 209 -1 -24 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -38 210 -1 -34 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -26 210 -1 -24 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -20 -41 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -1 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -19 -41 210 -2 minecraft:air
execute if score #zs room matches 4 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -40 -22 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -39 -22 210 -21 minecraft:air
execute if score #zs room matches 4 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 -20 -22 210 -2 minecraft:air
execute if score #zs room matches 4 run fill -39 201 -39 -34 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -30 -22 201 -30 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -29 -28 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 -29 -22 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 -28 -29 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -26 -27 201 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 -26 -23 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -25 -24 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 -24 -25 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -19 -55 201 -19 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 -18 -54 201 -18 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 -17 -54 201 -12 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 -12 -56 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -12 -35 201 -11 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -11 -57 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 -11 -55 201 -11 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -11 -37 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 -10 -49 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -10 -35 201 -4 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -9 -38 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -8 -38 201 -5 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -6 -37 201 -5 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -5 -36 201 -4 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -5 -32 201 -5 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -4 -34 201 -4 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -29 -23 201 -27 minecraft:dirt
execute if score #zs room matches 5 run fill -27 202 -29 -23 202 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -26 -24 201 -26 minecraft:dirt
execute if score #zs room matches 5 run fill -26 202 -26 -24 202 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -25 -28 201 -24 minecraft:dirt
execute if score #zs room matches 5 run fill -28 202 -25 -28 202 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -18 -57 201 -12 minecraft:dirt
execute if score #zs room matches 5 run fill -59 202 -18 -57 202 -12 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 -17 -56 201 -13 minecraft:dirt
execute if score #zs room matches 5 run fill -56 202 -17 -56 202 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 -11 -50 201 -11 minecraft:dirt
execute if score #zs room matches 5 run fill -50 202 -11 -50 202 -11 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -10 -36 201 -6 minecraft:dirt
execute if score #zs room matches 5 run fill -36 202 -10 -36 202 -6 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -9 -37 201 -7 minecraft:dirt
execute if score #zs room matches 5 run fill -37 202 -9 -37 202 -7 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -23 -28 201 -23 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -28 202 -23 -28 202 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 -11 -51 201 -11 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -51 202 -11 -51 202 -11 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -11 -49 201 -11 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -49 202 -11 -49 202 -11 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 -24 -29 202 -24 minecraft:dirt
execute if score #zs room matches 5 run fill -29 203 -24 -29 203 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 -16 -49 202 -13 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -51 203 -16 -49 203 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 -12 -52 202 -12 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -52 203 -12 -52 203 -12 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 -12 -48 202 -12 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -48 203 -12 -48 203 -12 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 -25 -29 202 -25 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -29 203 -25 -29 203 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 -23 -29 202 -23 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -29 203 -23 -29 203 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 -16 -52 202 -13 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -52 203 -16 -52 203 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 -16 -48 202 -13 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -48 203 -16 -48 203 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 -12 -49 202 -12 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -51 203 -12 -49 203 -12 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -24 -31 203 -23 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -33 204 -24 -31 204 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -26 -30 203 -25 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -36 204 -26 -30 204 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -24 -34 203 -23 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -36 204 -24 -34 204 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -24 -30 203 -23 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -30 204 -24 -30 204 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 -24 -22 207 -20 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -23 208 -24 -22 208 -20 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -18 -30 207 -17 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -31 208 -18 -30 208 -17 minecraft:podzol
execute if score #zs room matches 5 run fill -29 186 -40 -21 199 -32 minecraft:stone
execute if score #zs room matches 6 run fill -46 186 -7 -40 199 -1 minecraft:stone
execute if score #zs room matches 7 run fill -28 186 -39 -22 186 -33 minecraft:dirt
execute if score #zs room matches 7 run fill -28 187 -39 -22 188 -33 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 7 run fill -28 189 -39 -22 201 -33 minecraft:air
execute if score #zs room matches 7 run fill -45 186 -6 -41 186 -2 minecraft:dirt
execute if score #zs room matches 7 run fill -45 187 -6 -41 188 -2 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill -45 189 -6 -41 201 -2 minecraft:air
execute if score #zs room matches 8 positioned -55 201 -5 run function rlk:room/prop/i_shop
execute if score #zs room matches 8 positioned -34 201 -34 run function rlk:room/prop/i_house_c_r1
execute if score #zs room matches 8 positioned -40 201 -15 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 8 positioned -35 202 -10 run function rlk:room/prop/i_lantern
execute if score #zs room matches 8 positioned -40 201 -20 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 8 positioned -37 201 -22 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 8 positioned -26 201 -20 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 8 positioned -37 202 -37 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 8 positioned -29 201 -5 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 8 positioned -31 201 -31 run function rlk:room/prop/i_rock
execute if score #zs room matches 8 positioned -56 201 -7 run function rlk:room/prop/i_sakura
execute if score #zs room matches 8 positioned -48 201 -11 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 8 positioned -44 201 -10 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 8 positioned -26 203 -27 run function rlk:room/prop/i_rock
execute if score #zs room matches 8 positioned -56 203 -14 run function rlk:room/prop/i_lantern
execute if score #zs room matches 8 positioned -49 201 -7 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned -57 202 -19 run function rlk:room/prop/i_flower
execute if score #zs room matches 8 positioned -43 201 -3 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -31 201 -21 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned -53 201 -2 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned -24 201 -17 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -37 201 -3 run function rlk:room/prop/i_flower
execute if score #zs room matches 8 positioned -55 202 -15 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -48 201 -7 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -44 201 -7 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -36 201 -22 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -56 203 -14 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -43 201 -9 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned -39 202 -39 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned -39 201 -24 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -23 202 -26 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -25 201 -5 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -46 201 -12 run function rlk:room/prop/i_flower
execute if score #zs room matches 8 positioned -46 201 -2 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned -58 201 -4 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -33 201 -11 run function rlk:room/prop/i_flower
execute if score #zs room matches 8 positioned -46 201 -2 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned -31 201 -14 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -27 201 -38 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -27 203 -28 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -44 201 -8 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned -30 201 -34 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 run setblock -31 209 -18 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -30 209 -18 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -30 209 -17 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -23 209 -23 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -23 209 -22 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -23 209 -20 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -22 209 -24 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -52 204 -16 minecraft:dark_oak_fence[east=true,south=true] keep
execute if score #zs room matches 8 run setblock -52 204 -15 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 8 run setblock -52 204 -14 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 8 run setblock -52 204 -13 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 8 run setblock -52 204 -12 minecraft:dark_oak_fence[north=true] keep
execute if score #zs room matches 8 run setblock -51 204 -16 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 8 run setblock -50 204 -16 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 8 run setblock -49 204 -16 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 8 run setblock -48 204 -16 minecraft:dark_oak_fence[west=true,south=true] keep
execute if score #zs room matches 8 run setblock -48 204 -15 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 8 run setblock -48 204 -14 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 8 run setblock -48 204 -13 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 8 run setblock -48 204 -12 minecraft:dark_oak_fence[north=true] keep
execute if score #zs room matches 8 run setblock -36 205 -26 minecraft:dark_oak_fence[east=true,south=true] keep
execute if score #zs room matches 8 run setblock -36 205 -25 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 8 run setblock -36 205 -24 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 8 run setblock -36 205 -23 minecraft:dark_oak_fence[east=true,north=true] keep
execute if score #zs room matches 8 run setblock -35 205 -26 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 8 run setblock -35 205 -23 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 8 run setblock -34 205 -26 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 8 run setblock -34 205 -23 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 8 run setblock -33 205 -26 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 8 run setblock -33 205 -23 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 8 run setblock -32 205 -26 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 8 run setblock -32 205 -23 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 8 run setblock -31 205 -26 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 8 run setblock -31 205 -23 minecraft:dark_oak_fence[west=true] keep
execute if score #zs room matches 8 run setblock -30 205 -26 minecraft:dark_oak_fence[west=true] keep
execute if score #zs room matches 9 positioned -37 201 -17 run function rlk:room/prop/i_sakura_big
return 9
