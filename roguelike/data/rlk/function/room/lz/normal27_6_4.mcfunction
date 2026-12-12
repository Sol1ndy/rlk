# 구역 건설 (normal27_6, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 0 39 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 1 39 208 19 minecraft:air
execute if score #zs room matches 1 run fill 21 209 1 39 209 19 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 20 20 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 39 39 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 20 39 208 38 minecraft:air
execute if score #zs room matches 2 run fill 21 209 20 39 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 40 200 0 59 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 0 59 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 0 58 209 0 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 1 58 208 19 minecraft:air
execute if score #zs room matches 3 run fill 40 209 1 58 209 19 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 20 59 200 39 minecraft:podzol
execute if score #zs room matches 4 run fill 59 201 20 59 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 39 58 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 20 58 208 38 minecraft:air
execute if score #zs room matches 4 run fill 40 209 20 58 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 21 200 23 24 200 26 minecraft:moss_block
execute if score #zs room matches 4 run fill 53 200 23 56 200 26 minecraft:gravel
execute if score #zs room matches 4 run fill 41 200 10 43 200 11 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 42 200 35 44 200 36 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 44 200 17 46 200 18 minecraft:gravel
execute if score #zs room matches 5 run fill 46 200 16 47 200 17 minecraft:moss_block
execute if score #zs room matches 5 run fill 36 200 19 40 200 20 minecraft:gravel
execute if score #zs room matches 5 run fill 44 200 34 48 200 36 minecraft:moss_block
execute if score #zs room matches 5 run fill 57 200 11 58 200 13 minecraft:gravel
execute if score #zs room matches 5 run fill 47 200 19 51 200 21 minecraft:gravel
execute if score #zs room matches 5 run fill 25 200 34 27 200 36 minecraft:gravel
execute if score #zs room matches 5 run fill 31 200 27 33 200 28 minecraft:packed_mud
execute if score #zs room matches 5 run fill 20 201 2 20 210 2 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 20 204 0 20 204 1 minecraft:andesite
execute if score #zs room matches 5 run fill 20 210 2 20 210 7 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 205 17 20 206 19 minecraft:andesite
execute if score #zs room matches 5 run fill 20 204 9 20 207 10 minecraft:cobblestone
execute if score #zs room matches 5 run fill 35 210 0 35 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 21 202 0 22 204 0 minecraft:andesite
execute if score #zs room matches 5 run fill 35 201 0 35 204 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill 34 204 0 36 207 0 minecraft:andesite
execute if score #zs room matches 5 run fill 34 210 0 39 210 0 minecraft:tuff
execute if score #zs room matches 5 run fill 20 210 33 20 210 36 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 204 34 20 205 38 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 210 33 20 210 36 minecraft:andesite
execute if score #zs room matches 5 run fill 20 205 27 20 208 30 minecraft:tuff
execute if score #zs room matches 5 run fill 20 203 24 20 204 27 minecraft:tuff
execute if score #zs room matches 5 run fill 20 209 24 20 210 29 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 22 209 39 26 210 39 minecraft:tuff
execute if score #zs room matches 5 run fill 22 207 39 24 209 39 minecraft:andesite
execute if score #zs room matches 5 run fill 26 209 39 31 210 39 minecraft:moss_block
execute if score #zs room matches 5 run fill 25 209 39 28 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 37 209 39 38 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 209 6 59 210 11 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 209 10 59 210 15 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 210 9 59 210 10 minecraft:tuff
execute if score #zs room matches 5 run fill 59 210 1 59 210 6 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 205 4 59 205 8 minecraft:cobblestone
execute if score #zs room matches 5 run fill 59 208 2 59 208 4 minecraft:andesite
execute if score #zs room matches 5 run fill 41 210 0 42 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 48 201 0 48 210 0 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 47 209 0 49 210 0 minecraft:tuff
execute if score #zs room matches 5 run fill 40 209 0 41 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 209 32 59 210 35 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 210 27 59 210 30 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 205 27 59 206 28 minecraft:andesite
execute if score #zs room matches 5 run fill 59 210 23 59 210 26 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 209 29 59 210 34 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 54 210 39 59 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 49 201 39 53 203 39 minecraft:calcite
execute if score #zs room matches 5 run fill 47 201 39 47 210 39 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 41 206 39 46 208 39 minecraft:calcite
execute if score #zs room matches 5 run fill 41 209 39 46 210 39 minecraft:cobblestone
execute if score #zs room matches 5 run fill 49 203 39 52 205 39 minecraft:calcite
execute if score #zs room matches 5 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 0 39 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 1 39 210 19 minecraft:air
execute if score #zs room matches 5 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 39 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 20 39 210 38 minecraft:air
execute if score #zs room matches 5 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 0 58 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 1 58 210 19 minecraft:air
execute if score #zs room matches 5 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 39 58 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 20 58 210 38 minecraft:air
execute if score #zs room matches 5 run fill 33 201 1 42 201 4 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 5 42 201 6 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 7 40 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 10 28 201 10 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 11 21 201 11 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 11 28 201 11 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 14 25 201 15 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 17 32 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 18 32 201 23 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 18 58 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 19 27 201 22 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 19 57 201 19 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 20 26 201 20 minecraft:podzol
execute if score #zs room matches 5 run fill 58 201 20 58 201 23 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 22 28 201 23 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 22 49 201 23 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 23 31 201 23 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 24 30 201 24 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 24 47 201 24 minecraft:podzol
execute if score #zs room matches 5 run fill 49 201 24 49 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 25 44 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 26 43 201 29 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 27 52 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 28 52 201 29 minecraft:podzol
execute if score #zs room matches 5 run fill 43 201 30 44 201 30 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 30 51 201 30 minecraft:podzol
execute if score #zs room matches 5 run fill 44 201 31 48 201 31 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 32 48 201 32 minecraft:podzol
execute if score #zs room matches 5 run fill 49 201 37 51 201 37 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 11 25 201 11 minecraft:dirt
execute if score #zs room matches 5 run fill 22 202 11 25 202 11 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 12 27 201 12 minecraft:dirt
execute if score #zs room matches 5 run fill 24 202 12 27 202 12 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 13 25 201 13 minecraft:dirt
execute if score #zs room matches 5 run fill 24 202 13 25 202 13 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 18 31 201 22 minecraft:dirt
execute if score #zs room matches 5 run fill 31 202 18 31 202 22 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 19 30 201 21 minecraft:dirt
execute if score #zs room matches 5 run fill 28 202 19 30 202 21 minecraft:podzol
execute if score #zs room matches 5 run fill 58 201 19 58 201 19 minecraft:dirt
execute if score #zs room matches 5 run fill 58 202 19 58 202 19 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 22 30 201 22 minecraft:dirt
execute if score #zs room matches 5 run fill 29 202 22 30 202 22 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 24 48 201 30 minecraft:dirt
execute if score #zs room matches 5 run fill 48 202 24 48 202 30 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 25 47 201 30 minecraft:dirt
execute if score #zs room matches 5 run fill 45 202 25 47 202 30 minecraft:podzol
execute if score #zs room matches 5 run fill 44 201 26 44 201 29 minecraft:dirt
execute if score #zs room matches 5 run fill 44 202 26 44 202 29 minecraft:podzol
execute if score #zs room matches 5 run fill 49 201 27 49 201 30 minecraft:dirt
execute if score #zs room matches 5 run fill 49 202 27 49 202 30 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 28 50 201 29 minecraft:dirt
execute if score #zs room matches 5 run fill 50 202 28 50 202 29 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 36 50 201 36 minecraft:dirt
execute if score #zs room matches 5 run fill 50 202 36 50 202 36 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 12 28 201 12 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 28 202 12 28 202 12 minecraft:podzol
execute if score #zs room matches 5 run fill 49 201 36 49 201 36 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 49 202 36 49 202 36 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 36 51 201 36 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 51 202 36 51 202 36 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 35 50 202 35 minecraft:dirt
execute if score #zs room matches 5 run fill 50 203 35 50 203 35 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 13 26 202 13 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 26 203 13 26 203 13 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 13 30 202 13 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 30 203 13 30 203 13 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 14 29 202 15 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 27 203 14 29 203 15 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 16 30 202 18 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 30 203 16 30 203 18 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 18 26 202 18 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 26 203 18 26 203 18 minecraft:podzol
execute if score #zs room matches 5 run fill 49 201 35 49 202 35 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 49 203 35 49 203 35 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 35 51 202 35 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 51 203 35 51 203 35 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 13 29 202 13 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 27 203 13 29 203 13 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 14 26 202 17 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 26 203 14 26 203 17 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 14 30 202 15 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 30 203 14 30 203 15 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 16 29 202 18 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 27 203 16 29 203 18 minecraft:podzol
execute if score #zs room matches 6 run fill 54 201 32 56 203 34 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 54 204 32 56 204 34 minecraft:podzol
execute if score #zs room matches 6 run fill 49 201 34 53 203 34 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 49 204 34 53 204 34 minecraft:podzol
execute if score #zs room matches 6 run fill 49 201 31 56 203 31 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 49 204 31 56 204 31 minecraft:podzol
execute if score #zs room matches 6 run fill 49 201 32 53 203 33 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 49 204 32 53 204 33 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 3 32 207 4 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 31 208 3 32 208 4 minecraft:podzol
execute if score #zs room matches 6 run fill 49 201 9 50 207 10 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 49 208 9 50 208 10 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 12 23 207 17 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 21 208 12 23 208 17 minecraft:podzol
execute if score #zs room matches 6 positioned 54 201 16 run function rlk:room/prop/i_house_a_r3
execute if score #zs room matches 6 positioned 32 201 26 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 6 positioned 43 202 27 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 6 positioned 26 201 23 run function rlk:room/prop/i_lantern
execute if score #zs room matches 6 positioned 48 201 18 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 6 positioned 45 201 5 run function rlk:room/prop/i_torii_z
execute if score #zs room matches 6 positioned 29 201 10 run function rlk:room/prop/i_pillar
execute if score #zs room matches 6 positioned 46 201 14 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 6 positioned 31 201 32 run function rlk:room/prop/i_rock
execute if score #zs room matches 6 positioned 24 201 27 run function rlk:room/prop/i_house_c
execute if score #zs room matches 6 positioned 36 201 34 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 22 201 23 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 49 203 30 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 28 204 14 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 29 201 12 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 50 203 28 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 43 201 35 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 22 201 30 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 55 205 32 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 28 201 1 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned 51 201 21 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 34 201 23 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 55 201 36 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned 24 201 8 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 34 202 3 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 31 201 27 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 34 201 7 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned 56 201 16 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 38 201 14 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned 36 201 29 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 37 201 38 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 30 203 19 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 34 201 35 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 52 201 8 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned 33 201 38 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 52 201 30 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 41 201 34 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 22 201 27 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 32 201 35 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned 57 201 10 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 41 201 16 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 46 201 2 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 21 201 19 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 40 201 34 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 run setblock 21 209 12 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 21 209 14 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 21 209 15 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 21 209 16 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 21 209 17 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 22 209 12 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 22 209 15 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 22 209 16 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 22 209 17 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 23 209 12 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 23 209 14 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 23 209 16 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 49 209 9 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 50 209 9 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 50 209 10 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 26 204 14 minecraft:dark_oak_fence[south=true] keep
execute if score #zs room matches 6 run setblock 26 204 15 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 6 run setblock 26 204 16 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 6 run setblock 26 204 17 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 6 run setblock 26 204 18 minecraft:dark_oak_fence[east=true,north=true] keep
execute if score #zs room matches 6 run setblock 27 204 18 minecraft:dark_oak_fence[west=true] keep
execute if score #zs room matches 6 run setblock 29 204 13 minecraft:dark_oak_fence[east=true] keep
execute if score #zs room matches 6 run setblock 30 204 13 minecraft:dark_oak_fence[west=true,south=true] keep
execute if score #zs room matches 6 run setblock 30 204 14 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 6 run setblock 30 204 15 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 6 run setblock 30 204 16 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 6 run setblock 30 204 17 minecraft:dark_oak_fence[north=true] keep
execute if score #zs room matches 6 run setblock 49 205 31 minecraft:dark_oak_fence[east=true,south=true] keep
execute if score #zs room matches 6 run setblock 49 205 32 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 6 run setblock 49 205 33 minecraft:dark_oak_fence[north=true] keep
execute if score #zs room matches 6 run setblock 50 205 31 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock 51 205 31 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock 52 205 31 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock 52 205 34 minecraft:dark_oak_fence[east=true] keep
execute if score #zs room matches 6 run setblock 53 205 31 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock 53 205 34 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock 54 205 31 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock 54 205 34 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock 55 205 31 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock 55 205 34 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 6 run setblock 56 205 31 minecraft:dark_oak_fence[west=true,south=true] keep
execute if score #zs room matches 6 run setblock 56 205 32 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 6 run setblock 56 205 33 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 6 run setblock 56 205 34 minecraft:dark_oak_fence[west=true,north=true] keep
return 7
