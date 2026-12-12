# 구역 건설 (boss4_2, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 4 run fill 40 201 19 58 209 19 minecraft:stone
execute if score #zs room matches 5 run fill 40 201 0 58 208 18 minecraft:air
execute if score #zs room matches 5 run fill 40 209 0 58 209 18 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 31 200 -4 33 200 -1 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 21 200 -7 24 200 -6 minecraft:gravel
execute if score #zs room matches 5 run fill 39 200 -2 43 200 0 minecraft:gravel
execute if score #zs room matches 5 run fill 34 200 11 38 200 13 minecraft:moss_block
execute if score #zs room matches 5 run fill 50 200 -1 53 200 0 minecraft:gravel
execute if score #zs room matches 5 run fill 20 210 -12 20 210 -9 minecraft:calcite
execute if score #zs room matches 5 run fill 20 209 -12 20 210 -7 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 210 -14 20 210 -13 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 210 -17 20 210 -15 minecraft:andesite
execute if score #zs room matches 5 run fill 20 209 -4 20 209 -4 minecraft:tuff
execute if score #zs room matches 5 run fill 20 210 -14 20 210 -12 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 33 206 -20 38 207 -20 minecraft:calcite
execute if score #zs room matches 5 run fill 21 210 -20 25 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 34 201 -20 34 210 -20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 25 207 -20 25 208 -20 minecraft:moss_block
execute if score #zs room matches 5 run fill 21 210 -20 25 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 209 -20 25 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 202 5 20 202 7 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 208 13 20 209 13 minecraft:calcite
execute if score #zs room matches 5 run fill 20 210 8 20 210 11 minecraft:tuff
execute if score #zs room matches 5 run fill 20 201 9 20 210 9 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 30 206 19 32 208 19 minecraft:calcite
execute if score #zs room matches 5 run fill 33 203 19 35 206 19 minecraft:tuff
execute if score #zs room matches 5 run fill 21 201 19 21 210 19 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 23 209 19 28 210 19 minecraft:andesite
execute if score #zs room matches 5 run fill 25 204 19 29 205 19 minecraft:moss_block
execute if score #zs room matches 5 run fill 59 209 -19 59 210 -17 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 207 -16 59 209 -14 minecraft:andesite
execute if score #zs room matches 5 run fill 59 210 -4 59 210 -3 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 209 -12 59 209 -12 minecraft:moss_block
execute if score #zs room matches 5 run fill 59 210 -12 59 210 -8 minecraft:cobblestone
execute if score #zs room matches 5 run fill 59 204 -14 59 207 -9 minecraft:andesite
execute if score #zs room matches 5 run fill 47 202 -20 50 204 -20 minecraft:calcite
execute if score #zs room matches 5 run fill 53 210 -20 53 210 -20 minecraft:tuff
execute if score #zs room matches 5 run fill 47 209 -20 52 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 46 201 -20 48 204 -20 minecraft:calcite
execute if score #zs room matches 5 run fill 59 203 7 59 206 11 minecraft:tuff
execute if score #zs room matches 5 run fill 59 205 16 59 208 19 minecraft:moss_block
execute if score #zs room matches 5 run fill 59 208 16 59 209 18 minecraft:moss_block
execute if score #zs room matches 5 run fill 59 210 4 59 210 5 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 209 14 59 210 15 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 51 201 19 51 210 19 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 52 209 19 53 210 19 minecraft:andesite
execute if score #zs room matches 5 run fill 47 210 19 49 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -20 39 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -19 39 210 -1 minecraft:air
execute if score #zs room matches 6 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 21 210 19 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 21 210 0 39 210 18 minecraft:air
execute if score #zs room matches 6 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 210 -20 58 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 210 -19 58 210 -1 minecraft:air
execute if score #zs room matches 6 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 210 19 58 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 210 0 58 210 18 minecraft:air
execute if score #zs room matches 6 positioned 34 201 14 run function rlk:room/prop/i_house_b
execute if score #zs room matches 6 positioned 50 201 -16 run function rlk:room/prop/i_shop_r2
execute if score #zs room matches 6 positioned 53 201 -11 run function rlk:room/prop/i_house_c_r3
execute if score #zs room matches 6 positioned 54 201 14 run function rlk:room/prop/i_house_a_r3
execute if score #zs room matches 6 positioned 40 201 0 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned 24 201 -5 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned 33 201 -8 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 30 201 -6 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 51 201 3 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 32 201 10 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 32 201 -13 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned 45 201 16 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 36 201 1 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned 49 201 8 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 56 201 -10 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned 47 201 1 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 37 201 1 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 44 201 16 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 40 201 8 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 54 201 3 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 51 201 0 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 46 201 -8 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 54 201 -16 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 22 201 -14 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 32 201 -3 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned 34 201 11 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 50 201 17 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 24 201 9 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 41 201 -6 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 33 201 2 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 53 201 -12 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned 35 201 -5 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned 36 201 -13 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 37 201 -13 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 41 201 17 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 22 201 -10 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 26 201 12 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 44 201 4 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 57 201 16 run function rlk:room/prop/i_flower
return 7
