# 구역 건설 (normal21_3, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 0 -40 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 0 -21 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 19 -21 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 1 -21 208 18 minecraft:air
execute if score #zs room matches 1 run fill -39 209 1 -21 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -20 201 0 -1 209 0 minecraft:stone
execute if score #zs room matches 2 run fill -20 201 19 -1 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -20 201 1 -1 208 18 minecraft:air
execute if score #zs room matches 2 run fill -20 209 1 -1 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 4 run fill 1 201 -19 18 208 -1 minecraft:air
execute if score #zs room matches 4 run fill 1 209 -19 18 209 -1 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 4 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 5 run fill 0 201 0 18 208 18 minecraft:air
execute if score #zs room matches 5 run fill 0 209 0 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -22 200 13 -20 200 15 minecraft:gravel
execute if score #zs room matches 5 run fill 14 200 -18 15 200 -17 minecraft:gravel
execute if score #zs room matches 5 run fill 17 200 -7 18 200 -4 minecraft:packed_mud
execute if score #zs room matches 5 run fill 2 200 -6 6 200 -4 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -11 200 4 -9 200 5 minecraft:gravel
execute if score #zs room matches 5 run fill -28 200 1 -27 200 3 minecraft:packed_mud
execute if score #zs room matches 5 run fill 10 200 -4 13 200 -2 minecraft:packed_mud
execute if score #zs room matches 5 run fill 10 200 -17 11 200 -15 minecraft:gravel
execute if score #zs room matches 5 run fill -32 200 1 -30 200 2 minecraft:gravel
execute if score #zs room matches 5 run fill -13 200 4 -12 200 5 minecraft:gravel
execute if score #zs room matches 5 run fill 10 200 -17 14 200 -15 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 11 200 -7 13 200 -5 minecraft:gravel
execute if score #zs room matches 5 run fill -13 200 8 -9 200 10 minecraft:gravel
execute if score #zs room matches 5 run fill -40 205 12 -40 206 16 minecraft:andesite
execute if score #zs room matches 5 run fill -40 207 8 -40 208 12 minecraft:tuff
execute if score #zs room matches 5 run fill -40 202 5 -40 202 8 minecraft:tuff
execute if score #zs room matches 5 run fill -40 201 6 -40 202 11 minecraft:calcite
execute if score #zs room matches 5 run fill -40 205 14 -40 208 15 minecraft:cobblestone
execute if score #zs room matches 5 run fill -35 201 0 -35 210 0 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -38 201 0 -38 210 0 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -34 208 0 -34 210 0 minecraft:moss_block
execute if score #zs room matches 5 run fill -24 207 19 -23 208 19 minecraft:calcite
execute if score #zs room matches 5 run fill -31 201 19 -31 210 19 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -28 205 19 -25 207 19 minecraft:moss_block
execute if score #zs room matches 5 run fill -33 203 19 -33 206 19 minecraft:tuff
execute if score #zs room matches 5 run fill -6 209 0 -2 210 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill -16 201 0 -16 210 0 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -10 210 0 -7 210 0 minecraft:calcite
execute if score #zs room matches 5 run fill -5 210 0 -4 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -18 207 19 -15 208 19 minecraft:cobblestone
execute if score #zs room matches 5 run fill -11 210 19 -11 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -7 205 19 -3 206 19 minecraft:cobblestone
execute if score #zs room matches 5 run fill -7 210 19 -3 210 19 minecraft:calcite
execute if score #zs room matches 5 run fill 0 206 -8 0 209 -6 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 201 -3 0 210 -3 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 0 209 -7 0 210 -5 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 201 -18 0 202 -14 minecraft:calcite
execute if score #zs room matches 5 run fill 19 201 -1 19 204 -1 minecraft:andesite
execute if score #zs room matches 5 run fill 19 201 -12 19 210 -12 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 5 210 -20 7 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 12 201 -20 14 202 -20 minecraft:tuff
execute if score #zs room matches 5 run fill 7 210 -20 7 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 3 201 -20 8 201 -20 minecraft:tuff
execute if score #zs room matches 5 run fill 8 209 -20 13 209 -20 minecraft:calcite
execute if score #zs room matches 5 run fill 19 204 0 19 206 0 minecraft:andesite
execute if score #zs room matches 5 run fill 19 201 8 19 202 11 minecraft:calcite
execute if score #zs room matches 5 run fill 19 208 5 19 210 10 minecraft:moss_block
execute if score #zs room matches 5 run fill 19 209 15 19 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 210 13 19 210 16 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 210 10 19 210 14 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 7 201 19 12 201 19 minecraft:andesite
execute if score #zs room matches 5 run fill 10 209 19 12 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 5 209 19 8 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 0 -21 210 0 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -39 210 19 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -39 210 1 -21 210 18 minecraft:air
execute if score #zs room matches 6 run fill -20 210 0 -1 210 0 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -20 210 19 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -20 210 1 -1 210 18 minecraft:air
execute if score #zs room matches 6 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 1 210 -19 18 210 -1 minecraft:air
execute if score #zs room matches 6 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 0 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 0 210 0 18 210 18 minecraft:air
execute if score #zs room matches 6 run fill 3 201 -18 3 201 -9 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 -16 2 201 -9 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 -14 1 201 -9 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 -14 12 201 -14 minecraft:podzol
execute if score #zs room matches 6 run fill 11 201 -13 12 201 -12 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 -11 4 201 -9 minecraft:podzol
execute if score #zs room matches 6 run fill 10 201 -11 11 201 -10 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 -10 9 201 -9 minecraft:podzol
execute if score #zs room matches 6 run fill -2 201 1 -2 201 1 minecraft:podzol
execute if score #zs room matches 6 run fill -1 201 2 6 201 2 minecraft:podzol
execute if score #zs room matches 6 run fill -20 201 3 -20 201 11 minecraft:podzol
execute if score #zs room matches 6 run fill -9 201 3 -8 201 3 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 3 6 201 5 minecraft:podzol
execute if score #zs room matches 6 run fill -22 201 4 -21 201 10 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 4 -18 201 6 minecraft:podzol
execute if score #zs room matches 6 run fill -8 201 4 -7 201 4 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 4 4 201 7 minecraft:podzol
execute if score #zs room matches 6 run fill -23 201 5 -23 201 9 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 5 -17 201 5 minecraft:podzol
execute if score #zs room matches 6 run fill -7 201 5 -4 201 5 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 6 -29 201 6 minecraft:podzol
execute if score #zs room matches 6 run fill -5 201 6 -2 201 6 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 6 3 201 8 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 6 5 201 6 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 7 -33 201 7 minecraft:podzol
execute if score #zs room matches 6 run fill -29 201 7 -28 201 7 minecraft:podzol
execute if score #zs room matches 6 run fill -24 201 7 -24 201 7 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 7 -19 201 10 minecraft:podzol
execute if score #zs room matches 6 run fill -4 201 7 1 201 7 minecraft:podzol
execute if score #zs room matches 6 run fill -28 201 8 -28 201 11 minecraft:podzol
execute if score #zs room matches 6 run fill -3 201 8 1 201 8 minecraft:podzol
execute if score #zs room matches 6 run fill -34 201 9 -34 201 11 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 9 -17 201 9 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 10 -18 201 10 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 11 -29 201 11 minecraft:podzol
execute if score #zs room matches 6 run fill 18 201 12 18 201 18 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 -13 6 201 -12 minecraft:dirt
execute if score #zs room matches 6 run fill 4 202 -13 6 202 -12 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 -13 10 201 -12 minecraft:dirt
execute if score #zs room matches 6 run fill 9 202 -13 10 202 -12 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 -11 9 201 -11 minecraft:dirt
execute if score #zs room matches 6 run fill 5 202 -11 9 202 -11 minecraft:podzol
execute if score #zs room matches 6 run fill -7 201 1 -3 201 3 minecraft:dirt
execute if score #zs room matches 6 run fill -7 202 1 -3 202 3 minecraft:podzol
execute if score #zs room matches 6 run fill -2 201 2 -2 201 5 minecraft:dirt
execute if score #zs room matches 6 run fill -2 202 2 -2 202 5 minecraft:podzol
execute if score #zs room matches 6 run fill -1 201 3 4 201 3 minecraft:dirt
execute if score #zs room matches 6 run fill -1 202 3 4 202 3 minecraft:podzol
execute if score #zs room matches 6 run fill -6 201 4 -3 201 4 minecraft:dirt
execute if score #zs room matches 6 run fill -6 202 4 -3 202 4 minecraft:podzol
execute if score #zs room matches 6 run fill -1 201 4 3 201 5 minecraft:dirt
execute if score #zs room matches 6 run fill -1 202 4 3 202 5 minecraft:podzol
execute if score #zs room matches 6 run fill -3 201 5 -3 201 5 minecraft:dirt
execute if score #zs room matches 6 run fill -3 202 5 -3 202 5 minecraft:podzol
execute if score #zs room matches 6 run fill -1 201 6 1 201 6 minecraft:dirt
execute if score #zs room matches 6 run fill -1 202 6 1 202 6 minecraft:podzol
execute if score #zs room matches 6 run fill -32 201 7 -30 201 8 minecraft:dirt
execute if score #zs room matches 6 run fill -32 202 7 -30 202 8 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 8 -33 201 10 minecraft:dirt
execute if score #zs room matches 6 run fill -33 202 8 -33 202 10 minecraft:podzol
execute if score #zs room matches 6 run fill -29 201 8 -29 201 10 minecraft:dirt
execute if score #zs room matches 6 run fill -29 202 8 -29 202 10 minecraft:podzol
execute if score #zs room matches 6 run fill -32 201 9 -32 201 10 minecraft:dirt
execute if score #zs room matches 6 run fill -32 202 9 -32 202 10 minecraft:podzol
execute if score #zs room matches 6 run fill 7 201 8 7 205 10 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 7 206 8 7 206 10 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 9 6 205 9 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 6 206 9 6 206 9 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 9 8 205 9 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 8 206 9 8 206 9 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 1 -8 206 1 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -12 207 1 -8 207 1 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 2 -10 206 2 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -12 207 2 -10 207 2 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 6 -16 206 7 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -17 207 6 -16 207 7 minecraft:podzol
execute if score #zs room matches 6 run fill -35 201 7 -34 206 7 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -35 207 7 -34 207 7 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 7 -18 206 8 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -18 207 7 -18 207 8 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 8 -17 206 8 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -17 207 8 -17 207 8 minecraft:podzol
execute if score #zs room matches 6 run fill -9 201 2 -8 206 2 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -9 207 2 -8 207 2 minecraft:podzol
execute if score #zs room matches 6 run fill -35 201 8 -34 206 8 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -35 207 8 -34 207 8 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 14 -17 207 15 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill -18 208 14 -17 208 15 minecraft:podzol
execute if score #zs room matches 6 run fill 7 201 -13 8 207 -12 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 7 208 -13 8 208 -12 minecraft:podzol
execute if score #zs room matches 6 run fill -31 201 9 -30 207 10 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -31 208 9 -30 208 10 minecraft:podzol
execute if score #zs room matches 6 run fill 0 186 -7 6 199 0 minecraft:stone
execute if score #zs room matches 7 run fill 11 186 -1 16 199 5 minecraft:stone
execute if score #zs room matches 8 run fill 11 186 7 16 199 12 minecraft:stone
execute if score #zs room matches 8 run fill 11 186 14 16 199 19 minecraft:stone
execute if score #zs room matches 9 run fill 1 186 -6 5 186 -1 minecraft:dirt
execute if score #zs room matches 9 run fill 1 187 -6 5 188 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill 1 189 -6 5 201 -1 minecraft:air
execute if score #zs room matches 9 run fill 12 186 0 15 186 4 minecraft:dirt
execute if score #zs room matches 9 run fill 12 187 0 15 188 4 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill 12 189 0 15 201 4 minecraft:air
execute if score #zs room matches 9 run fill 12 186 8 15 186 11 minecraft:dirt
execute if score #zs room matches 9 run fill 12 187 8 15 188 11 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill 12 189 8 15 201 11 minecraft:air
execute if score #zs room matches 9 run fill 12 186 15 15 186 18 minecraft:dirt
execute if score #zs room matches 9 run fill 12 187 15 15 188 18 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill 12 189 15 15 201 18 minecraft:air
execute if score #zs room matches 10 positioned 15 201 -7 run function rlk:room/prop/i_shop_r3
execute if score #zs room matches 10 positioned 1 201 13 run function rlk:room/prop/i_house_c
execute if score #zs room matches 10 positioned -11 201 5 run function rlk:room/prop/i_sakura
execute if score #zs room matches 10 positioned 8 201 -4 run function rlk:room/prop/i_rock
execute if score #zs room matches 10 positioned -4 202 6 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 10 positioned -32 201 15 run function rlk:room/prop/i_sakura
execute if score #zs room matches 10 positioned -17 201 1 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 10 positioned 18 202 16 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned 13 201 -5 run function rlk:room/prop/i_sakura
execute if score #zs room matches 10 positioned -2 201 12 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned -37 201 3 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned -11 201 18 run function rlk:room/prop/i_pillar
execute if score #zs room matches 10 positioned -39 201 5 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned 8 201 2 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned 18 201 -1 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned 9 201 5 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 10 positioned -5 203 3 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 10 positioned -22 201 11 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned -26 201 11 run function rlk:room/prop/i_rock
execute if score #zs room matches 10 positioned -5 201 14 run function rlk:room/prop/i_rock
execute if score #zs room matches 10 positioned 12 201 -9 run function rlk:room/prop/i_pillar
execute if score #zs room matches 10 positioned 8 201 16 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 10 positioned -39 201 18 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned 4 201 -19 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 6 202 -10 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -6 201 13 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -36 201 7 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -14 201 13 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -8 201 12 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 15 201 4 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned 9 201 16 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -34 201 13 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 4 201 12 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned 3 201 -3 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -27 201 9 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -25 201 2 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -24 201 4 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned 16 201 -14 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -13 201 4 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -29 202 7 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -24 201 12 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned 13 201 -17 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -34 201 12 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -5 201 15 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned -30 201 18 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned 15 201 -1 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -34 201 13 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned 16 201 -19 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -22 201 13 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned -24 201 15 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned 6 201 1 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned 11 201 14 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -27 201 17 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 5 201 -18 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned 2 201 17 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned -13 201 1 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 run setblock -34 208 7 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -31 209 10 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -30 209 9 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -30 209 10 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -18 208 7 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -17 208 8 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -17 209 14 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -17 209 15 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -16 208 7 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -12 208 1 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -12 208 2 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -11 208 1 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -11 208 2 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -10 208 2 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -9 208 2 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -8 208 1 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -8 208 2 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 7 209 -12 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 7 207 8 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 7 207 10 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 8 209 -13 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 8 209 -12 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 8 207 9 minecraft:short_grass keep
execute if score #zs room matches 11 positioned -21 202 8 run function rlk:room/prop/i_sakura
return 11
