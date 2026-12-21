# 구역 건설 (levelup2_7, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 20 -41 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 20 -60 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 20 -41 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 20 -42 209 20 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 39 -42 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 21 -42 208 38 minecraft:air
execute if score #zs room matches 2 run fill -59 209 21 -42 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -44 200 33 -43 200 35 minecraft:gravel
execute if score #zs room matches 2 run fill -53 200 34 -52 200 36 minecraft:moss_block
execute if score #zs room matches 2 run fill -57 200 21 -55 200 23 minecraft:gravel
execute if score #zs room matches 2 run fill -60 201 37 -60 202 38 minecraft:diorite
execute if score #zs room matches 2 run fill -60 210 21 -60 210 24 minecraft:calcite
execute if score #zs room matches 2 run fill -60 204 23 -60 205 28 minecraft:calcite
execute if score #zs room matches 2 run fill -41 206 28 -41 207 29 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill -41 206 31 -41 207 36 minecraft:calcite
execute if score #zs room matches 2 run fill -41 202 37 -41 203 39 minecraft:calcite
execute if score #zs room matches 2 run fill -41 206 33 -41 206 34 minecraft:prismarine
execute if score #zs room matches 2 run fill -41 202 21 -41 204 24 minecraft:calcite
execute if score #zs room matches 2 run fill -41 201 20 -41 201 21 minecraft:calcite
execute if score #zs room matches 2 run fill -48 209 20 -43 210 20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -53 209 20 -52 210 20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -60 201 20 -55 204 20 minecraft:prismarine
execute if score #zs room matches 2 run fill -45 210 20 -45 210 20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -46 202 20 -46 205 20 minecraft:moss_block
execute if score #zs room matches 2 run fill -54 206 39 -52 209 39 minecraft:moss_block
execute if score #zs room matches 2 run fill -51 209 39 -50 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -48 203 39 -43 205 39 minecraft:moss_block
execute if score #zs room matches 2 run fill -48 209 39 -45 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -60 210 20 -60 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -41 210 20 -41 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 20 -42 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 39 -42 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 21 -42 210 38 minecraft:air
execute if score #zs room matches 2 run fill -59 201 30 -58 201 31 minecraft:podzol
execute if score #zs room matches 2 run fill -58 201 32 -58 201 33 minecraft:podzol
execute if score #zs room matches 2 run fill -57 201 34 -55 201 34 minecraft:podzol
execute if score #zs room matches 2 run fill -55 201 35 -54 201 37 minecraft:podzol
execute if score #zs room matches 2 run fill -50 201 35 -46 201 35 minecraft:podzol
execute if score #zs room matches 2 run fill -51 201 36 -50 201 36 minecraft:podzol
execute if score #zs room matches 2 run fill -46 201 36 -45 201 36 minecraft:podzol
execute if score #zs room matches 2 run fill -51 201 37 -51 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill -45 201 37 -45 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill -52 201 38 -52 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill -44 201 38 -44 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 32 -59 201 38 minecraft:dirt
execute if score #zs room matches 2 run fill -59 202 32 -59 202 38 minecraft:podzol
execute if score #zs room matches 2 run fill -58 201 34 -58 201 38 minecraft:dirt
execute if score #zs room matches 2 run fill -58 202 34 -58 202 38 minecraft:podzol
execute if score #zs room matches 2 run fill -57 201 35 -56 201 37 minecraft:dirt
execute if score #zs room matches 2 run fill -57 202 35 -56 202 37 minecraft:podzol
execute if score #zs room matches 2 run fill -49 201 36 -47 201 38 minecraft:dirt
execute if score #zs room matches 2 run fill -49 202 36 -47 202 38 minecraft:podzol
execute if score #zs room matches 2 run fill -50 201 37 -50 201 38 minecraft:dirt
execute if score #zs room matches 2 run fill -50 202 37 -50 202 38 minecraft:podzol
execute if score #zs room matches 2 run fill -46 201 37 -46 201 38 minecraft:dirt
execute if score #zs room matches 2 run fill -46 202 37 -46 202 38 minecraft:podzol
execute if score #zs room matches 2 run fill -54 201 38 -54 207 38 minecraft:calcite
execute if score #zs room matches 2 run fill -54 208 38 -54 208 38 minecraft:podzol
execute if score #zs room matches 2 run fill -57 201 38 -55 207 38 minecraft:diorite
execute if score #zs room matches 2 run fill -57 208 38 -55 208 38 minecraft:podzol
execute if score #zs room matches 2 run fill -59 199 23 -57 199 26 minecraft:clay
execute if score #zs room matches 2 run fill -59 200 23 -57 200 26 minecraft:water
execute if score #zs room matches 2 run fill -56 199 26 -56 199 26 minecraft:clay
execute if score #zs room matches 2 run fill -56 200 26 -56 200 26 minecraft:water
execute if score #zs room matches 2 run fill -59 199 27 -58 199 29 minecraft:clay
execute if score #zs room matches 2 run fill -59 200 27 -58 200 29 minecraft:water
execute if score #zs room matches 2 run fill -59 200 22 -57 200 22 minecraft:sand
execute if score #zs room matches 2 run fill -55 200 26 -55 200 26 minecraft:sand
execute if score #zs room matches 2 run setblock -58 200 25 minecraft:seagrass
execute if score #zs room matches 2 run setblock -58 200 26 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 2 positioned -45 201 26 run function rlk:room/prop/fo_tree_c
execute if score #zs room matches 2 positioned -59 203 35 run function rlk:room/prop/fo_rock
execute if score #zs room matches 2 positioned -54 201 26 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -53 201 36 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -51 201 30 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -42 201 21 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -57 201 27 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -53 201 29 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -56 201 28 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -58 203 35 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -44 201 26 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -46 201 33 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 run setblock -55 209 38 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -54 209 38 minecraft:birch_leaves[persistent=true] keep
return 3
