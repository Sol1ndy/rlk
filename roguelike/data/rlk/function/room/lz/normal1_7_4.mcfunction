# 구역 건설 (normal1_7, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 20 39 210 39 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 21 39 210 39 minecraft:air
execute if score #zs room matches 3 run fill 21 209 21 39 209 39 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 20 200 40 39 200 59 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 40 39 210 59 minecraft:stone
execute if score #zs room matches 6 run fill 21 201 40 39 210 58 minecraft:air
execute if score #zs room matches 7 run fill 21 209 40 39 209 58 minecraft:light[level=15]
execute if score #zs room matches 8 run fill 40 200 20 59 200 39 minecraft:podzol
execute if score #zs room matches 9 run fill 40 201 20 59 210 39 minecraft:stone
execute if score #zs room matches 10 run fill 40 201 21 58 210 39 minecraft:air
execute if score #zs room matches 11 run fill 40 209 21 58 209 39 minecraft:light[level=15]
execute if score #zs room matches 12 run fill 40 200 40 59 200 59 minecraft:podzol
execute if score #zs room matches 13 run fill 40 201 40 59 210 59 minecraft:stone
execute if score #zs room matches 14 run fill 40 201 40 58 210 58 minecraft:air
execute if score #zs room matches 15 run fill 40 209 40 58 209 58 minecraft:light[level=15]
execute if score #zs room matches 16 run fill 24 200 34 26 200 35 minecraft:gravel
execute if score #zs room matches 17 run fill 22 200 36 23 200 37 minecraft:packed_mud
execute if score #zs room matches 18 run fill 53 200 21 56 200 22 minecraft:packed_mud
execute if score #zs room matches 19 run fill 29 200 44 33 200 45 minecraft:packed_mud
execute if score #zs room matches 20 run fill 55 200 47 57 200 50 minecraft:packed_mud
execute if score #zs room matches 21 run fill 49 200 44 53 200 45 minecraft:packed_mud
execute if score #zs room matches 22 run fill 24 200 40 26 200 42 minecraft:gravel
execute if score #zs room matches 23 run fill 46 200 44 49 200 45 minecraft:packed_mud
execute if score #zs room matches 24 run fill 28 200 31 30 200 33 minecraft:gravel
execute if score #zs room matches 25 run fill 21 200 55 23 200 58 minecraft:coarse_dirt
execute if score #zs room matches 26 run fill 23 200 42 25 200 43 minecraft:coarse_dirt
execute if score #zs room matches 27 run fill 22 200 53 24 200 56 minecraft:gravel
execute if score #zs room matches 28 run fill 20 209 31 20 209 34 minecraft:calcite
execute if score #zs room matches 29 run fill 20 203 28 20 203 33 minecraft:moss_block
execute if score #zs room matches 29 run fill 20 204 29 20 205 33 minecraft:andesite
execute if score #zs room matches 29 run fill 20 210 37 20 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 29 run fill 23 209 20 25 210 20 minecraft:cobblestone
execute if score #zs room matches 29 run fill 32 210 20 35 210 20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 29 run fill 22 210 20 26 210 20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 29 run fill 20 201 20 20 210 20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 29 run fill 28 202 20 30 205 20 minecraft:moss_block
execute if score #zs room matches 29 run fill 36 205 20 38 208 20 minecraft:cobblestone
execute if score #zs room matches 29 run fill 20 210 44 20 210 48 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 29 run fill 20 209 53 20 210 58 minecraft:andesite
execute if score #zs room matches 29 run fill 20 209 42 20 210 44 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 29 run fill 20 209 50 20 210 55 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 29 run fill 20 207 40 20 209 45 minecraft:andesite
execute if score #zs room matches 29 run fill 20 201 45 20 210 45 minecraft:stripped_dark_oak_log
execute if score #zs room matches 29 run fill 20 206 59 22 206 59 minecraft:calcite
execute if score #zs room matches 29 run fill 33 201 59 33 210 59 minecraft:stripped_dark_oak_log
execute if score #zs room matches 29 run fill 30 202 59 35 203 59 minecraft:andesite
execute if score #zs room matches 29 run fill 21 208 59 22 209 59 minecraft:andesite
execute if score #zs room matches 29 run fill 26 209 59 30 210 59 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 29 run fill 36 207 59 37 207 59 minecraft:andesite
execute if score #zs room matches 29 run fill 59 209 23 59 210 28 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 29 run fill 59 209 38 59 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 29 run fill 59 205 26 59 206 29 minecraft:andesite
execute if score #zs room matches 29 run fill 59 209 20 59 210 22 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 29 run fill 59 201 33 59 210 33 minecraft:stripped_dark_oak_log
execute if score #zs room matches 29 run fill 59 209 28 59 210 29 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 29 run fill 55 209 20 56 210 20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 29 run fill 54 204 20 55 204 20 minecraft:calcite
execute if score #zs room matches 29 run fill 47 207 20 51 208 20 minecraft:moss_block
execute if score #zs room matches 29 run fill 43 206 20 46 206 20 minecraft:andesite
execute if score #zs room matches 29 run fill 59 206 41 59 207 44 minecraft:calcite
execute if score #zs room matches 29 run fill 59 206 58 59 209 58 minecraft:moss_block
execute if score #zs room matches 29 run fill 59 201 53 59 210 53 minecraft:stripped_dark_oak_log
execute if score #zs room matches 29 run fill 59 209 47 59 210 51 minecraft:moss_block
execute if score #zs room matches 29 run fill 59 207 50 59 210 52 minecraft:andesite
execute if score #zs room matches 29 run fill 59 205 48 59 206 50 minecraft:cobblestone
execute if score #zs room matches 29 run fill 40 209 59 44 210 59 minecraft:tuff
execute if score #zs room matches 29 run fill 54 203 59 59 205 59 minecraft:andesite
execute if score #zs room matches 29 run fill 57 210 59 59 210 59 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 29 run fill 37 201 22 41 201 23 minecraft:podzol
execute if score #zs room matches 29 run fill 36 201 23 36 201 25 minecraft:podzol
execute if score #zs room matches 29 run fill 42 201 23 42 201 25 minecraft:podzol
execute if score #zs room matches 29 run fill 35 201 24 35 201 26 minecraft:podzol
execute if score #zs room matches 29 run fill 37 201 24 37 201 24 minecraft:podzol
execute if score #zs room matches 29 run fill 41 201 24 41 201 24 minecraft:podzol
execute if score #zs room matches 29 run fill 43 201 24 43 201 30 minecraft:podzol
execute if score #zs room matches 29 run fill 34 201 25 34 201 27 minecraft:podzol
execute if score #zs room matches 29 run fill 44 201 28 44 201 33 minecraft:podzol
execute if score #zs room matches 29 run fill 32 201 29 32 201 32 minecraft:podzol
execute if score #zs room matches 29 run fill 33 201 30 33 201 30 minecraft:podzol
execute if score #zs room matches 29 run fill 51 201 30 55 201 31 minecraft:podzol
execute if score #zs room matches 29 run fill 49 201 31 50 201 32 minecraft:podzol
execute if score #zs room matches 29 run fill 56 201 31 57 201 32 minecraft:podzol
execute if score #zs room matches 29 run fill 33 201 32 34 201 32 minecraft:podzol
execute if score #zs room matches 29 run fill 43 201 32 43 201 34 minecraft:podzol
execute if score #zs room matches 29 run fill 48 201 32 48 201 32 minecraft:podzol
execute if score #zs room matches 29 run fill 51 201 32 51 201 32 minecraft:podzol
execute if score #zs room matches 29 run fill 55 201 32 55 201 32 minecraft:podzol
execute if score #zs room matches 29 run fill 35 201 33 35 201 34 minecraft:podzol
execute if score #zs room matches 29 run fill 57 201 33 57 201 34 minecraft:podzol
execute if score #zs room matches 29 run fill 36 201 34 42 201 34 minecraft:podzol
execute if score #zs room matches 29 run fill 47 201 34 47 201 38 minecraft:podzol
execute if score #zs room matches 29 run fill 48 201 35 48 201 39 minecraft:podzol
execute if score #zs room matches 29 run fill 58 201 35 58 201 40 minecraft:podzol
execute if score #zs room matches 29 run fill 49 201 38 49 201 39 minecraft:podzol
execute if score #zs room matches 29 run fill 57 201 38 57 201 41 minecraft:podzol
execute if score #zs room matches 29 run fill 50 201 39 54 201 39 minecraft:podzol
execute if score #zs room matches 29 run fill 55 201 40 56 201 41 minecraft:podzol
execute if score #zs room matches 29 run fill 55 201 42 55 201 42 minecraft:podzol
execute if score #zs room matches 29 run fill 26 201 45 28 201 45 minecraft:podzol
execute if score #zs room matches 29 run fill 26 201 46 26 201 55 minecraft:podzol
execute if score #zs room matches 29 run fill 28 201 46 29 201 46 minecraft:podzol
execute if score #zs room matches 29 run fill 30 201 47 30 201 48 minecraft:podzol
execute if score #zs room matches 29 run fill 31 201 48 31 201 51 minecraft:podzol
execute if score #zs room matches 29 run fill 27 201 51 30 201 51 minecraft:podzol
execute if score #zs room matches 29 run fill 51 201 51 51 201 51 minecraft:podzol
execute if score #zs room matches 29 run fill 49 201 52 50 201 52 minecraft:podzol
execute if score #zs room matches 29 run fill 54 201 52 56 201 52 minecraft:podzol
execute if score #zs room matches 29 run fill 47 201 53 49 201 53 minecraft:podzol
execute if score #zs room matches 29 run fill 56 201 53 57 201 53 minecraft:podzol
execute if score #zs room matches 29 run fill 47 201 54 48 201 54 minecraft:podzol
execute if score #zs room matches 29 run fill 57 201 54 57 201 55 minecraft:podzol
execute if score #zs room matches 29 run fill 46 201 55 47 201 55 minecraft:podzol
execute if score #zs room matches 29 run fill 58 201 55 58 201 58 minecraft:podzol
execute if score #zs room matches 29 run fill 46 201 56 46 201 58 minecraft:podzol
execute if score #zs room matches 29 run fill 45 201 57 45 201 58 minecraft:podzol
execute if score #zs room matches 29 run fill 38 201 24 40 201 27 minecraft:dirt
execute if score #zs room matches 29 run fill 38 202 24 40 202 27 minecraft:podzol
execute if score #zs room matches 29 run fill 37 201 25 37 201 27 minecraft:dirt
execute if score #zs room matches 29 run fill 37 202 25 37 202 27 minecraft:podzol
execute if score #zs room matches 29 run fill 41 201 25 41 201 29 minecraft:dirt
execute if score #zs room matches 29 run fill 41 202 25 41 202 29 minecraft:podzol
execute if score #zs room matches 29 run fill 36 201 26 36 201 28 minecraft:dirt
execute if score #zs room matches 29 run fill 36 202 26 36 202 28 minecraft:podzol
execute if score #zs room matches 29 run fill 42 201 26 42 201 33 minecraft:dirt
execute if score #zs room matches 29 run fill 42 202 26 42 202 33 minecraft:podzol
execute if score #zs room matches 29 run fill 35 201 27 35 201 29 minecraft:dirt
execute if score #zs room matches 29 run fill 35 202 27 35 202 29 minecraft:podzol
execute if score #zs room matches 29 run fill 40 201 28 40 201 28 minecraft:dirt
execute if score #zs room matches 29 run fill 40 202 28 40 202 28 minecraft:podzol
execute if score #zs room matches 29 run fill 34 201 30 34 201 31 minecraft:dirt
execute if score #zs room matches 29 run fill 34 202 30 34 202 31 minecraft:podzol
execute if score #zs room matches 29 run fill 33 201 31 33 201 31 minecraft:dirt
execute if score #zs room matches 29 run fill 33 202 31 33 202 31 minecraft:podzol
execute if score #zs room matches 29 run fill 43 201 31 43 201 31 minecraft:dirt
execute if score #zs room matches 29 run fill 43 202 31 43 202 31 minecraft:podzol
execute if score #zs room matches 29 run fill 35 201 32 35 201 32 minecraft:dirt
execute if score #zs room matches 29 run fill 35 202 32 35 202 32 minecraft:podzol
execute if score #zs room matches 29 run fill 52 201 32 54 201 38 minecraft:dirt
execute if score #zs room matches 29 run fill 52 202 32 54 202 38 minecraft:podzol
execute if score #zs room matches 29 run fill 36 201 33 41 201 33 minecraft:dirt
execute if score #zs room matches 29 run fill 36 202 33 41 202 33 minecraft:podzol
execute if score #zs room matches 29 run fill 50 201 33 51 201 38 minecraft:dirt
execute if score #zs room matches 29 run fill 50 202 33 51 202 38 minecraft:podzol
execute if score #zs room matches 29 run fill 55 201 33 56 201 39 minecraft:dirt
execute if score #zs room matches 29 run fill 55 202 33 56 202 39 minecraft:podzol
execute if score #zs room matches 29 run fill 49 201 35 49 201 37 minecraft:dirt
execute if score #zs room matches 29 run fill 49 202 35 49 202 37 minecraft:podzol
execute if score #zs room matches 29 run fill 57 201 35 57 201 37 minecraft:dirt
execute if score #zs room matches 29 run fill 57 202 35 57 202 37 minecraft:podzol
execute if score #zs room matches 29 run fill 27 201 46 27 201 48 minecraft:dirt
execute if score #zs room matches 29 run fill 27 202 46 27 202 48 minecraft:podzol
execute if score #zs room matches 29 run fill 28 201 47 29 201 48 minecraft:dirt
execute if score #zs room matches 29 run fill 28 202 47 29 202 48 minecraft:podzol
execute if score #zs room matches 29 run fill 29 201 49 30 201 50 minecraft:dirt
execute if score #zs room matches 29 run fill 29 202 49 30 202 50 minecraft:podzol
execute if score #zs room matches 29 run fill 50 201 53 50 201 54 minecraft:dirt
execute if score #zs room matches 29 run fill 50 202 53 50 202 54 minecraft:podzol
execute if score #zs room matches 29 run fill 53 201 53 55 201 54 minecraft:dirt
execute if score #zs room matches 29 run fill 53 202 53 55 202 54 minecraft:podzol
execute if score #zs room matches 29 run fill 49 201 54 49 201 55 minecraft:dirt
execute if score #zs room matches 29 run fill 49 202 54 49 202 55 minecraft:podzol
execute if score #zs room matches 29 run fill 51 201 54 52 201 54 minecraft:dirt
execute if score #zs room matches 29 run fill 51 202 54 52 202 54 minecraft:podzol
execute if score #zs room matches 29 run fill 56 201 54 56 201 58 minecraft:dirt
execute if score #zs room matches 29 run fill 56 202 54 56 202 58 minecraft:podzol
execute if score #zs room matches 29 run fill 48 201 55 48 201 58 minecraft:dirt
execute if score #zs room matches 29 run fill 48 202 55 48 202 58 minecraft:podzol
execute if score #zs room matches 29 run fill 55 201 55 55 201 55 minecraft:dirt
execute if score #zs room matches 29 run fill 55 202 55 55 202 55 minecraft:podzol
execute if score #zs room matches 29 run fill 47 201 56 47 201 58 minecraft:dirt
execute if score #zs room matches 29 run fill 47 202 56 47 202 58 minecraft:podzol
execute if score #zs room matches 29 run fill 57 201 56 57 201 58 minecraft:dirt
execute if score #zs room matches 29 run fill 57 202 56 57 202 58 minecraft:podzol
execute if score #zs room matches 29 run fill 37 201 28 39 202 32 minecraft:dirt
execute if score #zs room matches 29 run fill 37 203 28 39 203 32 minecraft:podzol
execute if score #zs room matches 29 run fill 36 201 29 36 202 32 minecraft:dirt
execute if score #zs room matches 29 run fill 36 203 29 36 203 32 minecraft:podzol
execute if score #zs room matches 30 run fill 40 201 29 40 202 32 minecraft:dirt
execute if score #zs room matches 30 run fill 40 203 29 40 203 32 minecraft:podzol
execute if score #zs room matches 30 run fill 35 201 30 35 202 31 minecraft:dirt
execute if score #zs room matches 30 run fill 35 203 30 35 203 31 minecraft:podzol
execute if score #zs room matches 30 run fill 41 201 30 41 202 32 minecraft:dirt
execute if score #zs room matches 30 run fill 41 203 30 41 203 32 minecraft:podzol
execute if score #zs room matches 30 run fill 50 201 55 54 202 58 minecraft:dirt
execute if score #zs room matches 30 run fill 50 203 55 54 203 58 minecraft:podzol
execute if score #zs room matches 30 run fill 49 201 56 49 202 58 minecraft:dirt
execute if score #zs room matches 30 run fill 49 203 56 49 203 58 minecraft:podzol
execute if score #zs room matches 30 run fill 55 201 56 55 202 58 minecraft:dirt
execute if score #zs room matches 30 run fill 55 203 56 55 203 58 minecraft:podzol
execute if score #zs room matches 30 run fill 27 201 21 29 206 22 minecraft:stone_bricks
execute if score #zs room matches 30 run fill 27 207 21 29 207 22 minecraft:podzol
execute if score #zs room matches 30 run fill 48 201 34 49 207 34 minecraft:mossy_stone_bricks
execute if score #zs room matches 30 run fill 48 208 34 49 208 34 minecraft:podzol
execute if score #zs room matches 30 run fill 52 201 51 53 207 51 minecraft:mossy_stone_bricks
execute if score #zs room matches 30 run fill 52 208 51 53 208 51 minecraft:podzol
execute if score #zs room matches 30 run fill 33 201 28 34 207 29 minecraft:stone_bricks
execute if score #zs room matches 30 run fill 33 208 28 34 208 29 minecraft:podzol
execute if score #zs room matches 30 run fill 58 201 29 58 207 34 minecraft:stone_bricks
execute if score #zs room matches 30 run fill 58 208 29 58 208 34 minecraft:podzol
execute if score #zs room matches 30 run fill 48 201 33 49 207 33 minecraft:stone_bricks
execute if score #zs room matches 30 run fill 48 208 33 49 208 33 minecraft:podzol
execute if score #zs room matches 30 run fill 27 201 49 28 207 50 minecraft:stone_bricks
execute if score #zs room matches 30 run fill 27 208 49 28 208 50 minecraft:podzol
execute if score #zs room matches 30 run fill 51 201 52 53 207 52 minecraft:stone_bricks
execute if score #zs room matches 30 run fill 51 208 52 53 208 52 minecraft:podzol
execute if score #zs room matches 30 run fill 51 201 53 52 207 53 minecraft:stone_bricks
execute if score #zs room matches 30 run fill 51 208 53 52 208 53 minecraft:podzol
execute if score #zs room matches 30 positioned 32 201 54 run function rlk:room/prop/i_house_a
execute if score #zs room matches 30 positioned 28 201 34 run function rlk:room/prop/i_shop
execute if score #zs room matches 30 positioned 45 201 34 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 30 positioned 28 201 27 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 30 positioned 48 201 26 run function rlk:room/prop/i_rock
execute if score #zs room matches 30 positioned 36 201 47 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 30 positioned 37 203 25 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 30 positioned 46 201 29 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 30 positioned 55 203 36 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 30 positioned 39 201 49 run function rlk:room/prop/i_house_b
execute if score #zs room matches 30 positioned 48 203 56 run function rlk:room/prop/i_flower
execute if score #zs room matches 30 positioned 31 201 29 run function rlk:room/prop/i_flower
execute if score #zs room matches 30 positioned 41 201 52 run function rlk:room/prop/i_petal
execute if score #zs room matches 30 positioned 43 201 46 run function rlk:room/prop/i_petal
execute if score #zs room matches 30 positioned 41 201 51 run function rlk:room/prop/i_petal
execute if score #zs room matches 30 positioned 55 201 47 run function rlk:room/prop/i_petal
execute if score #zs room matches 30 positioned 42 202 23 run function rlk:room/prop/i_grass
execute if score #zs room matches 30 positioned 40 201 58 run function rlk:room/prop/i_flower
execute if score #zs room matches 30 positioned 43 202 33 run function rlk:room/prop/i_petal
execute if score #zs room matches 30 positioned 36 201 42 run function rlk:room/prop/i_grass
execute if score #zs room matches 30 positioned 38 201 39 run function rlk:room/prop/i_petal
execute if score #zs room matches 30 positioned 54 202 39 run function rlk:room/prop/i_grass
execute if score #zs room matches 30 positioned 38 201 36 run function rlk:room/prop/i_petal
execute if score #zs room matches 30 positioned 55 201 21 run function rlk:room/prop/i_petal
execute if score #zs room matches 30 positioned 52 201 44 run function rlk:room/prop/i_flower
execute if score #zs room matches 30 positioned 47 201 24 run function rlk:room/prop/i_grass
execute if score #zs room matches 30 positioned 55 201 23 run function rlk:room/prop/i_flower
execute if score #zs room matches 30 positioned 53 201 47 run function rlk:room/prop/i_petal
execute if score #zs room matches 30 positioned 31 201 41 run function rlk:room/prop/i_grass
execute if score #zs room matches 30 positioned 56 203 36 run function rlk:room/prop/i_petal
execute if score #zs room matches 30 positioned 35 203 28 run function rlk:room/prop/i_flower
execute if score #zs room matches 30 positioned 30 201 58 run function rlk:room/prop/i_petal
execute if score #zs room matches 30 positioned 44 201 22 run function rlk:room/prop/i_flower
execute if score #zs room matches 30 positioned 42 201 57 run function rlk:room/prop/i_grass
execute if score #zs room matches 30 positioned 27 201 43 run function rlk:room/prop/i_flower
execute if score #zs room matches 30 positioned 24 201 47 run function rlk:room/prop/i_grass
execute if score #zs room matches 30 positioned 32 201 24 run function rlk:room/prop/i_petal
execute if score #zs room matches 30 positioned 31 201 38 run function rlk:room/prop/i_petal
execute if score #zs room matches 30 positioned 32 201 40 run function rlk:room/prop/i_grass
execute if score #zs room matches 30 positioned 54 203 53 run function rlk:room/prop/i_flower
execute if score #zs room matches 30 positioned 45 201 22 run function rlk:room/prop/i_flower
execute if score #zs room matches 30 run setblock 27 208 21 minecraft:short_grass keep
execute if score #zs room matches 30 run setblock 27 209 50 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 30 run setblock 51 209 53 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 30 run setblock 52 209 52 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 30 run setblock 48 209 33 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 30 run setblock 53 209 52 minecraft:short_grass keep
execute if score #zs room matches 30 run setblock 33 209 28 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 30 run setblock 34 209 28 minecraft:short_grass keep
execute if score #zs room matches 30 run setblock 58 209 34 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 30 run setblock 48 209 34 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 30 run setblock 27 208 22 minecraft:short_grass keep
execute if score #zs room matches 30 run setblock 49 209 33 minecraft:short_grass keep
execute if score #zs room matches 30 run setblock 58 209 31 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 30 run setblock 52 209 53 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 30 run setblock 33 209 29 minecraft:short_grass keep
execute if score #zs room matches 30 run setblock 27 209 49 minecraft:short_grass keep
execute if score #zs room matches 30 run setblock 34 209 29 minecraft:short_grass keep
execute if score #zs room matches 30 run setblock 58 209 32 minecraft:short_grass keep
execute if score #zs room matches 30 run setblock 52 209 51 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 30 run setblock 58 209 29 minecraft:short_grass keep
execute if score #zs room matches 30 run setblock 51 209 52 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 30 run setblock 49 209 34 minecraft:cherry_leaves[persistent=true] keep
return 31
