# 구역 건설 (levelup3_5, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 0 -41 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 0 -60 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 0 -41 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 0 -42 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 1 -42 208 19 minecraft:air
execute if score #zs room matches 1 run fill -59 209 1 -42 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 20 -41 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill -60 201 20 -60 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -41 201 20 -41 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 39 -42 209 39 minecraft:stone
execute if score #zs room matches 3 run fill -59 201 20 -42 208 38 minecraft:air
execute if score #zs room matches 3 run fill -59 209 20 -42 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -49 200 15 -46 200 16 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -46 200 24 -42 200 25 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -46 200 28 -45 200 29 minecraft:gravel
execute if score #zs room matches 3 run fill -55 200 15 -52 200 17 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -50 200 1 -49 200 3 minecraft:calcite
execute if score #zs room matches 3 run fill -46 200 11 -44 200 13 minecraft:moss_block
execute if score #zs room matches 3 run fill -60 204 7 -60 204 10 minecraft:moss_block
execute if score #zs room matches 3 run fill -60 209 5 -60 210 8 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -60 210 6 -60 210 9 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -60 210 2 -60 210 3 minecraft:calcite
execute if score #zs room matches 3 run fill -60 209 11 -60 210 14 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -60 210 9 -60 210 12 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -41 202 3 -41 203 5 minecraft:calcite
execute if score #zs room matches 3 run fill -41 206 10 -41 209 15 minecraft:moss_block
execute if score #zs room matches 3 run fill -41 210 3 -41 210 3 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -41 205 4 -41 208 6 minecraft:moss_block
execute if score #zs room matches 3 run fill -41 204 7 -41 204 9 minecraft:moss_block
execute if score #zs room matches 3 run fill -44 209 0 -41 210 0 minecraft:moss_block
execute if score #zs room matches 3 run fill -56 210 0 -55 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -48 201 0 -45 203 0 minecraft:calcite
execute if score #zs room matches 3 run fill -56 208 0 -54 210 0 minecraft:prismarine
execute if score #zs room matches 3 run fill -60 204 31 -60 207 34 minecraft:prismarine
execute if score #zs room matches 3 run fill -60 210 26 -60 210 26 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -60 208 20 -60 209 23 minecraft:diorite
execute if score #zs room matches 3 run fill -60 207 34 -60 207 35 minecraft:calcite
execute if score #zs room matches 3 run fill -41 202 36 -41 204 36 minecraft:calcite
execute if score #zs room matches 3 run fill -41 209 21 -41 210 26 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -41 203 26 -41 206 31 minecraft:diorite
execute if score #zs room matches 3 run fill -41 204 21 -41 205 26 minecraft:prismarine
execute if score #zs room matches 3 run fill -55 209 39 -53 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -45 208 39 -41 210 39 minecraft:prismarine
execute if score #zs room matches 3 run fill -53 206 39 -51 206 39 minecraft:calcite
execute if score #zs room matches 3 run fill -52 209 39 -48 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -41 210 0 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 0 -42 210 0 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 1 -42 210 19 minecraft:air
execute if score #zs room matches 3 run fill -60 210 20 -60 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -41 210 20 -41 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 39 -42 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 20 -42 210 38 minecraft:air
execute if score #zs room matches 3 run fill -57 201 4 -57 201 9 minecraft:podzol
execute if score #zs room matches 3 run fill -58 201 5 -58 201 9 minecraft:podzol
execute if score #zs room matches 3 run fill -56 201 6 -50 201 9 minecraft:podzol
execute if score #zs room matches 3 run fill -59 201 8 -59 201 8 minecraft:podzol
execute if score #zs room matches 3 run fill -49 201 8 -49 201 8 minecraft:podzol
execute if score #zs room matches 3 run fill -57 201 32 -56 201 34 minecraft:podzol
execute if score #zs room matches 3 run fill -58 201 33 -58 201 36 minecraft:podzol
execute if score #zs room matches 3 run fill -59 201 34 -59 201 38 minecraft:podzol
execute if score #zs room matches 3 run fill -55 201 34 -49 201 34 minecraft:podzol
execute if score #zs room matches 3 run fill -50 201 35 -48 201 36 minecraft:podzol
execute if score #zs room matches 3 run fill -49 201 37 -48 201 38 minecraft:podzol
execute if score #zs room matches 3 run fill -57 201 35 -51 201 38 minecraft:dirt
execute if score #zs room matches 3 run fill -57 202 35 -51 202 38 minecraft:podzol
execute if score #zs room matches 4 run fill -58 201 37 -58 201 38 minecraft:dirt
execute if score #zs room matches 4 run fill -58 202 37 -58 202 38 minecraft:podzol
execute if score #zs room matches 4 run fill -50 201 37 -50 201 38 minecraft:dirt
execute if score #zs room matches 4 run fill -50 202 37 -50 202 38 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 26 -58 207 28 minecraft:calcite
execute if score #zs room matches 4 run fill -59 208 26 -58 208 28 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 24 -58 207 25 minecraft:diorite
execute if score #zs room matches 4 run fill -59 208 24 -58 208 25 minecraft:podzol
execute if score #zs room matches 4 run fill -60 186 11 -53 199 15 minecraft:stone
execute if score #zs room matches 4 run fill -51 186 11 -41 199 15 minecraft:stone
execute if score #zs room matches 5 run fill -54 186 26 -49 199 32 minecraft:stone
execute if score #zs room matches 5 run fill -59 186 12 -54 186 14 minecraft:clay
execute if score #zs room matches 5 run fill -59 187 12 -54 188 14 minecraft:water
execute if score #zs room matches 5 run fill -59 189 12 -54 201 14 minecraft:air
execute if score #zs room matches 6 run fill -50 186 12 -42 186 14 minecraft:clay
execute if score #zs room matches 6 run fill -50 187 12 -42 188 14 minecraft:water
execute if score #zs room matches 6 run fill -50 189 12 -42 201 14 minecraft:air
execute if score #zs room matches 6 run fill -53 186 27 -50 186 31 minecraft:clay
execute if score #zs room matches 6 run fill -53 187 27 -50 188 31 minecraft:water
execute if score #zs room matches 6 run fill -53 189 27 -50 201 31 minecraft:air
execute if score #zs room matches 6 run fill -57 199 17 -55 199 18 minecraft:clay
execute if score #zs room matches 6 run fill -57 200 17 -55 200 18 minecraft:water
execute if score #zs room matches 6 run fill -47 199 33 -47 199 38 minecraft:clay
execute if score #zs room matches 6 run fill -47 200 33 -47 200 38 minecraft:water
execute if score #zs room matches 6 run fill -46 199 36 -44 199 38 minecraft:clay
execute if score #zs room matches 6 run fill -46 200 36 -44 200 38 minecraft:water
execute if score #zs room matches 6 run fill -58 200 17 -58 200 17 minecraft:sand
execute if score #zs room matches 6 run fill -58 200 19 -58 200 19 minecraft:sand
execute if score #zs room matches 6 run fill -56 200 19 -56 200 19 minecraft:sand
execute if score #zs room matches 6 run fill -47 200 32 -47 200 32 minecraft:sand
execute if score #zs room matches 6 run fill -48 200 34 -48 200 34 minecraft:sand
execute if score #zs room matches 6 run fill -43 200 36 -43 200 38 minecraft:sand
execute if score #zs room matches 6 run setblock -47 200 34 minecraft:seagrass
execute if score #zs room matches 6 run setblock -47 200 36 minecraft:seagrass
execute if score #zs room matches 6 positioned -53 202 6 run function rlk:room/prop/fo_rock
execute if score #zs room matches 6 positioned -46 201 6 run function rlk:room/prop/fo_rock
execute if score #zs room matches 6 positioned -53 201 11 run function rlk:room/prop/fo_ruin_z
execute if score #zs room matches 6 positioned -53 203 38 run function rlk:room/prop/fo_crates
execute if score #zs room matches 6 positioned -59 202 8 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 6 positioned -55 201 25 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 6 positioned -48 201 9 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 6 positioned -54 202 9 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -57 201 29 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -46 201 22 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -58 201 12 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -54 201 27 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -42 201 29 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -54 201 11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -52 201 1 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -58 201 15 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -43 201 18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -55 201 20 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -50 201 4 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -42 201 7 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -47 201 10 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 run setblock -59 209 25 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -59 209 26 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -59 209 27 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -59 209 28 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -58 209 24 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -58 209 26 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -58 209 27 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -58 209 28 minecraft:short_grass keep
execute if score #zs room matches 7 positioned -47 201 27 run function rlk:room/prop/fo_tree_b
execute if score #zs room matches 7 positioned -47 201 27 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -49 201 24 run function rlk:room/prop/p_grass
return 7
