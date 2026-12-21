# 구역 건설 (normal26_2, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -20 -40 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -20 -21 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -1 -21 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -19 -21 208 -2 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -19 -21 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -20 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 2 run fill -20 201 -19 -2 208 -1 minecraft:air
execute if score #zs room matches 2 run fill -20 209 -19 -2 209 -1 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 4 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 4 run fill -19 201 0 -2 208 18 minecraft:air
execute if score #zs room matches 4 run fill -19 209 0 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -36 200 -18 -33 200 -17 minecraft:moss_block
execute if score #zs room matches 4 run fill -17 200 -15 -14 200 -14 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -5 200 -10 -2 200 -9 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -24 200 -18 -21 200 -16 minecraft:moss_block
execute if score #zs room matches 4 run fill -37 200 -17 -34 200 -14 minecraft:packed_mud
execute if score #zs room matches 4 run fill -20 200 -11 -16 200 -9 minecraft:gravel
execute if score #zs room matches 4 run fill -28 200 -17 -26 200 -15 minecraft:moss_block
execute if score #zs room matches 4 run fill -30 200 -8 -29 200 -6 minecraft:moss_block
execute if score #zs room matches 4 run fill -9 200 6 -8 200 7 minecraft:packed_mud
execute if score #zs room matches 4 run fill -19 200 -15 -17 200 -14 minecraft:moss_block
execute if score #zs room matches 4 run fill -40 210 -19 -40 210 -15 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 201 -5 -40 203 -3 minecraft:calcite
execute if score #zs room matches 4 run fill -40 210 -6 -40 210 -3 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 208 -18 -40 210 -14 minecraft:tuff
execute if score #zs room matches 4 run fill -38 201 -20 -38 210 -20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -39 203 -20 -37 203 -20 minecraft:calcite
execute if score #zs room matches 4 run fill -26 210 -20 -25 210 -20 minecraft:cobblestone
execute if score #zs room matches 4 run fill -31 207 -20 -29 208 -20 minecraft:cobblestone
execute if score #zs room matches 4 run fill -27 209 -20 -22 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -36 203 -1 -32 204 -1 minecraft:tuff
execute if score #zs room matches 4 run fill -37 207 -1 -32 208 -1 minecraft:andesite
execute if score #zs room matches 4 run fill -24 206 -1 -24 207 -1 minecraft:andesite
execute if score #zs room matches 4 run fill -26 201 -1 -26 210 -1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -40 206 -1 -40 209 -1 minecraft:tuff
execute if score #zs room matches 4 run fill -1 205 -13 -1 205 -8 minecraft:cobblestone
execute if score #zs room matches 4 run fill -1 209 -19 -1 210 -17 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 210 -18 -1 210 -15 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 205 -6 -1 207 -5 minecraft:andesite
execute if score #zs room matches 4 run fill -1 207 -11 -1 209 -10 minecraft:andesite
execute if score #zs room matches 4 run fill -6 210 -20 -5 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -19 201 -20 -19 210 -20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -6 209 -20 -3 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -18 204 -20 -13 207 -20 minecraft:moss_block
execute if score #zs room matches 4 run fill -8 210 -20 -4 210 -20 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 210 8 -20 210 12 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 206 3 -20 208 4 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 202 15 -20 203 17 minecraft:andesite
execute if score #zs room matches 4 run fill -20 210 5 -20 210 6 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 209 17 -1 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 201 5 -1 210 5 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -1 208 7 -1 210 8 minecraft:cobblestone
execute if score #zs room matches 4 run fill -7 209 19 -5 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -18 210 19 -14 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -16 208 19 -12 210 19 minecraft:andesite
execute if score #zs room matches 4 run fill -12 205 19 -11 205 19 minecraft:andesite
execute if score #zs room matches 4 run fill -7 201 19 -7 210 19 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -3 204 19 -3 207 19 minecraft:moss_block
execute if score #zs room matches 4 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -20 -21 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -1 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -19 -21 210 -2 minecraft:air
execute if score #zs room matches 4 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 -19 -2 210 -1 minecraft:air
execute if score #zs room matches 4 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 0 -2 210 18 minecraft:air
execute if score #zs room matches 4 run fill -28 201 -14 -24 201 -14 minecraft:podzol
execute if score #zs room matches 4 run fill -29 201 -13 -28 201 -13 minecraft:podzol
execute if score #zs room matches 4 run fill -24 201 -13 -23 201 -13 minecraft:podzol
execute if score #zs room matches 4 run fill -29 201 -12 -29 201 -9 minecraft:podzol
execute if score #zs room matches 4 run fill -23 201 -12 -23 201 -9 minecraft:podzol
execute if score #zs room matches 4 run fill -28 201 -9 -24 201 -9 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 -5 -7 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 -4 -13 201 3 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 -4 -4 201 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -3 -7 201 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 -2 -10 201 3 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 1 -12 201 4 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 2 -14 201 3 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 2 -11 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 3 -18 201 4 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 4 -19 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 5 -10 201 9 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 12 -10 201 16 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 13 -17 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 15 -14 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 16 -15 201 16 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 16 -11 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 17 -12 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 18 -12 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -27 201 -13 -25 201 -10 minecraft:dirt
execute if score #zs room matches 4 run fill -27 202 -13 -25 202 -10 minecraft:podzol
execute if score #zs room matches 4 run fill -28 201 -12 -28 201 -10 minecraft:dirt
execute if score #zs room matches 4 run fill -28 202 -12 -28 202 -10 minecraft:podzol
execute if score #zs room matches 4 run fill -24 201 -12 -24 201 -10 minecraft:dirt
execute if score #zs room matches 4 run fill -24 202 -12 -24 202 -10 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -4 -7 201 -4 minecraft:dirt
execute if score #zs room matches 4 run fill -12 202 -4 -7 202 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -3 -10 201 -3 minecraft:dirt
execute if score #zs room matches 4 run fill -12 202 -3 -10 202 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -2 -11 201 0 minecraft:dirt
execute if score #zs room matches 4 run fill -12 202 -2 -11 202 0 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 1 -11 201 1 minecraft:dirt
execute if score #zs room matches 4 run fill -11 202 1 -11 202 1 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 4 -13 201 8 minecraft:dirt
execute if score #zs room matches 4 run fill -17 202 4 -13 202 8 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 5 -18 201 8 minecraft:dirt
execute if score #zs room matches 4 run fill -18 202 5 -18 202 8 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 5 -12 201 8 minecraft:dirt
execute if score #zs room matches 4 run fill -12 202 5 -12 202 8 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 13 -11 201 15 minecraft:dirt
execute if score #zs room matches 4 run fill -13 202 13 -11 202 15 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 14 -14 201 14 minecraft:dirt
execute if score #zs room matches 4 run fill -16 202 14 -14 202 14 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 16 -12 201 16 minecraft:dirt
execute if score #zs room matches 4 run fill -14 202 16 -12 202 16 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 13 -14 202 13 minecraft:dirt
execute if score #zs room matches 4 run fill -15 203 13 -14 203 13 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 13 -16 202 13 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -16 203 13 -16 203 13 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 9 -16 203 9 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -18 204 9 -16 204 9 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 9 -12 203 11 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -12 204 9 -12 204 11 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 10 -13 203 11 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -15 204 10 -13 204 11 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 9 -19 203 12 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -19 204 9 -19 204 12 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 9 -13 203 9 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -15 204 9 -13 204 9 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 10 -16 203 12 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -18 204 10 -16 204 12 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 12 -12 203 12 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -15 204 12 -12 204 12 minecraft:podzol
execute if score #zs room matches 4 run fill -19 186 -20 -15 199 -14 minecraft:stone
execute if score #zs room matches 4 run fill -19 186 -12 -15 199 -7 minecraft:stone
execute if score #zs room matches 5 run fill -28 186 -7 -20 199 -1 minecraft:stone
execute if score #zs room matches 6 run fill -19 186 -5 -15 199 0 minecraft:stone
execute if score #zs room matches 7 run fill -8 186 -1 -4 199 5 minecraft:stone
execute if score #zs room matches 8 run fill -8 186 7 -4 199 13 minecraft:stone
execute if score #zs room matches 8 run fill -8 186 15 -4 199 19 minecraft:stone
execute if score #zs room matches 8 run fill -18 186 -19 -16 186 -15 minecraft:dirt
execute if score #zs room matches 8 run fill -18 187 -19 -16 188 -15 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill -18 189 -19 -16 201 -15 minecraft:air
execute if score #zs room matches 9 run fill -18 186 -11 -16 186 -8 minecraft:dirt
execute if score #zs room matches 9 run fill -18 187 -11 -16 188 -8 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill -18 189 -11 -16 201 -8 minecraft:air
execute if score #zs room matches 9 run fill -27 186 -6 -21 186 -2 minecraft:dirt
execute if score #zs room matches 9 run fill -27 187 -6 -21 188 -2 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill -27 189 -6 -21 201 -2 minecraft:air
execute if score #zs room matches 9 run fill -18 186 -4 -16 186 -1 minecraft:dirt
execute if score #zs room matches 9 run fill -18 187 -4 -16 188 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill -18 189 -4 -16 201 -1 minecraft:air
execute if score #zs room matches 9 run fill -7 186 0 -5 186 4 minecraft:dirt
execute if score #zs room matches 9 run fill -7 187 0 -5 188 4 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill -7 189 0 -5 201 4 minecraft:air
execute if score #zs room matches 10 run fill -7 186 8 -5 186 12 minecraft:dirt
execute if score #zs room matches 10 run fill -7 187 8 -5 188 12 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 10 run fill -7 189 8 -5 201 12 minecraft:air
execute if score #zs room matches 10 run fill -7 186 16 -5 186 18 minecraft:dirt
execute if score #zs room matches 10 run fill -7 187 16 -5 188 18 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 10 run fill -7 189 16 -5 201 18 minecraft:air
execute if score #zs room matches 10 positioned -35 201 -6 run function rlk:room/prop/i_house_a
execute if score #zs room matches 10 positioned -24 201 -19 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 10 positioned -15 203 8 run function rlk:room/prop/i_wall_x
execute if score #zs room matches 10 positioned -22 201 -10 run function rlk:room/prop/i_rock
execute if score #zs room matches 10 positioned -2 201 4 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 10 positioned -10 201 -15 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned -24 201 -7 run function rlk:room/prop/i_torii_x
execute if score #zs room matches 10 positioned -8 201 -16 run function rlk:room/prop/i_pillar
execute if score #zs room matches 10 positioned -33 201 -13 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned -12 202 4 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned -8 201 6 run function rlk:room/prop/i_torii_z
execute if score #zs room matches 10 positioned -8 201 -19 run function rlk:room/prop/i_wall_x
execute if score #zs room matches 10 positioned -16 201 -14 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 10 positioned -25 203 -12 run function rlk:room/prop/i_rock
execute if score #zs room matches 10 positioned -9 201 17 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -14 201 -3 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -7 202 -3 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -15 201 -9 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -16 203 7 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -29 202 -12 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -8 202 -5 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -11 202 7 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -5 201 14 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -31 201 -11 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -34 201 -7 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -36 201 -19 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -39 201 -18 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -21 201 -12 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -20 201 -16 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -4 201 -17 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -23 201 -5 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -19 201 -2 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -10 201 -10 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -15 201 1 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -5 201 -2 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -4 201 9 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -30 201 -7 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -14 201 -2 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -16 201 -11 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -9 201 -15 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -5 201 -1 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -13 201 -7 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 run setblock -19 205 9 minecraft:dark_oak_fence[east=true] keep
execute if score #zs room matches 10 run setblock -19 205 12 minecraft:dark_oak_fence[east=true] keep
execute if score #zs room matches 10 run setblock -18 205 9 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 10 run setblock -18 205 12 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 10 run setblock -17 205 9 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 10 run setblock -17 205 12 minecraft:dark_oak_fence[west=true] keep
execute if score #zs room matches 10 run setblock -16 205 9 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 10 run setblock -15 205 9 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 10 run setblock -14 205 9 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 10 run setblock -13 205 9 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 10 run setblock -13 205 12 minecraft:dark_oak_fence[east=true] keep
execute if score #zs room matches 10 run setblock -12 205 9 minecraft:dark_oak_fence[west=true,south=true] keep
execute if score #zs room matches 10 run setblock -12 205 10 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 10 run setblock -12 205 11 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 10 run setblock -12 205 12 minecraft:dark_oak_fence[west=true,north=true] keep
execute if score #zs room matches 11 positioned -35 201 -12 run function rlk:room/prop/i_sakura_big
return 11
