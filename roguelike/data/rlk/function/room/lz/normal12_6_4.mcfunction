# 구역 건설 (normal12_6, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 19 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 1 19 208 19 minecraft:air
execute if score #zs room matches 1 run fill 1 209 1 19 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 39 19 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 20 19 208 38 minecraft:air
execute if score #zs room matches 2 run fill 1 209 20 19 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill 39 201 0 39 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 0 38 209 0 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 1 38 208 19 minecraft:air
execute if score #zs room matches 4 run fill 20 209 1 38 209 19 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 20 39 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 39 38 209 39 minecraft:stone
execute if score #zs room matches 5 run fill 20 201 20 38 208 38 minecraft:air
execute if score #zs room matches 5 run fill 20 209 20 38 209 38 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 9 200 25 13 200 26 minecraft:moss_block
execute if score #zs room matches 5 run fill 1 200 5 4 200 6 minecraft:packed_mud
execute if score #zs room matches 5 run fill 11 200 3 15 200 4 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 35 200 11 38 200 14 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 0 208 11 0 210 15 minecraft:calcite
execute if score #zs room matches 5 run fill 0 201 9 0 202 10 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 207 12 0 210 13 minecraft:tuff
execute if score #zs room matches 5 run fill 0 203 1 0 203 4 minecraft:calcite
execute if score #zs room matches 5 run fill 0 210 3 0 210 6 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 12 207 0 17 207 0 minecraft:moss_block
execute if score #zs room matches 5 run fill 3 210 0 3 210 0 minecraft:andesite
execute if score #zs room matches 5 run fill 12 210 0 12 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 6 210 0 10 210 0 minecraft:calcite
execute if score #zs room matches 5 run fill 9 210 0 12 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 8 204 0 8 204 0 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 210 35 0 210 37 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 209 34 0 210 36 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 201 22 0 210 22 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 1 209 39 6 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 8 210 39 12 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 12 209 39 14 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 14 207 39 17 207 39 minecraft:tuff
execute if score #zs room matches 5 run fill 39 207 16 39 208 18 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 201 14 39 210 14 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 39 209 2 39 210 4 minecraft:andesite
execute if score #zs room matches 5 run fill 39 201 9 39 210 9 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 32 207 0 36 207 0 minecraft:tuff
execute if score #zs room matches 5 run fill 33 201 0 34 204 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill 33 202 0 35 203 0 minecraft:calcite
execute if score #zs room matches 5 run fill 22 201 0 22 201 0 minecraft:andesite
execute if score #zs room matches 5 run fill 20 201 0 20 210 0 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 26 209 0 28 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 201 36 39 201 36 minecraft:andesite
execute if score #zs room matches 5 run fill 39 201 21 39 210 21 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 39 210 30 39 210 35 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 210 27 39 210 29 minecraft:tuff
execute if score #zs room matches 5 run fill 39 203 26 39 203 26 minecraft:andesite
execute if score #zs room matches 5 run fill 21 209 39 22 210 39 minecraft:calcite
execute if score #zs room matches 5 run fill 37 205 39 37 206 39 minecraft:andesite
execute if score #zs room matches 5 run fill 39 209 39 39 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 0 19 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 1 19 210 19 minecraft:air
execute if score #zs room matches 5 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 39 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 20 19 210 38 minecraft:air
execute if score #zs room matches 5 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 0 38 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 1 38 210 19 minecraft:air
execute if score #zs room matches 5 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 39 38 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 20 38 210 38 minecraft:air
execute if score #zs room matches 6 run fill 8 201 6 8 201 7 minecraft:podzol
execute if score #zs room matches 6 run fill 7 201 7 7 201 15 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 8 15 201 8 minecraft:podzol
execute if score #zs room matches 6 run fill 15 201 9 15 201 9 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 11 8 201 11 minecraft:podzol
execute if score #zs room matches 6 run fill 20 201 11 20 201 13 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 12 6 201 14 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 12 23 201 12 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 13 24 201 13 minecraft:podzol
execute if score #zs room matches 6 run fill 13 201 14 14 201 14 minecraft:podzol
execute if score #zs room matches 6 run fill 18 201 14 18 201 15 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 14 24 201 15 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 15 8 201 16 minecraft:podzol
execute if score #zs room matches 6 run fill 12 201 15 13 201 15 minecraft:podzol
execute if score #zs room matches 6 run fill 19 201 15 23 201 15 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 16 12 201 16 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 17 11 201 17 minecraft:podzol
execute if score #zs room matches 6 run fill 15 201 25 17 201 25 minecraft:podzol
execute if score #zs room matches 6 run fill 20 201 29 21 201 30 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 29 35 201 33 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 30 22 201 32 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 30 30 201 33 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 30 36 201 36 minecraft:podzol
execute if score #zs room matches 6 run fill 11 201 31 11 201 32 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 31 21 201 31 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 31 23 201 37 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 31 29 201 33 minecraft:podzol
execute if score #zs room matches 6 run fill 37 201 31 37 201 35 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 32 10 201 33 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 32 24 201 36 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 32 28 201 33 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 33 8 201 38 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 33 27 201 33 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 34 9 201 34 minecraft:podzol
execute if score #zs room matches 6 run fill 15 201 34 15 201 34 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 34 26 201 38 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 34 35 201 37 minecraft:podzol
execute if score #zs room matches 6 run fill 7 201 35 7 201 37 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 35 25 201 37 minecraft:podzol
execute if score #zs room matches 6 run fill 16 201 36 16 201 38 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 36 22 201 38 minecraft:podzol
execute if score #zs room matches 6 run fill 17 201 37 17 201 38 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 37 21 201 38 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 38 9 201 38 minecraft:podzol
execute if score #zs room matches 6 run fill 15 201 38 15 201 38 minecraft:podzol
execute if score #zs room matches 6 run fill 18 201 38 20 201 38 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 38 32 201 38 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 8 8 201 10 minecraft:dirt
execute if score #zs room matches 6 run fill 8 202 8 8 202 10 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 9 14 201 9 minecraft:dirt
execute if score #zs room matches 6 run fill 9 202 9 14 202 9 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 10 12 201 14 minecraft:dirt
execute if score #zs room matches 6 run fill 9 202 10 12 202 14 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 12 8 201 14 minecraft:dirt
execute if score #zs room matches 6 run fill 8 202 12 8 202 14 minecraft:podzol
execute if score #zs room matches 6 run fill 19 201 12 19 201 14 minecraft:dirt
execute if score #zs room matches 6 run fill 19 202 12 19 202 14 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 13 22 201 14 minecraft:dirt
execute if score #zs room matches 6 run fill 21 202 13 22 202 14 minecraft:podzol
execute if score #zs room matches 6 run fill 20 201 14 20 201 14 minecraft:dirt
execute if score #zs room matches 6 run fill 20 202 14 20 202 14 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 14 23 201 14 minecraft:dirt
execute if score #zs room matches 6 run fill 23 202 14 23 202 14 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 15 11 201 15 minecraft:dirt
execute if score #zs room matches 6 run fill 9 202 15 11 202 15 minecraft:podzol
execute if score #zs room matches 6 run fill 16 201 26 16 201 26 minecraft:dirt
execute if score #zs room matches 6 run fill 16 202 26 16 202 26 minecraft:podzol
execute if score #zs room matches 6 run fill 20 201 31 20 201 37 minecraft:dirt
execute if score #zs room matches 6 run fill 20 202 31 20 202 37 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 32 21 201 36 minecraft:dirt
execute if score #zs room matches 6 run fill 21 202 32 21 202 36 minecraft:podzol
execute if score #zs room matches 6 run fill 11 201 33 11 201 38 minecraft:dirt
execute if score #zs room matches 6 run fill 11 202 33 11 202 38 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 33 22 201 35 minecraft:dirt
execute if score #zs room matches 6 run fill 22 202 33 22 202 35 minecraft:podzol
execute if score #zs room matches 6 run fill 10 201 34 10 201 38 minecraft:dirt
execute if score #zs room matches 6 run fill 10 202 34 10 202 38 minecraft:podzol
execute if score #zs room matches 6 run fill 12 201 34 14 201 38 minecraft:dirt
execute if score #zs room matches 6 run fill 12 202 34 14 202 38 minecraft:podzol
execute if score #zs room matches 6 run fill 16 201 34 19 201 35 minecraft:dirt
execute if score #zs room matches 6 run fill 16 202 34 19 202 35 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 34 31 201 38 minecraft:dirt
execute if score #zs room matches 6 run fill 27 202 34 31 202 38 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 35 9 201 37 minecraft:dirt
execute if score #zs room matches 6 run fill 9 202 35 9 202 37 minecraft:podzol
execute if score #zs room matches 6 run fill 15 201 35 15 201 37 minecraft:dirt
execute if score #zs room matches 6 run fill 15 202 35 15 202 37 minecraft:podzol
execute if score #zs room matches 6 run fill 17 201 36 19 201 36 minecraft:dirt
execute if score #zs room matches 6 run fill 17 202 36 19 202 36 minecraft:podzol
execute if score #zs room matches 6 run fill 18 201 37 19 201 37 minecraft:dirt
execute if score #zs room matches 6 run fill 18 202 37 19 202 37 minecraft:podzol
execute if score #zs room matches 6 run fill 19 201 11 19 201 11 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 19 202 11 19 202 11 minecraft:podzol
execute if score #zs room matches 6 run fill 15 201 26 15 201 26 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 15 202 26 15 202 26 minecraft:podzol
execute if score #zs room matches 6 run fill 17 201 26 17 201 26 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 17 202 26 17 202 26 minecraft:podzol
execute if score #zs room matches 6 run fill 16 201 27 16 202 27 minecraft:dirt
execute if score #zs room matches 6 run fill 16 203 27 16 203 27 minecraft:podzol
execute if score #zs room matches 6 run fill 13 201 10 14 202 11 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 13 203 10 14 203 11 minecraft:podzol
execute if score #zs room matches 6 run fill 18 201 10 18 202 13 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 18 203 10 18 203 13 minecraft:podzol
execute if score #zs room matches 6 run fill 15 201 12 17 202 13 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 15 203 12 17 203 13 minecraft:podzol
execute if score #zs room matches 6 run fill 15 201 10 17 202 11 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 15 203 10 17 203 11 minecraft:podzol
execute if score #zs room matches 6 run fill 13 201 12 14 202 13 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 13 203 12 14 203 13 minecraft:podzol
execute if score #zs room matches 6 run fill 15 201 27 15 202 27 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 15 203 27 15 203 27 minecraft:podzol
execute if score #zs room matches 6 run fill 17 201 27 17 202 27 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 17 203 27 17 203 27 minecraft:podzol
execute if score #zs room matches 6 run fill 15 201 28 17 203 29 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 15 204 28 17 204 29 minecraft:podzol
execute if score #zs room matches 6 run fill 12 201 30 14 203 33 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 12 204 30 14 204 33 minecraft:podzol
execute if score #zs room matches 6 run fill 18 201 32 19 203 33 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 18 204 32 19 204 33 minecraft:podzol
execute if score #zs room matches 6 run fill 12 201 28 14 203 29 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 12 204 28 14 204 29 minecraft:podzol
execute if score #zs room matches 6 run fill 18 201 28 19 203 31 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 18 204 28 19 204 31 minecraft:podzol
execute if score #zs room matches 6 run fill 15 201 30 17 203 33 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 15 204 30 17 204 33 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 10 30 205 10 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 30 206 10 30 206 10 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 9 30 205 9 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 29 206 9 30 206 9 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 10 29 205 10 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 29 206 10 29 206 10 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 4 36 206 4 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 34 207 4 36 207 4 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 5 35 206 5 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 35 207 5 35 207 5 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 3 35 206 3 minecraft:stone_bricks
execute if score #zs room matches 7 run fill 35 207 3 35 207 3 minecraft:podzol
execute if score #zs room matches 7 run fill 29 201 1 29 207 1 minecraft:mossy_stone_bricks
execute if score #zs room matches 7 run fill 29 208 1 29 208 1 minecraft:podzol
execute if score #zs room matches 7 run fill 30 201 2 31 207 3 minecraft:mossy_stone_bricks
execute if score #zs room matches 7 run fill 30 208 2 31 208 3 minecraft:podzol
execute if score #zs room matches 7 run fill 30 201 1 31 207 1 minecraft:stone_bricks
execute if score #zs room matches 7 run fill 30 208 1 31 208 1 minecraft:podzol
execute if score #zs room matches 7 run fill 29 201 2 29 207 3 minecraft:stone_bricks
execute if score #zs room matches 7 run fill 29 208 2 29 208 3 minecraft:podzol
execute if score #zs room matches 7 positioned 16 201 5 run function rlk:room/prop/i_house_b_r2
execute if score #zs room matches 7 positioned 35 201 28 run function rlk:room/prop/i_shop_r3
execute if score #zs room matches 7 positioned 24 201 6 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 7 positioned 34 201 12 run function rlk:room/prop/i_torii_z
execute if score #zs room matches 7 positioned 38 201 14 run function rlk:room/prop/i_lantern
execute if score #zs room matches 7 positioned 31 201 20 run function rlk:room/prop/i_pillar
execute if score #zs room matches 7 positioned 28 201 25 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 7 positioned 1 201 36 run function rlk:room/prop/i_pillar
execute if score #zs room matches 7 positioned 6 201 22 run function rlk:room/prop/i_house_a
execute if score #zs room matches 7 positioned 30 202 33 run function rlk:room/prop/i_wall_x
execute if score #zs room matches 7 positioned 34 201 21 run function rlk:room/prop/i_lantern
execute if score #zs room matches 7 positioned 31 201 15 run function rlk:room/prop/i_sakura
execute if score #zs room matches 7 positioned 3 201 6 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 31 201 6 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 17 201 8 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 28 201 3 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 25 201 8 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 3 201 7 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned 1 201 18 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 13 205 29 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 1 201 15 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned 36 201 6 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 35 201 26 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 29 201 30 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned 30 201 25 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 36 202 34 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 16 205 28 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 10 203 15 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned 35 202 32 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 12 203 38 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 25 201 25 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned 30 201 28 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 31 202 29 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 1 201 27 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 30 202 31 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 8 201 17 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 10 203 34 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 30 201 24 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 23 201 1 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 21 201 21 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 4 201 2 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 24 201 18 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 33 201 9 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 15 201 15 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 33 201 5 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 run setblock 29 209 2 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 30 209 1 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 30 209 2 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 30 209 3 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 31 209 2 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 34 208 4 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 35 208 3 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 12 205 28 minecraft:dark_oak_fence[east=true,south=true] keep
execute if score #zs room matches 7 run setblock 12 205 29 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 7 run setblock 12 205 30 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 7 run setblock 12 205 31 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 7 run setblock 12 205 32 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 7 run setblock 12 205 33 minecraft:dark_oak_fence[east=true,north=true] keep
execute if score #zs room matches 7 run setblock 13 205 28 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 13 205 33 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 14 204 13 minecraft:dark_oak_fence[east=true] keep
execute if score #zs room matches 7 run setblock 14 205 28 minecraft:dark_oak_fence[west=true] keep
execute if score #zs room matches 7 run setblock 14 205 33 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 15 204 10 minecraft:dark_oak_fence[east=true] keep
execute if score #zs room matches 7 run setblock 15 204 13 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 15 205 33 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 16 204 10 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 16 204 13 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 16 205 33 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 17 204 10 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 17 204 13 minecraft:dark_oak_fence[west=true] keep
execute if score #zs room matches 7 run setblock 17 205 33 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 18 204 10 minecraft:dark_oak_fence[west=true] keep
execute if score #zs room matches 7 run setblock 18 205 28 minecraft:dark_oak_fence[east=true] keep
execute if score #zs room matches 7 run setblock 18 205 33 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 19 205 28 minecraft:dark_oak_fence[west=true,south=true] keep
execute if score #zs room matches 7 run setblock 19 205 29 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 7 run setblock 19 205 30 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 7 run setblock 19 205 31 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 7 run setblock 19 205 32 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 7 run setblock 19 205 33 minecraft:dark_oak_fence[west=true,north=true] keep
execute if score #zs room matches 8 positioned 32 201 22 run function rlk:room/prop/i_sakura_big
execute if score #zs room matches 8 positioned 33 201 23 run function rlk:room/prop/i_petal
return 8
