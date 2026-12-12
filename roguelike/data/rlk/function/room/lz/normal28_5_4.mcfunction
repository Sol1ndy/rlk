# 구역 건설 (normal28_5, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 20 19 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 39 19 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 21 19 208 38 minecraft:air
execute if score #zs room matches 1 run fill 1 209 21 19 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 39 201 0 39 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 0 38 209 0 minecraft:stone
execute if score #zs room matches 3 run fill 21 201 1 38 208 19 minecraft:air
execute if score #zs room matches 3 run fill 21 209 1 38 209 19 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 3 run fill 39 201 20 39 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 20 38 208 39 minecraft:air
execute if score #zs room matches 4 run fill 20 209 20 38 209 39 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 20 200 40 39 200 59 minecraft:podzol
execute if score #zs room matches 4 run fill 20 201 40 20 209 59 minecraft:stone
execute if score #zs room matches 4 run fill 39 201 40 39 209 59 minecraft:stone
execute if score #zs room matches 5 run fill 21 201 59 38 209 59 minecraft:stone
execute if score #zs room matches 5 run fill 21 201 40 38 208 58 minecraft:air
execute if score #zs room matches 5 run fill 21 209 40 38 209 58 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 14 200 24 17 200 27 minecraft:moss_block
execute if score #zs room matches 5 run fill 33 200 42 37 200 45 minecraft:packed_mud
execute if score #zs room matches 5 run fill 32 200 11 34 200 13 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 11 200 26 14 200 29 minecraft:packed_mud
execute if score #zs room matches 5 run fill 36 200 56 37 200 57 minecraft:gravel
execute if score #zs room matches 5 run fill 0 210 23 0 210 26 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 203 30 0 203 33 minecraft:tuff
execute if score #zs room matches 5 run fill 0 202 26 0 204 29 minecraft:calcite
execute if score #zs room matches 5 run fill 0 209 24 0 210 29 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 201 30 0 210 30 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 14 207 20 16 210 20 minecraft:cobblestone
execute if score #zs room matches 5 run fill 16 210 20 19 210 20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 13 201 20 13 210 20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 2 201 20 2 210 20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 0 210 39 4 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 209 39 5 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 9 209 39 11 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 1 210 39 5 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 14 201 39 14 210 39 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 20 202 18 20 204 19 minecraft:tuff
execute if score #zs room matches 5 run fill 20 206 9 20 209 14 minecraft:tuff
execute if score #zs room matches 5 run fill 20 209 5 20 210 8 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 208 15 20 210 18 minecraft:andesite
execute if score #zs room matches 5 run fill 20 201 14 20 202 16 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 201 11 20 202 15 minecraft:andesite
execute if score #zs room matches 5 run fill 39 210 10 39 210 13 minecraft:tuff
execute if score #zs room matches 5 run fill 39 209 14 39 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 209 1 39 210 4 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 209 11 39 210 14 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 25 207 0 29 210 0 minecraft:andesite
execute if score #zs room matches 5 run fill 31 209 0 36 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 26 210 0 29 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 24 203 0 28 203 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 203 37 39 203 38 minecraft:andesite
execute if score #zs room matches 5 run fill 39 206 32 39 206 33 minecraft:calcite
execute if score #zs room matches 5 run fill 20 201 49 20 202 49 minecraft:tuff
execute if score #zs room matches 5 run fill 20 202 51 20 202 55 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 203 57 20 206 58 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 209 50 39 209 52 minecraft:andesite
execute if score #zs room matches 5 run fill 39 204 44 39 204 47 minecraft:calcite
execute if score #zs room matches 5 run fill 39 204 52 39 207 56 minecraft:moss_block
execute if score #zs room matches 6 run fill 39 201 55 39 210 55 minecraft:stripped_dark_oak_log
execute if score #zs room matches 6 run fill 39 209 51 39 210 51 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 6 run fill 39 209 52 39 210 56 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 6 run fill 33 209 59 38 210 59 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 6 run fill 28 209 59 28 210 59 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 6 run fill 23 210 59 23 210 59 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 6 run fill 25 205 59 26 208 59 minecraft:andesite
execute if score #zs room matches 6 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 1 210 20 19 210 20 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 1 210 39 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 1 210 21 19 210 38 minecraft:air
execute if score #zs room matches 6 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 21 210 0 38 210 0 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 21 210 1 38 210 19 minecraft:air
execute if score #zs room matches 6 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 20 210 20 38 210 39 minecraft:air
execute if score #zs room matches 6 run fill 20 210 40 20 210 59 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 39 210 40 39 210 59 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 21 210 59 38 210 59 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 21 210 40 38 210 58 minecraft:air
execute if score #zs room matches 6 run fill 33 201 7 38 201 8 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 10 31 201 11 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 11 28 201 12 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 12 27 201 12 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 12 31 201 18 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 17 30 201 18 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 17 34 201 17 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 18 33 201 18 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 21 29 201 22 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 22 31 201 22 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 23 27 201 23 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 23 32 201 23 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 24 26 201 25 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 24 32 201 25 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 25 25 201 25 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 25 31 201 25 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 25 33 201 25 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 26 21 201 27 minecraft:podzol
execute if score #zs room matches 6 run fill 19 201 27 20 201 27 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 27 22 201 33 minecraft:podzol
execute if score #zs room matches 6 run fill 18 201 28 19 201 28 minecraft:podzol
execute if score #zs room matches 6 run fill 18 201 29 18 201 32 minecraft:podzol
execute if score #zs room matches 6 run fill 17 201 30 17 201 30 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 32 8 201 32 minecraft:podzol
execute if score #zs room matches 6 run fill 19 201 32 19 201 33 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 33 3 201 33 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 33 9 201 33 minecraft:podzol
execute if score #zs room matches 6 run fill 20 201 33 21 201 33 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 34 2 201 38 minecraft:podzol
execute if score #zs room matches 6 run fill 10 201 34 10 201 38 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 34 21 201 34 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 47 22 201 49 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 50 38 201 52 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 53 26 201 53 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 53 38 201 54 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 54 25 201 54 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 54 28 201 54 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 55 24 201 55 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 55 29 201 55 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 55 37 201 55 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 56 23 201 58 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 56 29 201 58 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 57 22 201 57 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 57 30 201 57 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 12 30 201 12 minecraft:dirt
execute if score #zs room matches 6 run fill 29 202 12 30 202 12 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 13 30 201 16 minecraft:dirt
execute if score #zs room matches 6 run fill 30 202 13 30 202 16 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 20 28 201 20 minecraft:dirt
execute if score #zs room matches 6 run fill 28 202 20 28 202 20 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 23 30 201 24 minecraft:dirt
execute if score #zs room matches 6 run fill 28 202 23 30 202 24 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 24 27 201 24 minecraft:dirt
execute if score #zs room matches 6 run fill 27 202 24 27 202 24 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 24 31 201 24 minecraft:dirt
execute if score #zs room matches 6 run fill 31 202 24 31 202 24 minecraft:podzol
execute if score #zs room matches 6 run fill 20 201 28 21 201 32 minecraft:dirt
execute if score #zs room matches 6 run fill 20 202 28 21 202 32 minecraft:podzol
execute if score #zs room matches 6 run fill 19 201 29 19 201 31 minecraft:dirt
execute if score #zs room matches 6 run fill 19 202 29 19 202 31 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 33 8 201 33 minecraft:dirt
execute if score #zs room matches 6 run fill 4 202 33 8 202 33 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 34 4 201 34 minecraft:dirt
execute if score #zs room matches 6 run fill 3 202 34 4 202 34 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 34 9 201 34 minecraft:dirt
execute if score #zs room matches 6 run fill 8 202 34 9 202 34 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 35 3 201 38 minecraft:dirt
execute if score #zs room matches 6 run fill 3 202 35 3 202 38 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 35 9 201 38 minecraft:dirt
execute if score #zs room matches 6 run fill 9 202 35 9 202 38 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 38 4 201 38 minecraft:dirt
execute if score #zs room matches 6 run fill 4 202 38 4 202 38 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 38 8 201 38 minecraft:dirt
execute if score #zs room matches 6 run fill 8 202 38 8 202 38 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 48 23 201 48 minecraft:dirt
execute if score #zs room matches 6 run fill 23 202 48 23 202 48 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 56 25 201 58 minecraft:dirt
execute if score #zs room matches 6 run fill 24 202 56 25 202 58 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 56 28 201 58 minecraft:dirt
execute if score #zs room matches 6 run fill 27 202 56 28 202 58 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 57 26 201 58 minecraft:dirt
execute if score #zs room matches 6 run fill 26 202 57 26 202 58 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 47 23 201 47 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 23 202 47 23 202 47 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 20 27 201 20 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 27 202 20 27 202 20 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 20 29 201 20 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 29 202 20 29 202 20 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 49 23 201 49 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 23 202 49 23 202 49 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 19 28 202 19 minecraft:dirt
execute if score #zs room matches 6 run fill 28 203 19 28 203 19 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 34 7 202 38 minecraft:dirt
execute if score #zs room matches 6 run fill 5 203 34 7 203 38 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 35 4 202 37 minecraft:dirt
execute if score #zs room matches 6 run fill 4 203 35 4 203 37 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 35 8 202 37 minecraft:dirt
execute if score #zs room matches 6 run fill 8 203 35 8 203 37 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 48 24 202 48 minecraft:dirt
execute if score #zs room matches 6 run fill 24 203 48 24 203 48 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 19 27 202 19 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 27 203 19 27 203 19 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 19 29 202 19 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 29 203 19 29 203 19 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 47 24 202 47 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 24 203 47 24 203 47 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 49 24 202 49 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 24 203 49 24 203 49 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 13 26 203 13 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 25 204 13 26 204 13 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 14 29 203 15 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 27 204 14 29 204 15 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 18 26 203 18 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 25 204 18 26 204 18 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 47 29 203 47 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 27 204 47 29 204 47 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 13 29 203 13 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 27 204 13 29 204 13 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 14 26 203 17 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 25 204 14 26 204 17 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 16 29 203 18 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 27 204 16 29 204 18 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 47 26 203 51 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 25 204 47 26 204 51 minecraft:podzol
execute if score #zs room matches 7 run fill 27 201 48 29 203 51 minecraft:stone_bricks
execute if score #zs room matches 7 run fill 27 204 48 29 204 51 minecraft:podzol
execute if score #zs room matches 7 run fill 1 201 23 2 205 25 minecraft:mossy_stone_bricks
execute if score #zs room matches 7 run fill 1 206 23 2 206 25 minecraft:podzol
execute if score #zs room matches 7 run fill 24 201 8 25 205 9 minecraft:stone_bricks
execute if score #zs room matches 7 run fill 24 206 8 25 206 9 minecraft:podzol
execute if score #zs room matches 7 run fill 21 201 40 22 205 42 minecraft:stone_bricks
execute if score #zs room matches 7 run fill 21 206 40 22 206 42 minecraft:podzol
execute if score #zs room matches 7 run fill 33 201 53 33 207 53 minecraft:mossy_stone_bricks
execute if score #zs room matches 7 run fill 33 208 53 33 208 53 minecraft:podzol
execute if score #zs room matches 7 run fill 27 201 55 27 207 55 minecraft:mossy_stone_bricks
execute if score #zs room matches 7 run fill 27 208 55 27 208 55 minecraft:podzol
execute if score #zs room matches 7 run fill 34 201 23 35 207 24 minecraft:stone_bricks
execute if score #zs room matches 7 run fill 34 208 23 35 208 24 minecraft:podzol
execute if score #zs room matches 7 run fill 32 201 53 32 207 54 minecraft:stone_bricks
execute if score #zs room matches 7 run fill 32 208 53 32 208 54 minecraft:podzol
execute if score #zs room matches 7 run fill 26 201 54 26 207 56 minecraft:stone_bricks
execute if score #zs room matches 7 run fill 26 208 54 26 208 56 minecraft:podzol
execute if score #zs room matches 7 run fill 33 201 54 33 207 54 minecraft:stone_bricks
execute if score #zs room matches 7 run fill 33 208 54 33 208 54 minecraft:podzol
execute if score #zs room matches 7 run fill 25 201 55 25 207 55 minecraft:stone_bricks
execute if score #zs room matches 7 run fill 25 208 55 25 208 55 minecraft:podzol
execute if score #zs room matches 7 positioned 34 201 15 run function rlk:room/prop/i_house_b_r3
execute if score #zs room matches 7 positioned 34 201 46 run function rlk:room/prop/i_house_a_r3
execute if score #zs room matches 7 positioned 22 201 25 run function rlk:room/prop/i_pillar
execute if score #zs room matches 7 positioned 26 205 47 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 7 positioned 21 203 32 run function rlk:room/prop/i_pillar
execute if score #zs room matches 7 positioned 29 203 23 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 7 positioned 28 201 10 run function rlk:room/prop/i_pillar
execute if score #zs room matches 7 positioned 12 201 33 run function rlk:room/prop/i_lantern
execute if score #zs room matches 7 positioned 30 201 7 run function rlk:room/prop/i_pillar
execute if score #zs room matches 7 positioned 35 201 46 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 31 201 45 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 24 203 56 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 2 202 37 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 24 201 35 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 2 201 27 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 14 201 32 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 7 204 36 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 37 201 29 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 27 203 24 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 23 201 7 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 16 201 37 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 19 201 37 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 30 203 16 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 24 201 21 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 25 205 18 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned 21 201 37 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned 25 201 22 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned 24 201 21 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 35 201 42 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 24 201 13 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 29 202 57 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 33 201 30 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 11 201 36 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 22 202 32 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 8 201 30 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 30 202 10 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 8 201 27 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 31 202 18 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 32 202 50 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 5 201 22 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 8 203 34 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned 31 201 28 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 29 201 36 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 21 201 50 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 30 201 31 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 16 201 38 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 run setblock 1 207 23 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 1 207 25 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 2 207 23 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 2 207 24 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 2 207 25 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 21 207 40 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 21 207 41 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 22 207 40 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 22 207 41 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 24 207 8 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 25 207 8 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 25 209 55 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 26 209 54 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 26 209 55 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 26 209 56 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 27 209 55 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 32 209 53 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 32 209 54 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 33 209 53 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 34 209 23 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 34 209 24 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 35 209 23 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 25 205 13 minecraft:dark_oak_fence[east=true,south=true] keep
execute if score #zs room matches 7 run setblock 25 205 14 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 7 run setblock 25 205 15 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 7 run setblock 25 205 16 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 7 run setblock 25 205 17 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 7 run setblock 25 205 18 minecraft:dark_oak_fence[east=true,north=true] keep
execute if score #zs room matches 7 run setblock 25 205 50 minecraft:dark_oak_fence[south=true] keep
execute if score #zs room matches 7 run setblock 25 205 51 minecraft:dark_oak_fence[east=true,north=true] keep
execute if score #zs room matches 7 run setblock 26 205 13 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 26 205 18 minecraft:dark_oak_fence[west=true] keep
execute if score #zs room matches 7 run setblock 26 205 51 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 27 205 13 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 27 205 51 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 28 205 13 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 28 205 51 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 7 run setblock 29 205 13 minecraft:dark_oak_fence[west=true,south=true] keep
execute if score #zs room matches 7 run setblock 29 205 14 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 7 run setblock 29 205 15 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 7 run setblock 29 205 16 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 7 run setblock 29 205 17 minecraft:dark_oak_fence[north=true] keep
execute if score #zs room matches 7 run setblock 29 205 48 minecraft:dark_oak_fence[south=true] keep
execute if score #zs room matches 7 run setblock 29 205 49 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 7 run setblock 29 205 50 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 7 run setblock 29 205 51 minecraft:dark_oak_fence[west=true,north=true] keep
execute if score #zs room matches 8 positioned 27 201 39 run function rlk:room/prop/i_sakura_big
execute if score #zs room matches 8 positioned 27 201 39 run function rlk:room/prop/i_flower
return 8
