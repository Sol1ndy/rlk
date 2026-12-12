# 구역 건설 (boss2_2, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 0 39 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 1 39 208 19 minecraft:air
execute if score #zs room matches 1 run fill 21 209 1 39 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 20 20 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 39 39 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 20 39 208 38 minecraft:air
execute if score #zs room matches 2 run fill 21 209 20 39 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 0 59 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 0 59 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 0 58 209 0 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 1 58 208 19 minecraft:air
execute if score #zs room matches 4 run fill 40 209 1 58 209 19 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 20 59 200 39 minecraft:podzol
execute if score #zs room matches 4 run fill 59 201 20 59 209 39 minecraft:stone
execute if score #zs room matches 5 run fill 40 201 39 58 209 39 minecraft:stone
execute if score #zs room matches 5 run fill 40 201 20 58 208 38 minecraft:air
execute if score #zs room matches 5 run fill 40 209 20 58 209 38 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 42 200 35 46 200 38 minecraft:gravel
execute if score #zs room matches 5 run fill 51 200 15 52 200 17 minecraft:moss_block
execute if score #zs room matches 5 run fill 50 200 22 53 200 24 minecraft:packed_mud
execute if score #zs room matches 5 run fill 37 200 26 38 200 27 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 34 200 36 35 200 38 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 43 200 11 44 200 14 minecraft:gravel
execute if score #zs room matches 5 run fill 28 200 16 31 200 18 minecraft:gravel
execute if score #zs room matches 5 run fill 20 209 7 20 209 9 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 205 13 20 205 13 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 210 8 20 210 12 minecraft:andesite
execute if score #zs room matches 5 run fill 20 210 0 20 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 205 13 20 205 16 minecraft:calcite
execute if score #zs room matches 5 run fill 20 205 5 20 205 8 minecraft:andesite
execute if score #zs room matches 5 run fill 32 202 0 32 204 0 minecraft:andesite
execute if score #zs room matches 5 run fill 35 201 0 36 204 0 minecraft:andesite
execute if score #zs room matches 5 run fill 28 210 0 31 210 0 minecraft:andesite
execute if score #zs room matches 5 run fill 28 209 0 31 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 23 209 0 26 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 31 201 0 31 201 0 minecraft:andesite
execute if score #zs room matches 5 run fill 20 201 27 20 210 27 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 20 205 25 20 206 26 minecraft:calcite
execute if score #zs room matches 5 run fill 20 210 21 20 210 25 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 209 24 20 210 26 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 210 20 20 210 21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 26 209 39 31 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 27 209 39 27 210 39 minecraft:cobblestone
execute if score #zs room matches 5 run fill 36 201 39 36 210 39 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 31 205 39 34 208 39 minecraft:andesite
execute if score #zs room matches 5 run fill 22 210 39 27 210 39 minecraft:andesite
execute if score #zs room matches 5 run fill 59 207 1 59 210 6 minecraft:tuff
execute if score #zs room matches 5 run fill 59 209 7 59 209 11 minecraft:tuff
execute if score #zs room matches 5 run fill 59 210 11 59 210 14 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 210 1 59 210 6 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 209 6 59 210 10 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 210 6 59 210 10 minecraft:calcite
execute if score #zs room matches 5 run fill 54 206 0 54 207 0 minecraft:andesite
execute if score #zs room matches 5 run fill 45 201 0 45 210 0 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 51 209 0 55 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 43 204 0 44 205 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill 40 210 0 43 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 204 27 59 205 30 minecraft:calcite
execute if score #zs room matches 5 run fill 59 202 20 59 205 20 minecraft:andesite
execute if score #zs room matches 5 run fill 59 206 29 59 209 30 minecraft:andesite
execute if score #zs room matches 5 run fill 59 209 28 59 210 31 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 6 run fill 59 201 27 59 210 27 minecraft:stripped_dark_oak_log
execute if score #zs room matches 6 run fill 59 209 34 59 210 34 minecraft:calcite
execute if score #zs room matches 6 run fill 43 206 39 44 208 39 minecraft:cobblestone
execute if score #zs room matches 6 run fill 40 210 39 42 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 6 run fill 57 205 39 59 205 39 minecraft:andesite
execute if score #zs room matches 6 run fill 47 210 39 52 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 6 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 21 210 0 39 210 0 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 21 210 1 39 210 19 minecraft:air
execute if score #zs room matches 6 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 21 210 39 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 21 210 20 39 210 38 minecraft:air
execute if score #zs room matches 6 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 210 0 58 210 0 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 210 1 58 210 19 minecraft:air
execute if score #zs room matches 6 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 210 39 58 210 39 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 210 20 58 210 38 minecraft:air
execute if score #zs room matches 6 positioned 25 201 20 run function rlk:room/prop/i_house_b_r1
execute if score #zs room matches 6 positioned 54 201 13 run function rlk:room/prop/i_house_a_r3
execute if score #zs room matches 6 positioned 45 201 34 run function rlk:room/prop/i_house_b
execute if score #zs room matches 6 positioned 32 201 20 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 34 201 20 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 33 201 28 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 40 201 6 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 29 201 3 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 53 201 36 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 37 201 30 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 21 201 20 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned 22 201 36 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 47 201 10 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 22 201 37 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 55 201 22 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 29 201 37 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 55 201 10 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 54 201 22 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 57 201 4 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned 40 201 16 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 50 201 35 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 54 201 31 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 37 201 38 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 29 201 10 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 30 201 34 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned 32 201 27 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 58 201 8 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 47 201 29 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 25 201 18 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 22 201 15 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 37 201 9 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 57 201 8 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 27 201 26 run function rlk:room/prop/i_flower
execute if score #zs room matches 6 positioned 33 201 8 run function rlk:room/prop/i_petal
execute if score #zs room matches 6 positioned 47 201 35 run function rlk:room/prop/i_grass
execute if score #zs room matches 6 positioned 45 201 32 run function rlk:room/prop/i_petal
return 7
