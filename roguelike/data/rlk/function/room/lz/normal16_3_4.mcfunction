# 구역 건설 (normal16_3, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 -20 39 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -20 38 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -19 38 208 -1 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -19 38 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 0 39 208 19 minecraft:air
execute if score #zs room matches 2 run fill 21 209 0 39 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 3 run fill 20 201 20 20 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 39 201 20 39 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 21 201 39 38 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 21 201 20 38 208 38 minecraft:air
execute if score #zs room matches 3 run fill 21 209 20 38 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 0 59 200 19 minecraft:podzol
execute if score #zs room matches 4 run fill 59 201 0 59 209 19 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 0 58 209 0 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 19 58 209 19 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 1 58 208 18 minecraft:air
execute if score #zs room matches 4 run fill 40 209 1 58 209 18 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 51 200 9 55 200 12 minecraft:packed_mud
execute if score #zs room matches 5 run fill 46 200 6 47 200 9 minecraft:moss_block
execute if score #zs room matches 5 run fill 26 200 -3 27 200 0 minecraft:gravel
execute if score #zs room matches 5 run fill 48 200 5 52 200 7 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 47 200 4 48 200 7 minecraft:packed_mud
execute if score #zs room matches 5 run fill 33 200 -12 36 200 -10 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 36 200 -15 38 200 -12 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 36 200 -19 37 200 -16 minecraft:moss_block
execute if score #zs room matches 5 run fill 24 200 -17 27 200 -14 minecraft:gravel
execute if score #zs room matches 5 run fill 37 200 34 38 200 37 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 37 200 13 38 200 14 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 24 200 10 27 200 12 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 22 200 10 24 200 11 minecraft:gravel
execute if score #zs room matches 5 run fill 24 200 -2 27 200 -1 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 54 200 4 56 200 7 minecraft:gravel
execute if score #zs room matches 5 run fill 20 209 -11 20 210 -9 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 210 -9 20 210 -6 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 210 -6 20 210 -3 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 208 -10 20 210 -6 minecraft:calcite
execute if score #zs room matches 5 run fill 39 207 -20 39 209 -18 minecraft:andesite
execute if score #zs room matches 5 run fill 39 210 -12 39 210 -12 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 201 -9 39 201 -6 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 208 -2 39 210 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 208 -11 39 210 -6 minecraft:tuff
execute if score #zs room matches 5 run fill 39 201 -9 39 210 -9 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 33 203 -20 36 203 -20 minecraft:andesite
execute if score #zs room matches 5 run fill 32 203 -20 32 203 -20 minecraft:cobblestone
execute if score #zs room matches 5 run fill 33 201 -20 36 202 -20 minecraft:cobblestone
execute if score #zs room matches 5 run fill 31 209 -20 33 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 208 1 20 210 3 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 210 17 20 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 204 13 20 205 18 minecraft:calcite
execute if score #zs room matches 5 run fill 20 206 9 20 208 10 minecraft:calcite
execute if score #zs room matches 5 run fill 20 201 5 20 210 5 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 20 210 14 20 210 15 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 209 34 20 210 37 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 201 36 20 201 37 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 201 32 20 203 33 minecraft:andesite
execute if score #zs room matches 5 run fill 20 209 34 20 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 201 27 20 210 27 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 39 205 36 39 205 38 minecraft:calcite
execute if score #zs room matches 5 run fill 39 206 26 39 209 28 minecraft:tuff
execute if score #zs room matches 5 run fill 39 201 32 39 210 32 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 39 210 27 39 210 32 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 24 208 39 28 210 39 minecraft:calcite
execute if score #zs room matches 5 run fill 31 210 39 31 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 210 39 23 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 26 210 39 29 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 23 210 39 28 210 39 minecraft:cobblestone
execute if score #zs room matches 5 run fill 31 209 39 32 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 203 12 59 203 15 minecraft:andesite
execute if score #zs room matches 5 run fill 59 210 12 59 210 15 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 209 10 59 210 14 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 56 207 0 58 210 0 minecraft:andesite
execute if score #zs room matches 5 run fill 52 201 0 56 201 0 minecraft:andesite
execute if score #zs room matches 5 run fill 47 201 0 47 210 0 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 50 210 0 54 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 52 201 0 55 202 0 minecraft:andesite
execute if score #zs room matches 5 run fill 55 204 0 59 206 0 minecraft:andesite
execute if score #zs room matches 5 run fill 42 210 19 43 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 49 205 19 51 208 19 minecraft:calcite
execute if score #zs room matches 5 run fill 46 201 19 46 210 19 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 44 208 19 47 210 19 minecraft:andesite
execute if score #zs room matches 5 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -20 38 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -19 38 210 -1 minecraft:air
execute if score #zs room matches 5 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 0 39 210 19 minecraft:air
execute if score #zs room matches 5 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 39 38 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 20 38 210 38 minecraft:air
execute if score #zs room matches 5 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 0 58 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 19 58 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 1 58 210 18 minecraft:air
execute if score #zs room matches 5 run fill 26 201 -12 30 201 -12 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 -11 26 201 -4 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -11 31 201 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -10 32 201 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -5 31 201 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -4 28 201 -4 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -4 30 201 -4 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 4 37 201 4 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 5 34 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 5 37 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 6 35 201 12 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 8 41 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 9 41 201 10 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 11 40 201 11 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 12 39 201 12 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 13 50 201 14 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 15 48 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 15 50 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 22 27 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 23 34 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 24 35 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 25 26 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 25 28 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 25 36 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 26 37 201 32 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 31 35 201 31 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 32 27 201 34 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -11 30 201 -11 minecraft:dirt
execute if score #zs room matches 5 run fill 27 202 -11 30 202 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -10 27 201 -5 minecraft:dirt
execute if score #zs room matches 5 run fill 27 202 -10 27 202 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -10 31 201 -10 minecraft:dirt
execute if score #zs room matches 5 run fill 30 202 -10 31 202 -10 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -9 31 201 -6 minecraft:dirt
execute if score #zs room matches 5 run fill 31 202 -9 31 202 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -6 30 201 -6 minecraft:dirt
execute if score #zs room matches 5 run fill 30 202 -6 30 202 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 5 36 201 5 minecraft:dirt
execute if score #zs room matches 5 run fill 35 202 5 36 202 5 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 6 36 201 11 minecraft:dirt
execute if score #zs room matches 5 run fill 36 202 6 36 202 11 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 8 37 201 8 minecraft:dirt
execute if score #zs room matches 5 run fill 37 202 8 37 202 8 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 9 40 201 9 minecraft:dirt
execute if score #zs room matches 5 run fill 38 202 9 40 202 9 minecraft:podzol
execute if score #zs room matches 5 run fill 39 201 10 40 201 10 minecraft:dirt
execute if score #zs room matches 5 run fill 39 202 10 40 202 10 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 11 39 201 11 minecraft:dirt
execute if score #zs room matches 5 run fill 37 202 11 39 202 11 minecraft:podzol
execute if score #zs room matches 5 run fill 49 201 15 49 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill 49 202 15 49 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 23 28 201 24 minecraft:dirt
execute if score #zs room matches 5 run fill 28 202 23 28 202 24 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 26 28 201 30 minecraft:dirt
execute if score #zs room matches 5 run fill 28 202 26 28 202 30 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 26 34 201 27 minecraft:dirt
execute if score #zs room matches 5 run fill 34 202 26 34 202 27 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 27 33 201 28 minecraft:dirt
execute if score #zs room matches 5 run fill 29 202 27 33 202 28 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 28 27 201 30 minecraft:dirt
execute if score #zs room matches 5 run fill 27 202 28 27 202 30 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 28 35 201 28 minecraft:dirt
execute if score #zs room matches 5 run fill 35 202 28 35 202 28 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 29 32 201 30 minecraft:dirt
execute if score #zs room matches 5 run fill 29 202 29 32 202 30 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 30 33 201 30 minecraft:dirt
execute if score #zs room matches 5 run fill 33 202 30 33 202 30 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 30 35 201 30 minecraft:dirt
execute if score #zs room matches 5 run fill 35 202 30 35 202 30 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 22 28 201 22 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 28 202 22 28 202 22 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -10 29 202 -7 minecraft:dirt
execute if score #zs room matches 5 run fill 28 203 -10 29 203 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -9 30 202 -7 minecraft:dirt
execute if score #zs room matches 5 run fill 30 203 -9 30 203 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -6 28 202 -6 minecraft:dirt
execute if score #zs room matches 5 run fill 28 203 -6 28 203 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 9 37 202 10 minecraft:dirt
execute if score #zs room matches 5 run fill 37 203 9 37 203 10 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 10 38 202 10 minecraft:dirt
execute if score #zs room matches 5 run fill 38 203 10 38 203 10 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 24 32 202 26 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 30 203 24 32 203 26 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 22 33 202 23 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 29 203 22 33 203 23 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 24 29 202 26 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 29 203 24 29 203 26 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 24 33 202 26 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 33 203 24 33 203 26 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 16 22 206 20 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 21 207 16 22 207 20 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -6 29 207 -4 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 29 208 -6 29 208 -4 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -5 28 207 -5 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 28 208 -5 28 208 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -5 30 207 -5 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 30 208 -5 30 208 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 28 34 207 30 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 34 208 28 34 208 30 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 29 33 207 29 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 33 208 29 33 208 29 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 29 35 207 29 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 35 208 29 35 208 29 minecraft:podzol
execute if score #zs room matches 5 run fill 20 186 -1 27 199 5 minecraft:stone
execute if score #zs room matches 5 run fill 39 186 0 46 199 6 minecraft:stone
execute if score #zs room matches 5 run fill 52 186 0 56 199 6 minecraft:stone
execute if score #zs room matches 6 run fill 52 186 8 56 199 19 minecraft:stone
execute if score #zs room matches 7 run fill 21 186 0 26 186 4 minecraft:dirt
execute if score #zs room matches 8 run fill 21 187 0 26 188 4 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill 21 189 0 26 201 4 minecraft:air
execute if score #zs room matches 9 run fill 40 186 1 45 186 5 minecraft:dirt
execute if score #zs room matches 9 run fill 40 187 1 45 188 5 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill 40 189 1 45 201 5 minecraft:air
execute if score #zs room matches 9 run fill 53 186 1 55 186 5 minecraft:dirt
execute if score #zs room matches 9 run fill 53 187 1 55 188 5 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill 53 189 1 55 201 5 minecraft:air
execute if score #zs room matches 9 run fill 53 186 9 55 186 18 minecraft:dirt
execute if score #zs room matches 9 run fill 53 187 9 55 188 18 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill 53 189 9 55 201 18 minecraft:air
execute if score #zs room matches 10 positioned 32 201 -16 run function rlk:room/prop/i_shop_r2
execute if score #zs room matches 10 positioned 31 201 34 run function rlk:room/prop/i_house_a
execute if score #zs room matches 10 positioned 43 201 14 run function rlk:room/prop/i_house_a
execute if score #zs room matches 10 positioned 25 201 22 run function rlk:room/prop/i_pillar
execute if score #zs room matches 10 positioned 32 201 19 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 10 positioned 26 202 25 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned 29 201 5 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned 36 201 -6 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned 21 201 36 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 10 positioned 36 201 23 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned 28 203 26 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned 28 203 -11 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned 38 201 17 run function rlk:room/prop/i_pillar
execute if score #zs room matches 10 positioned 36 201 16 run function rlk:room/prop/i_torii_z
execute if score #zs room matches 10 positioned 35 201 -19 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 10 positioned 38 201 26 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned 28 201 36 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 10 positioned 25 201 -9 run function rlk:room/prop/i_pillar
execute if score #zs room matches 10 positioned 30 201 -13 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned 28 203 29 run function rlk:room/prop/i_pillar
execute if score #zs room matches 10 positioned 23 201 8 run function rlk:room/prop/i_lantern
execute if score #zs room matches 10 positioned 52 201 5 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 25 201 12 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned 30 201 -18 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned 29 201 6 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned 28 201 7 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 38 204 10 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 31 201 16 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned 24 201 -16 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 37 201 -13 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 51 201 8 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 32 201 3 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned 26 202 29 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 24 201 24 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned 28 201 19 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned 22 201 -4 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned 36 201 34 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned 38 201 4 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 28 201 21 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned 44 201 5 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 36 201 13 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 58 201 3 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 29 201 20 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 43 201 14 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned 26 201 7 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned 36 201 13 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 57 201 11 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned 25 201 -15 run function rlk:room/prop/i_grass
execute if score #zs room matches 10 positioned 58 201 2 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 32 201 -17 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 26 201 9 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 28 201 10 run function rlk:room/prop/i_flower
execute if score #zs room matches 10 positioned 31 201 35 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 58 201 16 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 positioned 34 201 -9 run function rlk:room/prop/i_petal
execute if score #zs room matches 10 run setblock 21 208 16 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 21 208 18 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 21 208 19 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 21 208 20 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 22 208 16 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 22 208 19 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 28 209 -5 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 29 209 -6 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 29 209 -5 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 29 209 -4 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 30 209 -5 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 34 209 28 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 34 209 29 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 29 204 25 minecraft:dark_oak_fence[] keep
execute if score #zs room matches 10 run setblock 30 204 22 minecraft:dark_oak_fence[east=true] keep
execute if score #zs room matches 10 run setblock 31 204 22 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 10 run setblock 32 204 22 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 10 run setblock 33 204 22 minecraft:dark_oak_fence[west=true,south=true] keep
execute if score #zs room matches 10 run setblock 33 204 23 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 10 run setblock 33 204 24 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 10 run setblock 33 204 25 minecraft:dark_oak_fence[north=true] keep
execute if score #zs room matches 11 positioned 31 201 0 run function rlk:room/prop/i_sakura_big
execute if score #zs room matches 11 positioned 49 201 9 run function rlk:room/prop/i_sakura_big
execute if score #zs room matches 11 positioned 30 201 3 run function rlk:room/prop/i_sakura
execute if score #zs room matches 11 positioned 32 201 4 run function rlk:room/prop/i_grass
return 11
