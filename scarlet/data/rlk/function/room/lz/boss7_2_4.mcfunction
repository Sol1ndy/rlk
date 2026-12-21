# 구역 건설 (boss7_2, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -20 39 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -19 39 208 -1 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -19 39 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 19 39 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 0 39 208 18 minecraft:air
execute if score #zs room matches 2 run fill 21 209 0 39 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -20 59 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 -20 59 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -20 58 209 -20 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 -19 58 208 -1 minecraft:air
execute if score #zs room matches 4 run fill 40 209 -19 58 209 -1 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 0 59 200 19 minecraft:podzol
execute if score #zs room matches 4 run fill 59 201 0 59 209 19 minecraft:stone
execute if score #zs room matches 5 run fill 40 201 19 58 209 19 minecraft:stone
execute if score #zs room matches 5 run fill 40 201 0 58 208 18 minecraft:air
execute if score #zs room matches 5 run fill 40 209 0 58 209 18 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 43 200 -16 44 200 -14 minecraft:packed_mud
execute if score #zs room matches 5 run fill 44 200 8 47 200 10 minecraft:packed_mud
execute if score #zs room matches 5 run fill 44 200 -3 46 200 -1 minecraft:gravel
execute if score #zs room matches 5 run fill 37 200 10 41 200 13 minecraft:gravel
execute if score #zs room matches 5 run fill 46 200 14 50 200 15 minecraft:moss_block
execute if score #zs room matches 5 run fill 26 200 -14 30 200 -12 minecraft:gravel
execute if score #zs room matches 5 run fill 54 200 -14 56 200 -12 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 46 200 14 47 200 15 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 26 200 -19 30 200 -17 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 34 200 -9 37 200 -8 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 45 200 8 46 200 11 minecraft:moss_block
execute if score #zs room matches 5 run fill 55 200 -16 56 200 -15 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 200 -12 43 200 -11 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 20 209 -16 20 210 -16 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 209 -6 20 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 209 -11 20 210 -7 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 201 -6 20 203 -5 minecraft:moss_block
execute if score #zs room matches 5 run fill 26 201 -20 31 201 -20 minecraft:cobblestone
execute if score #zs room matches 5 run fill 34 209 -20 38 210 -20 minecraft:cobblestone
execute if score #zs room matches 5 run fill 26 208 -20 28 208 -20 minecraft:moss_block
execute if score #zs room matches 5 run fill 38 209 -20 39 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 30 203 -20 35 203 -20 minecraft:calcite
execute if score #zs room matches 5 run fill 20 202 5 20 203 8 minecraft:andesite
execute if score #zs room matches 5 run fill 20 209 6 20 210 10 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 208 16 20 210 17 minecraft:andesite
execute if score #zs room matches 5 run fill 20 209 1 20 210 6 minecraft:andesite
execute if score #zs room matches 5 run fill 20 205 2 20 206 7 minecraft:andesite
execute if score #zs room matches 5 run fill 21 209 19 26 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 35 201 19 36 202 19 minecraft:andesite
execute if score #zs room matches 5 run fill 29 209 19 32 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 209 -10 59 210 -7 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 209 -7 59 210 -5 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 204 -16 59 205 -11 minecraft:andesite
execute if score #zs room matches 5 run fill 59 201 -15 59 201 -12 minecraft:cobblestone
execute if score #zs room matches 5 run fill 59 209 -19 59 210 -15 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 47 201 -20 47 210 -20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 45 203 -20 45 204 -20 minecraft:tuff
execute if score #zs room matches 5 run fill 45 210 -20 50 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 209 17 59 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 6 run fill 59 201 3 59 203 6 minecraft:moss_block
execute if score #zs room matches 6 run fill 59 203 11 59 204 14 minecraft:tuff
execute if score #zs room matches 6 run fill 59 201 16 59 204 16 minecraft:cobblestone
execute if score #zs room matches 6 run fill 59 201 5 59 210 5 minecraft:stripped_dark_oak_log
execute if score #zs room matches 6 run fill 59 204 9 59 205 12 minecraft:andesite
execute if score #zs room matches 6 run fill 44 203 19 48 204 19 minecraft:andesite
execute if score #zs room matches 6 run fill 54 201 19 54 210 19 minecraft:stripped_dark_oak_log
execute if score #zs room matches 6 run fill 52 210 19 52 210 19 minecraft:tuff
execute if score #zs room matches 6 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 21 210 -20 39 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 21 210 -19 39 210 -1 minecraft:air
execute if score #zs room matches 6 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 21 210 19 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 21 210 0 39 210 18 minecraft:air
execute if score #zs room matches 6 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 210 -20 58 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 210 -19 58 210 -1 minecraft:air
execute if score #zs room matches 6 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 210 19 58 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 210 0 58 210 18 minecraft:air
execute if score #zs room matches 6 positioned 24 201 -12 run function rlk:room/prop/i_shop_r1
execute if score #zs room matches 6 positioned 54 201 -8 run function rlk:room/prop/i_house_a_r3
execute if score #zs room matches 6 positioned 53 201 6 run function rlk:room/prop/i_house_c_r3
execute if score #zs room matches 6 positioned 32 201 15 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned 38 201 -10 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 38 201 -10 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 32 201 -12 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 22 201 10 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 32 201 0 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned 36 201 8 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 58 201 -5 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 27 201 -13 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned 36 201 -19 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 37 201 -1 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 29 201 -16 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 44 201 -2 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 43 201 -6 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 50 201 -8 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 24 201 13 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 56 201 -13 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 25 201 -18 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 27 201 -17 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 25 201 -2 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 21 201 13 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 50 201 -15 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 27 201 -13 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned 31 201 9 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 21 201 -16 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 39 201 -7 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 36 201 -18 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 33 201 -19 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 38 201 -7 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned 32 201 1 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 21 201 -3 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 33 201 18 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 28 201 -12 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 58 201 -14 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 41 201 -13 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 30 201 10 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 34 201 13 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned 22 201 3 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned 26 201 -13 run function rlk:room/prop/i_flower
return 7
