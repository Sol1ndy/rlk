# 구역 건설 (normal1_2, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -1 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 1 -1 208 18 minecraft:air
execute if score #zs room matches 1 run fill -19 209 1 -1 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 1 18 208 19 minecraft:air
execute if score #zs room matches 3 run fill 0 209 1 18 209 19 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 3 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 19 201 20 19 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 1 201 39 18 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 1 201 20 18 208 38 minecraft:air
execute if score #zs room matches 4 run fill 1 209 20 18 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 10 200 32 11 200 34 minecraft:packed_mud
execute if score #zs room matches 4 run fill 16 200 30 18 200 33 minecraft:packed_mud
execute if score #zs room matches 4 run fill -13 200 17 -11 200 18 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 0 200 1 2 200 3 minecraft:packed_mud
execute if score #zs room matches 4 run fill 6 200 2 7 200 4 minecraft:moss_block
execute if score #zs room matches 4 run fill 9 200 22 10 200 24 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -19 200 2 -16 200 4 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 6 200 2 8 200 5 minecraft:gravel
execute if score #zs room matches 4 run fill -20 210 11 -20 210 12 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 208 19 -20 209 19 minecraft:andesite
execute if score #zs room matches 4 run fill -20 207 14 -20 208 14 minecraft:andesite
execute if score #zs room matches 4 run fill -20 209 18 -20 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 201 12 -20 210 12 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -20 210 0 -20 210 2 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -18 210 0 -16 210 0 minecraft:moss_block
execute if score #zs room matches 4 run fill -10 210 0 -5 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -11 210 0 -9 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -13 207 0 -8 210 0 minecraft:andesite
execute if score #zs room matches 4 run fill -7 201 0 -7 210 0 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -9 203 0 -4 204 0 minecraft:moss_block
execute if score #zs room matches 4 run fill -12 206 19 -11 208 19 minecraft:tuff
execute if score #zs room matches 4 run fill -18 210 19 -14 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -6 209 19 -3 210 19 minecraft:tuff
execute if score #zs room matches 4 run fill -13 201 19 -13 210 19 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -20 204 19 -15 207 19 minecraft:andesite
execute if score #zs room matches 4 run fill -20 205 19 -20 205 19 minecraft:andesite
execute if score #zs room matches 4 run fill 19 209 1 19 210 4 minecraft:tuff
execute if score #zs room matches 4 run fill 19 202 9 19 204 11 minecraft:tuff
execute if score #zs room matches 4 run fill 19 210 8 19 210 10 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 210 11 19 210 12 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 209 11 19 210 11 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 3 209 0 6 210 0 minecraft:andesite
execute if score #zs room matches 5 run fill 9 210 0 13 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 16 207 0 17 210 0 minecraft:moss_block
execute if score #zs room matches 5 run fill 2 207 0 7 210 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill 0 210 30 0 210 34 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 210 28 0 210 30 minecraft:cobblestone
execute if score #zs room matches 5 run fill 0 209 25 0 210 30 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 202 22 0 202 26 minecraft:moss_block
execute if score #zs room matches 5 run fill 19 206 28 19 207 28 minecraft:calcite
execute if score #zs room matches 5 run fill 19 209 24 19 210 27 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 202 35 19 202 37 minecraft:andesite
execute if score #zs room matches 5 run fill 19 203 21 19 205 26 minecraft:cobblestone
execute if score #zs room matches 5 run fill 19 201 21 19 210 21 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 19 209 21 19 210 25 minecraft:moss_block
execute if score #zs room matches 5 run fill 9 201 39 9 210 39 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 2 209 39 7 209 39 minecraft:andesite
execute if score #zs room matches 5 run fill 16 207 39 18 210 39 minecraft:cobblestone
execute if score #zs room matches 5 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 0 -1 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 19 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 1 -1 210 18 minecraft:air
execute if score #zs room matches 5 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 1 18 210 19 minecraft:air
execute if score #zs room matches 5 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 39 18 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 20 18 210 38 minecraft:air
execute if score #zs room matches 5 run fill -12 201 3 -10 201 3 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 4 3 201 6 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 5 -8 201 6 minecraft:podzol
execute if score #zs room matches 5 run fill 0 201 5 0 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 6 5 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 7 -8 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 7 2 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 8 1 201 11 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 8 5 201 14 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 9 -12 201 12 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 9 -1 201 9 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 9 2 201 10 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 9 4 201 9 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 10 -3 201 12 minecraft:podzol
execute if score #zs room matches 5 run fill -1 201 10 -1 201 10 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 13 -11 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill -5 201 13 -4 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill -1 201 13 -1 201 15 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 14 -5 201 14 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 15 -6 201 15 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 15 11 201 15 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 16 10 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 17 1 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 17 9 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 17 15 201 21 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 18 2 201 19 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 18 8 201 19 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 18 12 201 21 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 18 16 201 21 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 19 7 201 19 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 19 11 201 21 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 19 17 201 21 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 20 6 201 20 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 25 5 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 4 -11 201 4 minecraft:dirt
execute if score #zs room matches 5 run fill -11 202 4 -11 202 4 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 7 -9 201 13 minecraft:dirt
execute if score #zs room matches 5 run fill -9 202 7 -9 202 13 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 9 -10 201 12 minecraft:dirt
execute if score #zs room matches 5 run fill -11 202 9 -10 202 12 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 9 -8 201 13 minecraft:dirt
execute if score #zs room matches 5 run fill -8 202 9 -8 202 13 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 10 -5 201 12 minecraft:dirt
execute if score #zs room matches 5 run fill -7 202 10 -5 202 12 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 10 4 201 11 minecraft:dirt
execute if score #zs room matches 5 run fill 3 202 10 4 202 11 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 11 2 201 12 minecraft:dirt
execute if score #zs room matches 5 run fill 2 202 11 2 202 12 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 12 1 201 16 minecraft:dirt
execute if score #zs room matches 5 run fill 1 202 12 1 202 16 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 12 4 201 14 minecraft:dirt
execute if score #zs room matches 5 run fill 4 202 12 4 202 14 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 13 -10 201 13 minecraft:dirt
execute if score #zs room matches 5 run fill -10 202 13 -10 202 13 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 13 -6 201 13 minecraft:dirt
execute if score #zs room matches 5 run fill -7 202 13 -6 202 13 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 15 5 201 15 minecraft:dirt
execute if score #zs room matches 5 run fill 5 202 15 5 202 15 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 16 2 201 17 minecraft:dirt
execute if score #zs room matches 5 run fill 2 202 16 2 202 17 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 16 9 201 16 minecraft:dirt
execute if score #zs room matches 5 run fill 6 202 16 9 202 16 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 17 3 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill 3 202 17 3 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 17 8 201 17 minecraft:dirt
execute if score #zs room matches 5 run fill 7 202 17 8 202 17 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 18 7 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill 4 202 18 7 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 26 4 201 26 minecraft:dirt
execute if score #zs room matches 5 run fill 4 202 26 4 202 26 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 4 -12 201 4 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -12 202 4 -12 202 4 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 4 -10 201 4 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -10 202 4 -10 202 4 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 26 3 201 26 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 3 202 26 3 202 26 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 26 5 201 26 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 5 202 26 5 202 26 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 12 3 202 16 minecraft:dirt
execute if score #zs room matches 5 run fill 3 203 12 3 203 16 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 13 2 202 15 minecraft:dirt
execute if score #zs room matches 5 run fill 2 203 13 2 203 15 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 15 4 202 17 minecraft:dirt
execute if score #zs room matches 5 run fill 4 203 15 4 203 17 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 16 5 202 17 minecraft:dirt
execute if score #zs room matches 5 run fill 5 203 16 5 203 17 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 17 6 202 17 minecraft:dirt
execute if score #zs room matches 5 run fill 6 203 17 6 203 17 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 27 4 202 27 minecraft:dirt
execute if score #zs room matches 5 run fill 4 203 27 4 203 27 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 6 -16 202 8 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -16 203 6 -16 203 8 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 8 -10 202 8 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -12 203 8 -10 203 8 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 5 -10 202 5 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -16 203 5 -10 203 5 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 6 -10 202 7 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -15 203 6 -10 203 7 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 8 -13 202 8 minecraft:stone_bricks
execute if score #zs room matches 5 run fill -15 203 8 -13 203 8 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 27 3 202 27 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 3 203 27 3 203 27 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 27 5 202 27 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 5 203 27 5 203 27 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 28 5 203 29 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 3 204 28 5 204 29 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 30 8 203 33 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 6 204 30 8 204 33 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 28 9 203 29 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 6 204 28 9 204 29 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 30 5 203 33 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 3 204 30 5 204 33 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 30 9 203 33 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 9 204 30 9 204 33 minecraft:podzol
execute if score #zs room matches 6 run fill 16 201 38 18 206 38 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 16 207 38 18 207 38 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 8 2 207 8 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 2 208 8 2 208 8 minecraft:podzol
execute if score #zs room matches 6 run fill 12 201 36 12 207 36 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 12 208 36 12 208 36 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 7 -19 207 11 minecraft:stone_bricks
execute if score #zs room matches 6 run fill -19 208 7 -19 208 11 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 7 3 207 9 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 3 208 7 3 208 9 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 8 4 207 8 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 4 208 8 4 208 8 minecraft:podzol
execute if score #zs room matches 6 run fill 12 201 34 12 207 35 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 12 208 34 12 208 35 minecraft:podzol
execute if score #zs room matches 6 run fill 11 201 35 11 207 35 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 11 208 35 11 208 35 minecraft:podzol
execute if score #zs room matches 6 run fill 13 201 35 13 207 35 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 13 208 35 13 208 35 minecraft:podzol
execute if score #zs room matches 6 positioned -3 201 4 run function rlk:room/prop/i_shop_r2
execute if score #zs room matches 6 positioned 15 201 29 run function rlk:room/prop/i_shop_r3
execute if score #zs room matches 6 positioned 13 201 31 run function rlk:room/prop/i_lantern
execute if score #zs room matches 6 positioned -17 201 14 run function rlk:room/prop/i_rock
execute if score #zs room matches 6 positioned -6 201 16 run function rlk:room/prop/i_torii_x
execute if score #zs room matches 6 positioned -16 201 1 run function rlk:room/prop/i_wall_x
execute if score #zs room matches 6 positioned 7 202 19 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 6 positioned 12 201 16 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 6 positioned 4 201 24 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 6 positioned 16 201 5 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 6 positioned 0 202 10 run function rlk:room/prop/i_pillar
execute if score #zs room matches 6 positioned 0 202 5 run function rlk:room/prop/i_pillar
execute if score #zs room matches 6 positioned 10 201 19 run function rlk:room/prop/i_pillar
execute if score #zs room matches 6 positioned 1 201 22 run function rlk:room/prop/i_wall_z
execute if score #zs room matches 6 positioned -3 201 13 run function rlk:room/prop/i_rock
execute if score #zs room matches 6 positioned -5 203 11 run function rlk:room/prop/i_pillar
execute if score #zs room matches 6 positioned 3 202 19 run function rlk:room/prop/i_lantern
execute if score #zs room matches 6 positioned 16 202 21 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 13 201 32 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -5 201 7 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 4 203 18 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -1 201 18 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 12 201 37 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -3 201 5 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 5 203 18 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 8 201 21 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 14 201 23 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned -5 201 4 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned -16 201 13 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 0 201 4 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 1 201 20 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned -14 204 8 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned -17 201 10 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 10 201 8 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 9 205 28 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 11 201 28 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 8 201 3 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 0 202 5 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 15 201 36 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 3 205 33 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned -10 204 8 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 3 205 31 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 run setblock -19 209 7 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -19 209 10 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -19 209 11 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 2 209 8 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 4 209 8 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 11 209 35 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 12 209 34 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 12 209 35 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 12 209 36 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 13 209 35 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 16 208 38 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 17 208 38 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -16 204 5 minecraft:dark_oak_fence[east=true,south=true] keep
execute if score #zs room matches 6 run setblock -16 204 6 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 6 run setblock -16 204 7 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 6 run setblock -16 204 8 minecraft:dark_oak_fence[east=true,north=true] keep
execute if score #zs room matches 6 run setblock -15 204 5 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock -15 204 8 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock -14 204 5 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock -14 204 8 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock -13 204 5 minecraft:dark_oak_fence[west=true] keep
execute if score #zs room matches 6 run setblock -13 204 8 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock -12 204 8 minecraft:dark_oak_fence[west=true] keep
execute if score #zs room matches 6 run setblock -10 204 6 minecraft:dark_oak_fence[] keep
execute if score #zs room matches 6 run setblock 3 205 29 minecraft:dark_oak_fence[south=true] keep
execute if score #zs room matches 6 run setblock 3 205 30 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 6 run setblock 3 205 31 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 6 run setblock 3 205 32 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 6 run setblock 3 205 33 minecraft:dark_oak_fence[east=true,north=true] keep
execute if score #zs room matches 6 run setblock 4 205 33 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock 5 205 33 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock 6 205 28 minecraft:dark_oak_fence[east=true] keep
execute if score #zs room matches 6 run setblock 6 205 33 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock 7 205 28 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock 7 205 33 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock 8 205 28 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock 8 205 33 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock 9 205 28 minecraft:dark_oak_fence[west=true,south=true] keep
execute if score #zs room matches 6 run setblock 9 205 29 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 6 run setblock 9 205 30 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 6 run setblock 9 205 31 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 6 run setblock 9 205 32 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 6 run setblock 9 205 33 minecraft:dark_oak_fence[west=true,north=true] keep
return 7
