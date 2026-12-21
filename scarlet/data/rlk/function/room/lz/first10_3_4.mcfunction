# 구역 건설 (first10_3, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 20 19 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 21 19 208 39 minecraft:air
execute if score #zs room matches 1 run fill 1 209 21 19 209 39 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 40 19 200 59 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 40 0 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 59 19 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 40 19 208 58 minecraft:air
execute if score #zs room matches 2 run fill 1 209 40 19 209 58 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 3 run fill 39 201 20 39 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 20 38 209 20 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 21 38 208 39 minecraft:air
execute if score #zs room matches 3 run fill 20 209 21 38 209 39 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 20 200 40 39 200 59 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 40 39 209 59 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 59 38 209 59 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 40 38 208 58 minecraft:air
execute if score #zs room matches 4 run fill 20 209 40 38 209 58 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 1 200 45 5 200 46 minecraft:moss_block
execute if score #zs room matches 5 run fill 12 200 39 14 200 42 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 11 200 28 13 200 29 minecraft:gravel
execute if score #zs room matches 5 run fill 9 200 22 13 200 23 minecraft:gravel
execute if score #zs room matches 5 run fill 1 200 45 3 200 46 minecraft:moss_block
execute if score #zs room matches 5 run fill 34 200 23 35 200 25 minecraft:moss_block
execute if score #zs room matches 5 run fill 19 200 32 22 200 33 minecraft:moss_block
execute if score #zs room matches 5 run fill 19 200 37 20 200 38 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 36 200 29 38 200 31 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 19 200 50 23 200 51 minecraft:packed_mud
execute if score #zs room matches 5 run fill 0 205 21 0 206 21 minecraft:andesite
execute if score #zs room matches 5 run fill 0 209 20 0 210 25 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 201 24 0 204 28 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 210 29 0 210 30 minecraft:andesite
execute if score #zs room matches 5 run fill 0 209 27 0 210 28 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 14 210 20 18 210 20 minecraft:andesite
execute if score #zs room matches 5 run fill 8 201 20 8 210 20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 17 210 20 18 210 20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 209 43 0 210 45 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 205 53 0 206 55 minecraft:calcite
execute if score #zs room matches 5 run fill 0 201 42 0 210 42 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 0 201 43 0 201 45 minecraft:andesite
execute if score #zs room matches 5 run fill 0 201 41 0 210 41 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 13 201 59 16 201 59 minecraft:andesite
execute if score #zs room matches 5 run fill 13 209 59 16 210 59 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 3 201 59 3 210 59 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 0 204 59 0 205 59 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 209 34 39 210 37 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 208 23 39 208 26 minecraft:andesite
execute if score #zs room matches 5 run fill 39 205 22 39 205 26 minecraft:moss_block
execute if score #zs room matches 5 run fill 26 204 20 29 205 20 minecraft:moss_block
execute if score #zs room matches 5 run fill 26 210 20 26 210 20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 201 20 25 203 20 minecraft:moss_block
execute if score #zs room matches 5 run fill 25 201 20 25 210 20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 30 205 20 31 205 20 minecraft:andesite
execute if score #zs room matches 5 run fill 39 209 41 39 210 41 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 209 55 39 210 59 minecraft:calcite
execute if score #zs room matches 5 run fill 39 205 58 39 208 59 minecraft:calcite
execute if score #zs room matches 5 run fill 39 201 44 39 203 49 minecraft:tuff
execute if score #zs room matches 5 run fill 27 206 59 28 209 59 minecraft:moss_block
execute if score #zs room matches 5 run fill 22 210 59 23 210 59 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 21 209 59 21 210 59 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 20 19 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 21 19 210 39 minecraft:air
execute if score #zs room matches 5 run fill 0 210 40 0 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 59 19 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 40 19 210 58 minecraft:air
execute if score #zs room matches 5 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 20 38 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 21 38 210 39 minecraft:air
execute if score #zs room matches 5 run fill 39 210 40 39 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 59 38 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 40 38 210 58 minecraft:air
execute if score #zs room matches 5 run fill 4 201 21 6 201 21 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 21 18 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 21 23 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 25 19 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 26 20 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 26 25 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 27 24 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 30 6 201 31 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 31 3 201 32 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 31 8 201 32 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 32 1 201 35 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 32 6 201 32 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 32 9 201 35 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 33 2 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 33 8 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 33 10 201 39 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 35 11 201 37 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 37 1 201 39 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 37 9 201 40 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 39 8 201 39 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 41 31 201 42 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 42 28 201 42 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 42 33 201 42 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 43 10 201 51 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 43 27 201 48 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 43 33 201 48 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 44 11 201 50 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 44 26 201 46 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 45 12 201 49 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 47 8 201 47 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 48 4 201 49 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 48 8 201 51 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 48 32 201 48 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 49 31 201 49 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 50 6 201 50 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 51 6 201 51 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 21 20 201 21 minecraft:dirt
execute if score #zs room matches 5 run fill 19 202 21 20 202 21 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 21 22 201 26 minecraft:dirt
execute if score #zs room matches 5 run fill 22 202 21 22 202 26 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 22 5 201 22 minecraft:dirt
execute if score #zs room matches 5 run fill 5 202 22 5 202 22 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 22 19 201 24 minecraft:dirt
execute if score #zs room matches 5 run fill 19 202 22 19 202 24 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 25 20 201 25 minecraft:dirt
execute if score #zs room matches 5 run fill 20 202 25 20 202 25 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 26 21 201 26 minecraft:dirt
execute if score #zs room matches 5 run fill 21 202 26 21 202 26 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 26 23 201 26 minecraft:dirt
execute if score #zs room matches 5 run fill 23 202 26 23 202 26 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 32 5 201 32 minecraft:dirt
execute if score #zs room matches 5 run fill 5 202 32 5 202 32 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 33 7 201 38 minecraft:dirt
execute if score #zs room matches 5 run fill 6 202 33 7 202 38 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 34 3 201 38 minecraft:dirt
execute if score #zs room matches 5 run fill 2 202 34 3 202 38 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 34 5 201 38 minecraft:dirt
execute if score #zs room matches 5 run fill 5 202 34 5 202 38 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 34 8 201 38 minecraft:dirt
execute if score #zs room matches 5 run fill 8 202 34 8 202 38 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 35 4 201 38 minecraft:dirt
execute if score #zs room matches 5 run fill 4 202 35 4 202 38 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 36 1 201 36 minecraft:dirt
execute if score #zs room matches 5 run fill 1 202 36 1 202 36 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 36 9 201 36 minecraft:dirt
execute if score #zs room matches 5 run fill 9 202 36 9 202 36 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 43 32 201 47 minecraft:dirt
execute if score #zs room matches 5 run fill 28 202 43 32 202 47 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 22 6 201 22 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 6 202 22 6 202 22 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 22 4 201 22 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 4 202 22 4 202 22 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 21 21 202 25 minecraft:dirt
execute if score #zs room matches 5 run fill 21 203 21 21 203 25 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 22 20 202 24 minecraft:dirt
execute if score #zs room matches 5 run fill 20 203 22 20 203 24 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 23 5 202 23 minecraft:dirt
execute if score #zs room matches 5 run fill 5 203 23 5 203 23 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 23 6 202 23 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 6 203 23 6 203 23 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 23 4 202 23 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 4 203 23 4 203 23 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 24 8 203 25 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 6 204 24 8 204 25 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 28 5 203 28 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 4 204 28 5 204 28 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 24 5 203 27 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 4 204 24 5 204 27 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 24 9 203 28 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 9 204 24 9 204 28 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 26 8 203 28 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 6 204 26 8 204 28 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 30 35 205 31 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 34 206 30 35 206 31 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 49 30 206 49 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 30 207 49 30 207 49 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 52 3 206 53 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 3 207 52 3 207 53 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 54 2 206 54 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 1 207 54 2 207 54 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 49 29 206 50 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 29 207 49 29 207 50 minecraft:podzol
execute if score #zs room matches 6 run fill 12 201 50 13 206 51 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 12 207 50 13 207 51 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 50 30 206 50 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 30 207 50 30 207 50 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 52 2 206 53 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 1 207 52 2 207 53 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 54 3 206 54 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 3 207 54 3 207 54 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 29 26 207 29 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 26 208 29 26 208 29 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 34 4 207 34 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 4 208 34 4 208 34 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 58 23 207 58 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 21 208 58 23 208 58 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 29 27 207 30 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 27 208 29 27 208 30 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 30 26 207 31 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 25 208 30 26 208 31 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 32 4 207 33 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 4 208 32 4 208 33 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 33 3 207 33 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 3 208 33 3 208 33 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 33 5 207 33 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 5 208 33 5 208 33 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 48 6 207 49 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 5 208 48 6 208 49 minecraft:podzol
execute if score #zs room matches 6 positioned 34 201 47 run function rlk:room/prop/i_torii_z
execute if score #zs room matches 6 positioned 6 203 36 run function rlk:room/prop/i_rock
execute if score #zs room matches 6 positioned 8 202 47 run function rlk:room/prop/i_lantern
execute if score #zs room matches 6 positioned 30 201 32 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 6 positioned 19 201 29 run function rlk:room/prop/i_wall_x
execute if score #zs room matches 6 positioned 5 201 44 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 6 positioned 3 201 42 run function rlk:room/prop/i_lantern
execute if score #zs room matches 6 positioned 7 201 45 run function rlk:room/prop/i_pillar
execute if score #zs room matches 6 positioned 16 201 50 run function rlk:room/prop/i_rock
execute if score #zs room matches 6 positioned 34 201 26 run function rlk:room/prop/i_sakura
execute if score #zs room matches 6 positioned 28 201 37 run function rlk:room/prop/i_pillar
execute if score #zs room matches 6 positioned 33 201 38 run function rlk:room/prop/i_lantern
execute if score #zs room matches 6 positioned 10 202 45 run function rlk:room/prop/i_pillar
execute if score #zs room matches 6 positioned 8 201 55 run function rlk:room/prop/i_rock
execute if score #zs room matches 6 positioned 11 201 56 run function rlk:room/prop/i_sakura
execute if score #zs room matches 6 positioned 26 201 39 run function rlk:room/prop/i_lantern
execute if score #zs room matches 6 positioned 28 201 26 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 6 positioned 13 201 23 run function rlk:room/prop/i_lantern
execute if score #zs room matches 6 positioned 12 201 26 run function rlk:room/prop/i_hall
execute if score #zs room matches 6 positioned 12 201 32 run function rlk:room/prop/i_rock
execute if score #zs room matches 6 positioned 29 201 37 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 24 201 22 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 8 202 50 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned 11 201 42 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 8 201 30 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 8 202 47 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned 16 201 44 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 16 201 49 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned 31 201 25 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 29 201 31 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 33 201 54 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned 36 201 33 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 25 201 37 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 22 201 39 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 28 201 29 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 13 201 49 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 17 201 47 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 5 201 53 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 19 201 48 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 24 201 40 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 29 201 56 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 19 201 58 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 11 201 43 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 2 201 24 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 1 202 39 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 37 201 47 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 2 202 32 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 17 201 54 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 12 201 35 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 19 201 43 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 run setblock 1 208 52 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 1 208 53 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 1 208 54 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 2 208 52 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 2 208 53 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 3 208 52 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 3 208 53 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 3 208 54 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 4 209 33 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 4 209 34 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 5 209 33 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 5 209 48 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 5 209 49 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 6 209 48 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 12 208 50 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 25 209 30 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 25 209 31 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 26 209 29 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 26 209 31 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 27 209 29 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 27 209 30 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 29 208 50 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 30 208 49 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 30 208 50 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 34 207 31 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 35 207 30 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 4 205 25 minecraft:dark_oak_fence[south=true] keep
execute if score #zs room matches 6 run setblock 4 205 26 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 6 run setblock 4 205 27 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 6 run setblock 4 205 28 minecraft:dark_oak_fence[east=true,north=true] keep
execute if score #zs room matches 6 run setblock 5 205 28 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock 6 205 28 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock 7 205 24 minecraft:dark_oak_fence[east=true] keep
execute if score #zs room matches 6 run setblock 7 205 28 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock 8 205 24 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock 8 205 28 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock 9 205 24 minecraft:dark_oak_fence[west=true,south=true] keep
execute if score #zs room matches 6 run setblock 9 205 25 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 6 run setblock 9 205 26 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 6 run setblock 9 205 27 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 6 run setblock 9 205 28 minecraft:dark_oak_fence[west=true,north=true] keep
return 7
