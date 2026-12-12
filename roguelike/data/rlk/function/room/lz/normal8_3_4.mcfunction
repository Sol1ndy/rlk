# 구역 건설 (normal8_3, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 0 -40 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 0 -21 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 19 -21 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 1 -21 208 18 minecraft:air
execute if score #zs room matches 1 run fill -39 209 1 -21 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -20 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 2 run fill -20 201 1 -2 208 19 minecraft:air
execute if score #zs room matches 2 run fill -20 209 1 -2 209 19 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 20 -1 200 39 minecraft:podzol
execute if score #zs room matches 3 run fill -20 201 20 -20 209 39 minecraft:stone
execute if score #zs room matches 3 run fill -1 201 20 -1 209 39 minecraft:stone
execute if score #zs room matches 3 run fill -19 201 39 -2 209 39 minecraft:stone
execute if score #zs room matches 4 run fill -19 201 20 -2 208 38 minecraft:air
execute if score #zs room matches 4 run fill -19 209 20 -2 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -29 200 14 -27 200 17 minecraft:gravel
execute if score #zs room matches 4 run fill -19 200 29 -16 200 30 minecraft:moss_block
execute if score #zs room matches 4 run fill -9 200 34 -6 200 36 minecraft:packed_mud
execute if score #zs room matches 4 run fill -24 200 9 -20 200 11 minecraft:moss_block
execute if score #zs room matches 4 run fill -22 200 14 -21 200 15 minecraft:packed_mud
execute if score #zs room matches 4 run fill -13 200 36 -12 200 37 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 200 3 -18 200 5 minecraft:gravel
execute if score #zs room matches 4 run fill -40 210 13 -40 210 15 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 206 13 -40 208 15 minecraft:moss_block
execute if score #zs room matches 4 run fill -40 202 10 -40 202 12 minecraft:andesite
execute if score #zs room matches 4 run fill -40 208 12 -40 210 15 minecraft:andesite
execute if score #zs room matches 4 run fill -26 210 0 -22 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -26 209 0 -22 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -33 206 0 -32 207 0 minecraft:andesite
execute if score #zs room matches 4 run fill -30 210 0 -25 210 0 minecraft:andesite
execute if score #zs room matches 4 run fill -32 201 19 -32 210 19 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -25 203 19 -23 203 19 minecraft:moss_block
execute if score #zs room matches 4 run fill -38 209 19 -34 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -30 209 19 -26 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -36 201 19 -36 210 19 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -1 201 8 -1 202 8 minecraft:tuff
execute if score #zs room matches 4 run fill -1 202 1 -1 202 5 minecraft:moss_block
execute if score #zs room matches 4 run fill -1 209 7 -1 210 11 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -8 201 0 -8 202 0 minecraft:andesite
execute if score #zs room matches 4 run fill -6 205 0 -1 206 0 minecraft:calcite
execute if score #zs room matches 4 run fill -5 208 0 -3 210 0 minecraft:moss_block
execute if score #zs room matches 4 run fill -12 209 0 -7 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -6 210 0 -1 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 201 34 -20 210 34 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -20 209 21 -20 210 25 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 201 25 -20 210 25 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -1 208 20 -1 208 24 minecraft:calcite
execute if score #zs room matches 4 run fill -1 209 20 -1 210 24 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -14 209 39 -9 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -13 209 39 -11 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -12 201 39 -12 210 39 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -7 209 39 -3 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -19 202 39 -14 204 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill -17 201 39 -13 203 39 minecraft:andesite
execute if score #zs room matches 4 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 0 -21 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 19 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 1 -21 210 18 minecraft:air
execute if score #zs room matches 4 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 1 -2 210 19 minecraft:air
execute if score #zs room matches 4 run fill -20 210 20 -20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 20 -1 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 39 -2 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 20 -2 210 38 minecraft:air
execute if score #zs room matches 4 run fill -39 201 1 -33 201 2 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 1 -13 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 1 -6 201 3 minecraft:podzol
execute if score #zs room matches 4 run fill -32 201 2 -31 201 3 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 3 -33 201 4 minecraft:podzol
execute if score #zs room matches 4 run fill -31 201 4 -31 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 4 -7 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 5 -35 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 5 -8 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 6 -36 201 6 minecraft:podzol
execute if score #zs room matches 4 run fill -30 201 8 -26 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill -38 201 9 -36 201 9 minecraft:podzol
execute if score #zs room matches 4 run fill -28 201 9 -26 201 9 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 10 -27 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 16 -12 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 17 -10 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 18 -13 201 21 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 18 -9 201 22 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 19 -10 201 19 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 20 -8 201 22 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 22 -14 201 22 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 23 -15 201 23 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 23 -13 201 34 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 24 -14 201 34 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 26 -11 201 34 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 30 -9 201 31 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 1 -8 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill -12 202 1 -8 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill -32 201 4 -32 201 9 minecraft:dirt
execute if score #zs room matches 4 run fill -32 202 4 -32 202 9 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 5 -33 201 9 minecraft:dirt
execute if score #zs room matches 4 run fill -34 202 5 -33 202 9 minecraft:podzol
execute if score #zs room matches 4 run fill -35 201 6 -35 201 6 minecraft:dirt
execute if score #zs room matches 4 run fill -35 202 6 -35 202 6 minecraft:podzol
execute if score #zs room matches 4 run fill -31 201 8 -31 201 9 minecraft:dirt
execute if score #zs room matches 4 run fill -31 202 8 -31 202 9 minecraft:podzol
execute if score #zs room matches 4 run fill -35 201 9 -35 201 9 minecraft:dirt
execute if score #zs room matches 4 run fill -35 202 9 -35 202 9 minecraft:podzol
execute if score #zs room matches 4 run fill -30 201 9 -29 201 9 minecraft:dirt
execute if score #zs room matches 4 run fill -30 202 9 -29 202 9 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 18 -12 201 25 minecraft:dirt
execute if score #zs room matches 4 run fill -12 202 18 -12 202 25 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 19 -11 201 22 minecraft:dirt
execute if score #zs room matches 4 run fill -11 202 19 -11 202 22 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 20 -10 201 22 minecraft:dirt
execute if score #zs room matches 4 run fill -10 202 20 -10 202 22 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 22 -13 201 22 minecraft:dirt
execute if score #zs room matches 4 run fill -13 202 22 -13 202 22 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 23 -14 201 23 minecraft:dirt
execute if score #zs room matches 4 run fill -14 202 23 -14 202 23 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 23 -11 202 24 minecraft:dirt
execute if score #zs room matches 4 run fill -11 203 23 -11 203 24 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 25 -11 202 25 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -11 203 25 -11 203 25 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 23 -10 203 25 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -10 204 23 -10 204 25 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 23 -5 203 25 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -6 204 23 -5 204 25 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 28 -5 203 29 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -6 204 28 -5 204 29 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 23 -7 203 29 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -9 204 23 -7 204 29 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 26 -10 203 29 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -10 204 26 -10 204 29 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 26 -5 203 27 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -6 204 26 -5 204 27 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 7 -35 207 7 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -36 208 7 -35 208 7 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 28 -2 207 28 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -2 208 28 -2 208 28 minecraft:podzol
execute if score #zs room matches 4 run fill -39 201 3 -37 207 8 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -39 208 3 -37 208 8 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 8 -35 207 8 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -36 208 8 -35 208 8 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 26 -2 207 27 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -2 208 26 -2 208 27 minecraft:podzol
execute if score #zs room matches 4 run fill -19 186 0 -15 199 12 minecraft:stone
execute if score #zs room matches 4 run fill -40 186 12 -35 199 16 minecraft:stone
execute if score #zs room matches 4 run fill -33 186 12 -27 199 16 minecraft:stone
execute if score #zs room matches 5 run fill -25 186 12 -20 199 16 minecraft:stone
execute if score #zs room matches 6 run fill -19 186 14 -15 199 20 minecraft:stone
execute if score #zs room matches 7 run fill -18 186 1 -16 186 11 minecraft:dirt
execute if score #zs room matches 8 run fill -18 187 1 -16 188 11 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill -18 189 1 -16 201 11 minecraft:air
execute if score #zs room matches 8 run fill -39 186 13 -36 186 15 minecraft:dirt
execute if score #zs room matches 8 run fill -39 187 13 -36 188 15 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill -39 189 13 -36 201 15 minecraft:air
execute if score #zs room matches 8 run fill -32 186 13 -28 186 15 minecraft:dirt
execute if score #zs room matches 8 run fill -32 187 13 -28 188 15 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill -32 189 13 -28 201 15 minecraft:air
execute if score #zs room matches 9 run fill -24 186 13 -21 186 15 minecraft:dirt
execute if score #zs room matches 9 run fill -24 187 13 -21 188 15 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill -24 189 13 -21 201 15 minecraft:air
execute if score #zs room matches 9 run fill -18 186 15 -16 186 19 minecraft:dirt
execute if score #zs room matches 9 run fill -18 187 15 -16 188 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill -18 189 15 -16 201 19 minecraft:air
execute if score #zs room matches 9 positioned -6 201 35 run function rlk:room/prop/i_shop
execute if score #zs room matches 9 positioned -16 201 38 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 9 positioned -31 201 1 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned -11 202 26 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 9 positioned -19 201 6 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned -31 202 5 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned -12 202 32 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned -33 201 11 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned -8 205 23 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 9 positioned -36 201 16 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 9 positioned -5 201 16 run function rlk:room/prop/i_sakura
execute if score #zs room matches 9 positioned -37 201 12 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned -2 201 18 run function rlk:room/prop/i_wall_z
execute if score #zs room matches 9 positioned -10 201 35 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 9 positioned -30 203 9 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned -27 201 6 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned -17 201 20 run function rlk:room/prop/i_rock
execute if score #zs room matches 9 positioned -25 201 13 run function rlk:room/prop/i_wall_z
execute if score #zs room matches 9 positioned -26 201 4 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -4 201 23 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -23 201 4 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -25 201 12 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -14 201 12 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -34 202 10 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -14 201 38 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -20 201 3 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned -18 201 38 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -20 201 7 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -7 201 15 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -7 201 38 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -16 201 29 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned -10 201 33 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -11 203 1 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -12 201 14 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -15 201 38 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -11 201 8 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -18 201 2 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned -4 201 17 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -13 202 27 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -20 201 12 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned -13 201 10 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -24 201 11 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned -9 201 32 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -11 201 15 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned -20 201 9 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 run setblock -39 209 3 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -39 209 6 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -39 209 7 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -39 209 8 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -38 209 3 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -38 209 8 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -37 209 5 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -36 209 7 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -36 209 8 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -35 209 8 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -2 209 26 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -2 209 27 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -10 205 26 minecraft:dark_oak_fence[south=true] keep
execute if score #zs room matches 9 run setblock -10 205 27 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 9 run setblock -10 205 28 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 9 run setblock -10 205 29 minecraft:dark_oak_fence[east=true,north=true] keep
execute if score #zs room matches 9 run setblock -9 205 23 minecraft:dark_oak_fence[] keep
execute if score #zs room matches 9 run setblock -9 205 29 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 9 run setblock -8 205 29 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 9 run setblock -7 205 23 minecraft:dark_oak_fence[east=true] keep
execute if score #zs room matches 9 run setblock -7 205 29 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 9 run setblock -6 205 23 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 9 run setblock -6 205 29 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 9 run setblock -5 205 23 minecraft:dark_oak_fence[west=true,south=true] keep
execute if score #zs room matches 9 run setblock -5 205 24 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 9 run setblock -5 205 25 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 9 run setblock -5 205 26 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 9 run setblock -5 205 27 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 9 run setblock -5 205 28 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 9 run setblock -5 205 29 minecraft:dark_oak_fence[west=true,north=true] keep
return 10
