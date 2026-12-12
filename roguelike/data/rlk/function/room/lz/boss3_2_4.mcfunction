# 구역 건설 (boss3_2, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -40 19 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -39 19 208 -21 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -39 19 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -1 19 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -20 19 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -20 19 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill 39 201 -40 39 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 -40 38 209 -40 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 -39 38 208 -21 minecraft:air
execute if score #zs room matches 4 run fill 20 209 -39 38 209 -21 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 -20 39 209 -1 minecraft:stone
execute if score #zs room matches 5 run fill 20 201 -1 38 209 -1 minecraft:stone
execute if score #zs room matches 5 run fill 20 201 -20 38 208 -2 minecraft:air
execute if score #zs room matches 5 run fill 20 209 -20 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 27 200 -36 31 200 -34 minecraft:gravel
execute if score #zs room matches 5 run fill 33 200 -19 34 200 -18 minecraft:moss_block
execute if score #zs room matches 5 run fill 4 200 -29 6 200 -26 minecraft:moss_block
execute if score #zs room matches 5 run fill 12 200 -31 15 200 -28 minecraft:gravel
execute if score #zs room matches 5 run fill 12 200 -28 14 200 -27 minecraft:packed_mud
execute if score #zs room matches 5 run fill 26 200 -20 27 200 -18 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 7 200 -5 8 200 -3 minecraft:gravel
execute if score #zs room matches 5 run fill 28 200 -5 30 200 -4 minecraft:moss_block
execute if score #zs room matches 5 run fill 21 200 -34 22 200 -32 minecraft:moss_block
execute if score #zs room matches 5 run fill 8 200 -4 9 200 -3 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 20 200 -19 23 200 -18 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 6 200 -24 10 200 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 201 -24 0 210 -24 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 0 209 -38 0 210 -36 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 208 -40 0 208 -37 minecraft:calcite
execute if score #zs room matches 5 run fill 0 208 -36 0 208 -33 minecraft:tuff
execute if score #zs room matches 5 run fill 0 210 -38 0 210 -36 minecraft:cobblestone
execute if score #zs room matches 5 run fill 0 208 -40 4 209 -40 minecraft:moss_block
execute if score #zs room matches 5 run fill 12 210 -40 16 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 13 201 -40 13 210 -40 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 0 202 -1 0 205 -1 minecraft:andesite
execute if score #zs room matches 5 run fill 0 209 -19 0 210 -16 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 209 -6 0 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 14 204 -1 16 204 -1 minecraft:calcite
execute if score #zs room matches 5 run fill 9 210 -1 13 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 7 210 -1 11 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 1 202 -1 5 202 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill 2 209 -1 5 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 209 -36 39 210 -36 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 210 -31 39 210 -29 minecraft:tuff
execute if score #zs room matches 5 run fill 39 203 -34 39 206 -31 minecraft:calcite
execute if score #zs room matches 5 run fill 39 207 -25 39 207 -21 minecraft:calcite
execute if score #zs room matches 5 run fill 39 201 -24 39 210 -24 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 26 207 -40 29 208 -40 minecraft:moss_block
execute if score #zs room matches 5 run fill 24 202 -40 29 202 -40 minecraft:moss_block
execute if score #zs room matches 5 run fill 24 209 -40 27 210 -40 minecraft:moss_block
execute if score #zs room matches 6 run fill 33 202 -40 33 202 -40 minecraft:tuff
execute if score #zs room matches 6 run fill 39 204 -5 39 207 -5 minecraft:calcite
execute if score #zs room matches 6 run fill 39 210 -20 39 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 6 run fill 39 206 -10 39 206 -9 minecraft:andesite
execute if score #zs room matches 6 run fill 39 210 -14 39 210 -14 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 6 run fill 39 210 -10 39 210 -5 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 6 run fill 39 202 -17 39 203 -12 minecraft:andesite
execute if score #zs room matches 6 run fill 26 205 -1 29 207 -1 minecraft:andesite
execute if score #zs room matches 6 run fill 28 201 -1 28 210 -1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 6 run fill 34 208 -1 37 208 -1 minecraft:moss_block
execute if score #zs room matches 6 run fill 28 201 -1 28 201 -1 minecraft:cobblestone
execute if score #zs room matches 6 run fill 32 204 -1 35 204 -1 minecraft:tuff
execute if score #zs room matches 6 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 1 210 -40 19 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 1 210 -39 19 210 -21 minecraft:air
execute if score #zs room matches 6 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 1 210 -1 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 1 210 -20 19 210 -2 minecraft:air
execute if score #zs room matches 6 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 20 210 -40 38 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 20 210 -39 38 210 -21 minecraft:air
execute if score #zs room matches 6 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 20 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 20 210 -20 38 210 -2 minecraft:air
execute if score #zs room matches 6 positioned 7 201 -35 run function rlk:room/prop/i_house_b_r2
execute if score #zs room matches 6 positioned 28 201 -34 run function rlk:room/prop/i_house_c_r2
execute if score #zs room matches 6 positioned 35 201 -8 run function rlk:room/prop/i_shop_r3
execute if score #zs room matches 6 positioned 22 201 -35 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 23 201 -24 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 2 201 -33 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 14 201 -4 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned 1 201 -2 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 36 201 -3 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 2 201 -4 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 34 201 -6 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned 29 201 -17 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 8 201 -28 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 15 201 -5 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 37 201 -32 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 4 201 -33 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 26 201 -24 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 15 201 -25 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 15 201 -11 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 10 201 -20 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 10 201 -29 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 8 201 -38 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 36 201 -28 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 20 201 -17 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 23 201 -8 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 31 201 -5 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 18 201 -33 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 15 201 -31 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 26 201 -25 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 13 201 -36 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 37 201 -29 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 2 201 -29 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 8 201 -15 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 8 201 -19 run function rlk:room/prop/i_petal
return 7
