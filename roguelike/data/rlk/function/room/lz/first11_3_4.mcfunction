# 구역 건설 (first11_3, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 20 20 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 20 39 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 39 39 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 21 39 208 38 minecraft:air
execute if score #zs room matches 1 run fill 21 209 21 39 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 40 200 20 59 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill 59 201 20 59 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 40 201 20 58 209 20 minecraft:stone
execute if score #zs room matches 2 run fill 40 201 21 58 208 39 minecraft:air
execute if score #zs room matches 2 run fill 40 209 21 58 209 39 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 40 59 200 59 minecraft:podzol
execute if score #zs room matches 3 run fill 40 201 40 40 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 59 201 40 59 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 41 201 59 58 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 41 201 40 58 208 58 minecraft:air
execute if score #zs room matches 4 run fill 41 209 40 58 209 58 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 25 200 36 27 200 38 minecraft:packed_mud
execute if score #zs room matches 4 run fill 53 200 37 57 200 39 minecraft:packed_mud
execute if score #zs room matches 4 run fill 45 200 46 48 200 47 minecraft:moss_block
execute if score #zs room matches 4 run fill 21 200 25 24 200 28 minecraft:gravel
execute if score #zs room matches 4 run fill 50 200 28 53 200 29 minecraft:gravel
execute if score #zs room matches 4 run fill 44 200 33 47 200 36 minecraft:gravel
execute if score #zs room matches 4 run fill 44 200 44 47 200 47 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 28 200 33 29 200 36 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 49 200 35 53 200 38 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 34 200 35 38 200 36 minecraft:gravel
execute if score #zs room matches 4 run fill 24 200 34 27 200 36 minecraft:gravel
execute if score #zs room matches 4 run fill 20 208 24 20 209 29 minecraft:tuff
execute if score #zs room matches 4 run fill 20 201 27 20 210 27 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 20 205 28 20 208 29 minecraft:tuff
execute if score #zs room matches 4 run fill 37 210 20 38 210 20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 24 209 20 25 210 20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 205 20 20 207 20 minecraft:andesite
execute if score #zs room matches 4 run fill 39 201 20 39 203 20 minecraft:calcite
execute if score #zs room matches 4 run fill 38 208 20 39 210 20 minecraft:cobblestone
execute if score #zs room matches 4 run fill 21 209 39 21 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 37 202 39 37 203 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill 25 208 39 30 210 39 minecraft:andesite
execute if score #zs room matches 4 run fill 29 208 39 32 210 39 minecraft:tuff
execute if score #zs room matches 4 run fill 25 210 39 28 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 25 201 39 25 210 39 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 59 201 31 59 203 35 minecraft:cobblestone
execute if score #zs room matches 4 run fill 59 201 33 59 204 36 minecraft:cobblestone
execute if score #zs room matches 4 run fill 59 201 31 59 210 31 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 59 209 28 59 210 29 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 209 31 59 210 31 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 55 201 20 57 201 20 minecraft:andesite
execute if score #zs room matches 4 run fill 41 201 20 42 202 20 minecraft:tuff
execute if score #zs room matches 4 run fill 48 209 20 50 210 20 minecraft:tuff
execute if score #zs room matches 4 run fill 55 201 20 55 210 20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 41 210 20 42 210 20 minecraft:moss_block
execute if score #zs room matches 4 run fill 44 210 20 45 210 20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 40 201 55 40 201 56 minecraft:andesite
execute if score #zs room matches 4 run fill 40 209 58 40 210 58 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 40 201 50 40 202 50 minecraft:cobblestone
execute if score #zs room matches 4 run fill 59 210 55 59 210 58 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 210 51 59 210 53 minecraft:tuff
execute if score #zs room matches 4 run fill 59 205 44 59 208 45 minecraft:calcite
execute if score #zs room matches 4 run fill 59 206 53 59 206 58 minecraft:tuff
execute if score #zs room matches 4 run fill 56 204 59 58 204 59 minecraft:calcite
execute if score #zs room matches 4 run fill 49 207 59 50 208 59 minecraft:andesite
execute if score #zs room matches 4 run fill 50 201 59 55 204 59 minecraft:andesite
execute if score #zs room matches 4 run fill 42 203 59 44 206 59 minecraft:andesite
execute if score #zs room matches 4 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 20 39 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 39 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 21 39 210 38 minecraft:air
execute if score #zs room matches 4 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 20 58 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 21 58 210 39 minecraft:air
execute if score #zs room matches 4 run fill 40 210 40 40 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 59 210 40 59 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 210 59 58 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 210 40 58 210 58 minecraft:air
execute if score #zs room matches 4 run fill 22 201 21 32 201 22 minecraft:podzol
execute if score #zs room matches 4 run fill 54 201 21 54 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 22 21 201 23 minecraft:podzol
execute if score #zs room matches 4 run fill 33 201 22 33 201 24 minecraft:podzol
execute if score #zs room matches 4 run fill 53 201 22 53 201 24 minecraft:podzol
execute if score #zs room matches 4 run fill 22 201 23 28 201 23 minecraft:podzol
execute if score #zs room matches 4 run fill 31 201 23 32 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 24 28 201 29 minecraft:podzol
execute if score #zs room matches 4 run fill 29 201 25 30 201 26 minecraft:podzol
execute if score #zs room matches 4 run fill 31 201 26 31 201 26 minecraft:podzol
execute if score #zs room matches 4 run fill 55 201 26 58 201 26 minecraft:podzol
execute if score #zs room matches 4 run fill 29 201 27 29 201 29 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 27 41 201 28 minecraft:podzol
execute if score #zs room matches 4 run fill 58 201 27 58 201 27 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 28 40 201 28 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 28 42 201 34 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 29 39 201 29 minecraft:podzol
execute if score #zs room matches 4 run fill 38 201 30 38 201 33 minecraft:podzol
execute if score #zs room matches 4 run fill 37 201 31 37 201 31 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 33 39 201 34 minecraft:podzol
execute if score #zs room matches 4 run fill 40 201 34 41 201 34 minecraft:podzol
execute if score #zs room matches 4 run fill 43 201 34 43 201 34 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 35 41 201 35 minecraft:podzol
execute if score #zs room matches 4 run fill 56 201 44 58 201 54 minecraft:podzol
execute if score #zs room matches 5 run fill 55 201 45 55 201 53 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 46 54 201 55 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 47 53 201 56 minecraft:podzol
execute if score #zs room matches 5 run fill 49 201 50 52 201 56 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 51 48 201 51 minecraft:podzol
execute if score #zs room matches 5 run fill 55 201 21 58 201 25 minecraft:dirt
execute if score #zs room matches 5 run fill 55 202 21 58 202 25 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 27 30 201 28 minecraft:dirt
execute if score #zs room matches 5 run fill 30 202 27 30 202 28 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 29 41 201 33 minecraft:dirt
execute if score #zs room matches 5 run fill 40 202 29 41 202 33 minecraft:podzol
execute if score #zs room matches 5 run fill 39 201 30 39 201 32 minecraft:dirt
execute if score #zs room matches 5 run fill 39 202 30 39 202 32 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 29 30 201 29 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 30 202 29 30 202 29 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 28 31 202 28 minecraft:dirt
execute if score #zs room matches 5 run fill 31 203 28 31 203 28 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 27 31 202 27 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 31 203 27 31 203 27 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 29 31 202 29 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 31 203 29 31 203 29 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 26 32 203 27 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 32 204 26 32 204 27 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 26 38 203 29 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 36 204 26 38 204 29 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 26 35 203 29 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 33 204 26 35 204 29 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 28 32 203 29 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 32 204 28 32 204 29 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 48 52 205 48 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 51 206 48 52 206 48 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 47 52 205 47 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 51 206 47 52 206 47 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 21 38 207 23 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 36 208 21 38 208 23 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 24 30 207 24 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 30 208 24 30 208 24 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 24 47 207 24 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 47 208 24 47 208 24 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 23 30 207 23 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 29 208 23 30 208 23 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 23 48 207 23 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 47 208 23 48 208 23 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 24 29 207 24 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 29 208 24 29 208 24 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 24 48 207 24 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 48 208 24 48 208 24 minecraft:podzol
execute if score #zs room matches 5 positioned 29 201 34 run function rlk:room/prop/i_house_a
execute if score #zs room matches 5 positioned 44 201 43 run function rlk:room/prop/i_shop_r1
execute if score #zs room matches 5 positioned 41 201 58 run function rlk:room/prop/i_pillar
execute if score #zs room matches 5 positioned 46 201 35 run function rlk:room/prop/i_rock
execute if score #zs room matches 5 positioned 50 201 41 run function rlk:room/prop/i_sakura
execute if score #zs room matches 5 positioned 56 201 56 run function rlk:room/prop/i_lantern
execute if score #zs room matches 5 positioned 40 201 24 run function rlk:room/prop/i_pillar
execute if score #zs room matches 5 positioned 49 201 43 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 5 positioned 52 202 52 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 5 positioned 38 202 33 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 5 positioned 52 201 57 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned 51 201 49 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned 38 202 33 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 41 201 46 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned 30 201 30 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 21 201 36 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 42 201 36 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 28 202 23 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned 53 201 57 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 49 201 22 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 50 201 43 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 48 201 21 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned 26 202 23 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 44 201 54 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned 58 203 22 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 50 201 49 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned 26 202 26 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 47 201 44 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned 33 205 27 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 43 201 27 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 27 201 36 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 32 201 38 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 45 201 36 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 run setblock 29 209 24 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 36 209 23 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 37 209 22 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 37 209 23 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 38 209 22 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 47 209 23 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 47 209 24 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 48 209 24 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 51 207 47 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 52 207 47 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 32 205 26 minecraft:dark_oak_fence[east=true] keep
execute if score #zs room matches 5 run setblock 33 205 26 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 5 run setblock 33 205 29 minecraft:dark_oak_fence[east=true] keep
execute if score #zs room matches 5 run setblock 34 205 26 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 5 run setblock 34 205 29 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 5 run setblock 35 205 26 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 5 run setblock 35 205 29 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 5 run setblock 36 205 26 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 5 run setblock 36 205 29 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 5 run setblock 37 205 26 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 5 run setblock 37 205 29 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 5 run setblock 38 205 26 minecraft:dark_oak_fence[west=true,south=true] keep
execute if score #zs room matches 5 run setblock 38 205 27 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 5 run setblock 38 205 28 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 5 run setblock 38 205 29 minecraft:dark_oak_fence[west=true,north=true] keep
return 6
