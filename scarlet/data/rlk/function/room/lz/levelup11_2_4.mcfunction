# 구역 건설 (levelup11_2, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 20 19 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 21 19 208 39 minecraft:air
execute if score #zs room matches 1 run fill 1 209 21 19 209 39 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 40 19 200 59 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 40 0 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 40 19 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 59 18 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 40 18 208 58 minecraft:air
execute if score #zs room matches 2 run fill 1 209 40 18 209 58 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 39 201 0 39 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 21 201 0 38 209 0 minecraft:stone
execute if score #zs room matches 3 run fill 21 201 1 38 208 19 minecraft:air
execute if score #zs room matches 4 run fill 21 209 1 38 209 19 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 20 39 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 39 38 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 20 38 208 38 minecraft:air
execute if score #zs room matches 5 run fill 20 209 20 38 209 38 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 12 200 46 13 200 48 minecraft:gravel
execute if score #zs room matches 5 run fill 14 200 49 17 200 50 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 12 200 56 13 200 57 minecraft:gravel
execute if score #zs room matches 5 run fill 4 200 44 8 200 45 minecraft:packed_mud
execute if score #zs room matches 5 run fill 33 200 31 36 200 33 minecraft:gravel
execute if score #zs room matches 5 run fill 6 200 44 8 200 45 minecraft:moss_block
execute if score #zs room matches 5 run fill 22 200 19 23 200 20 minecraft:moss_block
execute if score #zs room matches 5 run fill 13 200 54 17 200 55 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 209 29 0 210 31 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 206 28 0 206 30 minecraft:tuff
execute if score #zs room matches 5 run fill 0 209 26 0 210 30 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 210 30 0 210 33 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 202 31 0 205 31 minecraft:tuff
execute if score #zs room matches 5 run fill 0 209 33 0 210 38 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 4 201 20 4 201 20 minecraft:moss_block
execute if score #zs room matches 5 run fill 6 208 20 6 208 20 minecraft:andesite
execute if score #zs room matches 5 run fill 8 205 20 13 206 20 minecraft:cobblestone
execute if score #zs room matches 5 run fill 18 206 20 18 208 20 minecraft:calcite
execute if score #zs room matches 5 run fill 0 201 45 0 202 45 minecraft:cobblestone
execute if score #zs room matches 5 run fill 0 205 54 0 207 56 minecraft:calcite
execute if score #zs room matches 5 run fill 0 201 40 0 210 40 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 0 210 54 0 210 58 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 201 45 0 202 48 minecraft:andesite
execute if score #zs room matches 5 run fill 19 209 45 19 210 48 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 206 46 19 209 48 minecraft:calcite
execute if score #zs room matches 5 run fill 19 206 47 19 209 52 minecraft:tuff
execute if score #zs room matches 5 run fill 19 210 52 19 210 54 minecraft:tuff
execute if score #zs room matches 5 run fill 9 204 59 9 205 59 minecraft:calcite
execute if score #zs room matches 5 run fill 2 201 59 7 202 59 minecraft:cobblestone
execute if score #zs room matches 5 run fill 7 201 59 7 210 59 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 1 201 59 1 210 59 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 20 209 13 20 210 15 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 201 10 20 210 10 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 20 210 0 20 210 4 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 209 13 39 210 14 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 205 1 39 206 5 minecraft:calcite
execute if score #zs room matches 5 run fill 39 210 7 39 210 8 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 29 202 0 33 204 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill 23 210 0 24 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 210 0 22 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 21 209 0 26 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 23 207 0 27 209 0 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 209 34 39 210 35 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 204 27 39 205 29 minecraft:calcite
execute if score #zs room matches 5 run fill 39 209 22 39 210 27 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 210 34 39 210 34 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 209 20 39 210 23 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 210 33 39 210 38 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 27 206 39 29 207 39 minecraft:andesite
execute if score #zs room matches 5 run fill 27 209 39 32 210 39 minecraft:cobblestone
execute if score #zs room matches 5 run fill 28 209 39 31 209 39 minecraft:moss_block
execute if score #zs room matches 5 run fill 23 204 39 26 205 39 minecraft:cobblestone
execute if score #zs room matches 5 run fill 26 207 39 29 209 39 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 20 19 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 21 19 210 39 minecraft:air
execute if score #zs room matches 5 run fill 0 210 40 0 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 19 210 40 19 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 59 18 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 40 18 210 58 minecraft:air
execute if score #zs room matches 5 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 0 38 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 1 38 210 19 minecraft:air
execute if score #zs room matches 5 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 39 38 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 20 38 210 38 minecraft:air
execute if score #zs room matches 6 run fill 25 201 1 26 201 2 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 2 27 201 4 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 3 26 201 3 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 6 26 201 6 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 7 25 201 7 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 8 24 201 8 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 9 22 201 9 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 20 32 201 24 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 21 27 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 22 26 201 28 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 22 36 201 28 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 25 29 201 25 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 25 32 201 30 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 26 28 201 30 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 27 31 201 30 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 28 5 201 34 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 28 30 201 30 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 29 4 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 29 35 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 30 2 201 30 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 30 34 201 30 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 31 1 201 32 minecraft:podzol
execute if score #zs room matches 6 run fill 15 201 34 23 201 34 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 35 9 201 35 minecraft:podzol
execute if score #zs room matches 6 run fill 13 201 35 14 201 35 minecraft:podzol
execute if score #zs room matches 6 run fill 19 201 35 20 201 35 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 35 24 201 35 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 36 2 201 37 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 36 9 201 36 minecraft:podzol
execute if score #zs room matches 6 run fill 13 201 36 13 201 41 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 36 24 201 38 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 37 4 201 37 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 37 8 201 37 minecraft:podzol
execute if score #zs room matches 6 run fill 10 201 37 12 201 41 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 38 5 201 38 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 38 9 201 42 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 39 8 201 41 minecraft:podzol
execute if score #zs room matches 6 run fill 14 201 40 18 201 40 minecraft:podzol
execute if score #zs room matches 6 run fill 14 201 41 14 201 41 minecraft:podzol
execute if score #zs room matches 6 run fill 18 201 41 18 201 41 minecraft:podzol
execute if score #zs room matches 6 run fill 10 201 42 11 201 43 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 1 24 201 5 minecraft:dirt
execute if score #zs room matches 6 run fill 21 202 1 24 202 5 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 3 25 201 3 minecraft:dirt
execute if score #zs room matches 6 run fill 25 202 3 25 202 3 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 6 23 201 6 minecraft:dirt
execute if score #zs room matches 6 run fill 21 202 6 23 202 6 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 7 21 201 7 minecraft:dirt
execute if score #zs room matches 6 run fill 21 202 7 21 202 7 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 31 2 201 35 minecraft:dirt
execute if score #zs room matches 6 run fill 2 202 31 2 202 35 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 32 4 201 34 minecraft:dirt
execute if score #zs room matches 6 run fill 4 202 32 4 202 34 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 33 1 201 33 minecraft:dirt
execute if score #zs room matches 6 run fill 1 202 33 1 202 33 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 35 3 201 36 minecraft:dirt
execute if score #zs room matches 6 run fill 3 202 35 3 202 36 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 35 5 201 37 minecraft:dirt
execute if score #zs room matches 6 run fill 5 202 35 5 202 37 minecraft:podzol
execute if score #zs room matches 6 run fill 15 201 35 18 201 35 minecraft:dirt
execute if score #zs room matches 6 run fill 15 202 35 18 202 35 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 35 21 201 38 minecraft:dirt
execute if score #zs room matches 6 run fill 21 202 35 21 202 38 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 36 4 201 36 minecraft:dirt
execute if score #zs room matches 6 run fill 4 202 36 4 202 36 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 36 7 201 36 minecraft:dirt
execute if score #zs room matches 6 run fill 6 202 36 7 202 36 minecraft:podzol
execute if score #zs room matches 6 run fill 14 201 36 14 201 39 minecraft:dirt
execute if score #zs room matches 6 run fill 14 202 36 14 202 39 minecraft:podzol
execute if score #zs room matches 6 run fill 18 201 36 20 201 38 minecraft:dirt
execute if score #zs room matches 6 run fill 18 202 36 20 202 38 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 36 23 201 38 minecraft:dirt
execute if score #zs room matches 6 run fill 22 202 36 23 202 38 minecraft:podzol
execute if score #zs room matches 6 run fill 15 201 39 19 201 39 minecraft:dirt
execute if score #zs room matches 6 run fill 15 202 39 19 202 39 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 32 3 202 34 minecraft:dirt
execute if score #zs room matches 6 run fill 3 203 32 3 203 34 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 35 4 202 35 minecraft:dirt
execute if score #zs room matches 6 run fill 4 203 35 4 203 35 minecraft:podzol
execute if score #zs room matches 6 run fill 15 201 36 17 202 38 minecraft:dirt
execute if score #zs room matches 6 run fill 15 203 36 17 203 38 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 4 26 206 5 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 25 207 4 26 207 5 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 1 38 206 3 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 33 207 1 38 207 3 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 25 31 207 26 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 30 208 25 31 208 26 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 27 30 207 27 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 30 208 27 30 208 27 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 26 29 207 27 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 29 208 26 29 208 27 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 30 4 207 31 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 3 208 30 4 208 31 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 34 1 207 37 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 1 208 34 1 208 37 minecraft:podzol
execute if score #zs room matches 6 run fill 10 201 54 11 207 55 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 10 208 54 11 208 55 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 55 9 207 56 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 9 208 55 9 208 56 minecraft:podzol
execute if score #zs room matches 6 run fill 10 201 56 10 207 56 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 10 208 56 10 208 56 minecraft:podzol
execute if score #zs room matches 6 run fill 20 186 11 27 199 16 minecraft:stone
execute if score #zs room matches 7 run fill 29 186 11 39 199 16 minecraft:stone
execute if score #zs room matches 8 run fill 34 186 15 39 199 20 minecraft:stone
execute if score #zs room matches 8 run fill 21 186 12 26 186 15 minecraft:dirt
execute if score #zs room matches 8 run fill 21 187 12 26 188 15 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill 21 189 12 26 201 15 minecraft:air
execute if score #zs room matches 8 run fill 30 186 12 38 186 15 minecraft:dirt
execute if score #zs room matches 8 run fill 30 187 12 38 188 15 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill 30 189 12 38 201 15 minecraft:air
execute if score #zs room matches 9 run fill 35 186 16 38 186 19 minecraft:dirt
execute if score #zs room matches 9 run fill 35 187 16 38 188 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill 35 189 16 38 201 19 minecraft:air
execute if score #zs room matches 9 positioned 29 202 20 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned 8 201 51 run function rlk:room/prop/i_pillar
execute if score #zs room matches 9 positioned 22 201 31 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 9 positioned 15 201 58 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned 28 201 31 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 9 positioned 15 201 45 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned 11 202 38 run function rlk:room/prop/i_pillar
execute if score #zs room matches 9 positioned 25 201 20 run function rlk:room/prop/i_torii_z
execute if score #zs room matches 9 positioned 18 201 30 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned 8 201 43 run function rlk:room/prop/i_rock
execute if score #zs room matches 9 positioned 21 201 26 run function rlk:room/prop/i_rock
execute if score #zs room matches 9 positioned 22 201 21 run function rlk:room/prop/i_sakura
execute if score #zs room matches 9 positioned 28 201 8 run function rlk:room/prop/i_rock
execute if score #zs room matches 9 positioned 28 201 35 run function rlk:room/prop/i_lantern
execute if score #zs room matches 9 positioned 34 201 33 run function rlk:room/prop/i_sakura
execute if score #zs room matches 9 positioned 27 202 28 run function rlk:room/prop/i_pillar
execute if score #zs room matches 9 positioned 26 201 32 run function rlk:room/prop/i_torii_z
execute if score #zs room matches 9 positioned 4 201 45 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 8 201 22 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 26 202 22 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 35 201 14 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 27 201 33 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 22 202 7 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 12 201 34 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 28 201 32 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 12 201 21 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned 23 203 2 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 20 201 20 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 13 201 57 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 5 201 40 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 8 201 42 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 13 201 25 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 29 201 8 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 15 201 25 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 1 201 49 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 13 201 42 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 4 201 25 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 15 201 26 run function rlk:room/prop/i_flower
execute if score #zs room matches 9 positioned 22 201 13 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 7 201 57 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 18 201 46 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 4 201 50 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 32 202 24 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 23 201 21 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 positioned 17 204 38 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 36 201 30 run function rlk:room/prop/i_grass
execute if score #zs room matches 9 positioned 36 201 30 run function rlk:room/prop/i_petal
execute if score #zs room matches 9 run setblock 1 209 35 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 1 209 36 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 4 209 31 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 9 209 56 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 10 209 55 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 11 209 54 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 25 208 5 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 26 208 4 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 26 208 5 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 29 209 26 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 29 209 27 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 30 209 26 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 30 209 27 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 31 209 25 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 33 208 2 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 34 208 1 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 34 208 2 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 35 208 2 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 35 208 3 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 36 208 2 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 37 208 3 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 38 208 1 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 38 208 2 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 38 208 3 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 10 positioned 17 201 28 run function rlk:room/prop/i_sakura_big
execute if score #zs room matches 10 positioned 34 201 8 run function rlk:room/prop/i_sakura_big
return 10
