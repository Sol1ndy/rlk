# 구역 건설 (normal15_5, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -60 19 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -60 0 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -60 19 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -41 19 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -59 19 208 -42 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -59 19 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -60 39 200 -41 minecraft:podzol
execute if score #zs room matches 2 run fill 39 201 -60 39 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 -60 38 209 -60 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 -41 38 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 -59 38 208 -42 minecraft:air
execute if score #zs room matches 3 run fill 20 209 -59 38 209 -42 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 34 200 -52 37 200 -49 minecraft:calcite
execute if score #zs room matches 3 run fill 2 200 -47 6 200 -45 minecraft:moss_block
execute if score #zs room matches 3 run fill 15 200 -47 16 200 -46 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 3 200 -51 4 200 -49 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 0 210 -53 0 210 -50 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 202 -52 0 204 -51 minecraft:calcite
execute if score #zs room matches 3 run fill 0 201 -55 0 201 -53 minecraft:calcite
execute if score #zs room matches 3 run fill 0 208 -45 0 209 -41 minecraft:calcite
execute if score #zs room matches 3 run fill 3 201 -60 4 203 -60 minecraft:calcite
execute if score #zs room matches 3 run fill 3 208 -60 5 209 -60 minecraft:calcite
execute if score #zs room matches 3 run fill 9 210 -60 11 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 8 205 -41 10 207 -41 minecraft:moss_block
execute if score #zs room matches 3 run fill 15 201 -41 16 202 -41 minecraft:diorite
execute if score #zs room matches 3 run fill 14 210 -41 16 210 -41 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 6 210 -41 11 210 -41 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 2 210 -41 7 210 -41 minecraft:calcite
execute if score #zs room matches 3 run fill 39 209 -58 39 210 -56 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 39 208 -57 39 209 -57 minecraft:prismarine
execute if score #zs room matches 3 run fill 39 210 -49 39 210 -44 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 39 209 -58 39 210 -53 minecraft:diorite
execute if score #zs room matches 3 run fill 31 209 -60 34 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 34 210 -60 34 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 20 205 -60 23 205 -60 minecraft:prismarine
execute if score #zs room matches 3 run fill 26 201 -60 29 203 -60 minecraft:moss_block
execute if score #zs room matches 3 run fill 23 208 -41 25 209 -41 minecraft:prismarine
execute if score #zs room matches 3 run fill 21 210 -41 26 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 33 209 -41 34 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 -60 19 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 -41 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 -59 19 210 -42 minecraft:air
execute if score #zs room matches 3 run fill 39 210 -60 39 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 20 210 -60 38 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 20 210 -41 38 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 20 210 -59 38 210 -42 minecraft:air
execute if score #zs room matches 3 run fill 8 201 -59 9 201 -59 minecraft:podzol
execute if score #zs room matches 3 run fill 17 201 -59 17 201 -59 minecraft:podzol
execute if score #zs room matches 3 run fill 7 201 -58 8 201 -58 minecraft:podzol
execute if score #zs room matches 3 run fill 24 201 -58 24 201 -57 minecraft:podzol
execute if score #zs room matches 3 run fill 7 201 -57 7 201 -57 minecraft:podzol
execute if score #zs room matches 3 run fill 25 201 -57 25 201 -53 minecraft:podzol
execute if score #zs room matches 3 run fill 8 201 -56 8 201 -51 minecraft:podzol
execute if score #zs room matches 3 run fill 16 201 -55 24 201 -55 minecraft:podzol
execute if score #zs room matches 3 run fill 15 201 -54 15 201 -49 minecraft:podzol
execute if score #zs room matches 3 run fill 9 201 -51 9 201 -50 minecraft:podzol
execute if score #zs room matches 3 run fill 10 201 -50 10 201 -49 minecraft:podzol
execute if score #zs room matches 3 run fill 11 201 -49 14 201 -49 minecraft:podzol
execute if score #zs room matches 3 run fill 10 201 -59 16 201 -59 minecraft:dirt
execute if score #zs room matches 3 run fill 10 202 -59 16 202 -59 minecraft:podzol
execute if score #zs room matches 3 run fill 9 201 -58 11 201 -58 minecraft:dirt
execute if score #zs room matches 3 run fill 9 202 -58 11 202 -58 minecraft:podzol
execute if score #zs room matches 3 run fill 15 201 -58 17 201 -58 minecraft:dirt
execute if score #zs room matches 4 run fill 15 202 -58 17 202 -58 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -57 10 201 -57 minecraft:dirt
execute if score #zs room matches 4 run fill 8 202 -57 10 202 -57 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 -57 23 201 -56 minecraft:dirt
execute if score #zs room matches 4 run fill 16 202 -57 23 202 -56 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -56 9 201 -52 minecraft:dirt
execute if score #zs room matches 4 run fill 9 202 -56 9 202 -52 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 -56 24 201 -56 minecraft:dirt
execute if score #zs room matches 4 run fill 24 202 -56 24 202 -56 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -55 15 201 -55 minecraft:dirt
execute if score #zs room matches 4 run fill 15 202 -55 15 202 -55 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 -54 14 201 -50 minecraft:dirt
execute if score #zs room matches 4 run fill 14 202 -54 14 202 -50 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -53 10 201 -51 minecraft:dirt
execute if score #zs room matches 4 run fill 10 202 -53 10 202 -51 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -52 11 201 -50 minecraft:dirt
execute if score #zs room matches 4 run fill 11 202 -52 11 202 -50 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -51 13 201 -50 minecraft:dirt
execute if score #zs room matches 4 run fill 12 202 -51 13 202 -50 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -58 14 202 -55 minecraft:dirt
execute if score #zs room matches 4 run fill 12 203 -58 14 203 -55 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -57 11 202 -53 minecraft:dirt
execute if score #zs room matches 4 run fill 11 203 -57 11 203 -53 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -57 15 202 -56 minecraft:dirt
execute if score #zs room matches 4 run fill 15 203 -57 15 203 -56 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -56 10 202 -54 minecraft:dirt
execute if score #zs room matches 4 run fill 10 203 -56 10 203 -54 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -54 13 202 -52 minecraft:dirt
execute if score #zs room matches 4 run fill 12 203 -54 13 203 -52 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -47 13 205 -47 minecraft:calcite
execute if score #zs room matches 4 run fill 12 206 -47 13 206 -47 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -46 13 205 -46 minecraft:diorite
execute if score #zs room matches 4 run fill 11 206 -46 13 206 -46 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -45 12 205 -45 minecraft:diorite
execute if score #zs room matches 4 run fill 11 206 -45 12 206 -45 minecraft:podzol
execute if score #zs room matches 4 run fill 28 201 -59 29 206 -59 minecraft:calcite
execute if score #zs room matches 4 run fill 28 207 -59 29 207 -59 minecraft:podzol
execute if score #zs room matches 4 run fill 30 201 -59 30 206 -59 minecraft:diorite
execute if score #zs room matches 4 run fill 30 207 -59 30 207 -59 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 -59 23 207 -58 minecraft:calcite
execute if score #zs room matches 4 run fill 21 208 -59 23 208 -58 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 -55 27 207 -55 minecraft:calcite
execute if score #zs room matches 4 run fill 26 208 -55 27 208 -55 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 -54 26 207 -54 minecraft:calcite
execute if score #zs room matches 4 run fill 26 208 -54 26 208 -54 minecraft:podzol
execute if score #zs room matches 4 run fill 28 201 -50 29 207 -49 minecraft:calcite
execute if score #zs room matches 4 run fill 28 208 -50 29 208 -49 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 -59 20 207 -58 minecraft:diorite
execute if score #zs room matches 4 run fill 18 208 -59 20 208 -58 minecraft:podzol
execute if score #zs room matches 4 run fill 27 201 -54 27 207 -54 minecraft:diorite
execute if score #zs room matches 4 run fill 27 208 -54 27 208 -54 minecraft:podzol
execute if score #zs room matches 4 run fill 5 199 -57 6 199 -53 minecraft:clay
execute if score #zs room matches 4 run fill 5 200 -57 6 200 -53 minecraft:water
execute if score #zs room matches 4 run fill 4 199 -56 4 199 -53 minecraft:clay
execute if score #zs room matches 4 run fill 4 200 -56 4 200 -53 minecraft:water
execute if score #zs room matches 4 run fill 7 199 -56 7 199 -53 minecraft:clay
execute if score #zs room matches 4 run fill 7 200 -56 7 200 -53 minecraft:water
execute if score #zs room matches 4 run fill 1 199 -55 3 199 -54 minecraft:clay
execute if score #zs room matches 4 run fill 1 200 -55 3 200 -54 minecraft:water
execute if score #zs room matches 4 run fill 31 199 -52 35 199 -51 minecraft:clay
execute if score #zs room matches 4 run fill 31 200 -52 35 200 -51 minecraft:water
execute if score #zs room matches 4 run fill 38 199 -51 38 199 -50 minecraft:clay
execute if score #zs room matches 4 run fill 38 200 -51 38 200 -50 minecraft:water
execute if score #zs room matches 4 run fill 20 199 -45 23 199 -42 minecraft:clay
execute if score #zs room matches 4 run fill 20 200 -45 23 200 -42 minecraft:water
execute if score #zs room matches 4 run fill 36 200 -52 37 200 -51 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 4 200 -58 5 200 -58 minecraft:sand
execute if score #zs room matches 4 run fill 3 200 -57 4 200 -57 minecraft:sand
execute if score #zs room matches 4 run fill 3 200 -53 3 200 -53 minecraft:sand
execute if score #zs room matches 4 run fill 4 200 -52 4 200 -52 minecraft:sand
execute if score #zs room matches 4 run fill 6 200 -52 6 200 -52 minecraft:sand
execute if score #zs room matches 4 run fill 19 200 -45 19 200 -42 minecraft:sand
execute if score #zs room matches 4 run setblock 4 200 -54 minecraft:seagrass
execute if score #zs room matches 4 run setblock 6 200 -57 minecraft:seagrass
execute if score #zs room matches 4 run setblock 6 200 -56 minecraft:seagrass
execute if score #zs room matches 4 run setblock 20 200 -43 minecraft:seagrass
execute if score #zs room matches 4 run setblock 23 200 -43 minecraft:seagrass
execute if score #zs room matches 4 run setblock 31 200 -52 minecraft:seagrass
execute if score #zs room matches 4 run setblock 34 200 -51 minecraft:seagrass
execute if score #zs room matches 4 run setblock 35 200 -52 minecraft:seagrass
execute if score #zs room matches 4 run setblock 35 200 -51 minecraft:seagrass
execute if score #zs room matches 4 positioned 11 203 -50 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 4 positioned 11 204 -55 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 4 positioned 13 201 -42 run function rlk:room/prop/fo_bench
execute if score #zs room matches 4 positioned 29 201 -56 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 4 positioned 16 201 -45 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 4 positioned 3 201 -47 run function rlk:room/prop/fo_ruin_z
execute if score #zs room matches 4 positioned 6 201 -45 run function rlk:room/prop/fo_tree_c
execute if score #zs room matches 4 positioned 8 201 -48 run function rlk:room/prop/fo_rock
execute if score #zs room matches 4 positioned 7 201 -51 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 21 201 -47 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned 22 201 -47 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned 33 201 -59 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 26 201 -50 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 28 201 -44 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 20 201 -47 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 18 201 -48 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 27 201 -49 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned 30 201 -47 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 24 201 -45 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned 2 201 -43 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 30 201 -49 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 29 201 -44 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 18 201 -44 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 27 201 -48 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 run setblock 12 207 -47 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 12 207 -46 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 12 207 -45 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 13 207 -47 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 18 209 -58 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 19 209 -59 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 20 209 -59 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 21 209 -59 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 22 209 -59 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 23 209 -58 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 26 209 -54 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 27 209 -55 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 27 209 -54 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 28 209 -49 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 29 208 -59 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 29 209 -50 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 30 208 -59 minecraft:short_grass keep
execute if score #zs room matches 5 positioned 34 201 -56 run function rlk:room/prop/fo_tree
return 5
