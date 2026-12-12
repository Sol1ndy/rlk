# 구역 건설 (boss6_2, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 3 run fill 20 201 -39 38 208 -21 minecraft:air
execute if score #zs room matches 3 run fill 20 209 -39 38 209 -21 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 -20 39 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 -1 38 209 -1 minecraft:stone
execute if score #zs room matches 5 run fill 20 201 -20 38 208 -2 minecraft:air
execute if score #zs room matches 5 run fill 20 209 -20 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 11 200 -24 14 200 -22 minecraft:moss_block
execute if score #zs room matches 5 run fill 35 200 -39 37 200 -36 minecraft:moss_block
execute if score #zs room matches 5 run fill 35 200 -10 36 200 -8 minecraft:moss_block
execute if score #zs room matches 5 run fill 19 200 -19 21 200 -16 minecraft:packed_mud
execute if score #zs room matches 5 run fill 24 200 -30 28 200 -28 minecraft:gravel
execute if score #zs room matches 5 run fill 24 200 -37 28 200 -35 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 25 200 -6 26 200 -4 minecraft:gravel
execute if score #zs room matches 5 run fill 21 200 -5 25 200 -2 minecraft:moss_block
execute if score #zs room matches 5 run fill 4 200 -23 6 200 -20 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 21 200 -9 22 200 -7 minecraft:packed_mud
execute if score #zs room matches 5 run fill 4 200 -21 8 200 -20 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 11 200 -12 14 200 -9 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 22 200 -17 26 200 -15 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 2 200 -30 3 200 -28 minecraft:packed_mud
execute if score #zs room matches 5 run fill 21 200 -38 23 200 -36 minecraft:gravel
execute if score #zs room matches 5 run fill 0 202 -26 0 205 -26 minecraft:andesite
execute if score #zs room matches 5 run fill 0 205 -38 0 205 -34 minecraft:calcite
execute if score #zs room matches 5 run fill 0 210 -37 0 210 -35 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 209 -38 0 210 -33 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 6 203 -40 7 204 -40 minecraft:calcite
execute if score #zs room matches 5 run fill 14 202 -40 17 204 -40 minecraft:cobblestone
execute if score #zs room matches 5 run fill 0 207 -40 5 207 -40 minecraft:calcite
execute if score #zs room matches 5 run fill 10 210 -40 11 210 -40 minecraft:andesite
execute if score #zs room matches 5 run fill 3 210 -40 7 210 -40 minecraft:moss_block
execute if score #zs room matches 5 run fill 14 201 -40 14 210 -40 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 0 202 -18 0 202 -15 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 209 -18 0 210 -14 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 209 -14 0 210 -9 minecraft:calcite
execute if score #zs room matches 5 run fill 14 201 -1 14 210 -1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 14 209 -1 15 210 -1 minecraft:calcite
execute if score #zs room matches 5 run fill 10 201 -1 10 210 -1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 39 210 -22 39 210 -22 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 203 -35 39 204 -32 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 204 -23 39 207 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 210 -30 39 210 -30 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 209 -32 39 210 -27 minecraft:calcite
execute if score #zs room matches 5 run fill 24 205 -40 27 205 -40 minecraft:calcite
execute if score #zs room matches 5 run fill 36 202 -40 37 205 -40 minecraft:andesite
execute if score #zs room matches 5 run fill 25 209 -40 28 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 21 209 -40 23 209 -40 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 206 -17 39 208 -13 minecraft:andesite
execute if score #zs room matches 5 run fill 39 202 -20 39 203 -19 minecraft:tuff
execute if score #zs room matches 5 run fill 39 201 -8 39 203 -8 minecraft:andesite
execute if score #zs room matches 5 run fill 30 209 -1 32 210 -1 minecraft:tuff
execute if score #zs room matches 5 run fill 23 201 -1 23 210 -1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 21 205 -1 24 208 -1 minecraft:cobblestone
execute if score #zs room matches 5 run fill 25 209 -1 28 209 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill 23 210 -1 28 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 31 207 -1 36 209 -1 minecraft:calcite
execute if score #zs room matches 5 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -40 19 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -39 19 210 -21 minecraft:air
execute if score #zs room matches 5 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 1 210 -1 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 1 210 -20 19 210 -2 minecraft:air
execute if score #zs room matches 6 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 20 210 -40 38 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 20 210 -39 38 210 -21 minecraft:air
execute if score #zs room matches 6 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 20 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 20 210 -20 38 210 -2 minecraft:air
execute if score #zs room matches 6 positioned 16 201 -35 run function rlk:room/prop/i_house_b_r2
execute if score #zs room matches 6 positioned 5 201 -13 run function rlk:room/prop/i_house_b_r1
execute if score #zs room matches 6 positioned 33 201 -29 run function rlk:room/prop/i_house_c_r3
execute if score #zs room matches 6 positioned 34 201 -7 run function rlk:room/prop/i_house_a_r3
execute if score #zs room matches 6 positioned 22 201 -29 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 38 201 -35 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 4 201 -26 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 23 201 -8 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned 20 201 -12 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned 10 201 -39 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 34 201 -30 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 20 201 -23 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned 33 201 -7 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 24 201 -8 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 30 201 -11 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 2 201 -33 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 3 201 -12 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 1 201 -6 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 30 201 -23 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 16 201 -35 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 30 201 -31 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned 15 201 -26 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 29 201 -38 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 27 201 -8 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 9 201 -5 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 4 201 -17 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 16 201 -21 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 2 201 -5 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned 30 201 -14 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 37 201 -36 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 28 201 -34 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 24 201 -9 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 20 201 -20 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 37 201 -15 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 21 201 -25 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 11 201 -36 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned 18 201 -6 run function rlk:room/prop/i_petal
return 7
