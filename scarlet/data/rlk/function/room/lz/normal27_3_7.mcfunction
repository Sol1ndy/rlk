# 구역 건설 (normal27_3, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 2 run fill 20 201 -59 38 208 -42 minecraft:air
execute if score #zs room matches 2 run fill 20 209 -59 38 209 -42 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 6 200 -47 9 200 -46 minecraft:gravel
execute if score #zs room matches 3 run fill 30 200 -58 34 200 -56 minecraft:calcite
execute if score #zs room matches 3 run fill 32 200 -52 33 200 -49 minecraft:moss_block
execute if score #zs room matches 3 run fill 18 200 -56 22 200 -54 minecraft:moss_block
execute if score #zs room matches 3 run fill 0 203 -52 0 205 -51 minecraft:calcite
execute if score #zs room matches 3 run fill 0 204 -54 0 206 -49 minecraft:moss_block
execute if score #zs room matches 3 run fill 0 201 -54 0 201 -53 minecraft:prismarine
execute if score #zs room matches 3 run fill 9 210 -60 9 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 8 201 -60 13 202 -60 minecraft:calcite
execute if score #zs room matches 3 run fill 4 210 -60 6 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 15 209 -60 16 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 3 210 -60 8 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 15 210 -60 16 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 13 207 -41 15 210 -41 minecraft:diorite
execute if score #zs room matches 3 run fill 19 204 -41 19 205 -41 minecraft:diorite
execute if score #zs room matches 3 run fill 1 207 -41 6 209 -41 minecraft:prismarine
execute if score #zs room matches 3 run fill 16 209 -41 16 210 -41 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 14 203 -41 14 204 -41 minecraft:calcite
execute if score #zs room matches 3 run fill 39 209 -57 39 210 -52 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 39 210 -49 39 210 -46 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 39 209 -55 39 210 -53 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 24 210 -60 24 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 27 203 -60 29 206 -60 minecraft:diorite
execute if score #zs room matches 3 run fill 32 210 -60 36 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 31 203 -41 32 204 -41 minecraft:calcite
execute if score #zs room matches 3 run fill 25 209 -41 28 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 21 205 -41 25 207 -41 minecraft:diorite
execute if score #zs room matches 3 run fill 38 210 -41 38 210 -41 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 -60 19 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 -41 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 -59 19 210 -42 minecraft:air
execute if score #zs room matches 3 run fill 39 210 -60 39 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 20 210 -60 38 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 20 210 -41 38 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 20 210 -59 38 210 -42 minecraft:air
execute if score #zs room matches 3 run fill 35 201 -49 35 201 -48 minecraft:podzol
execute if score #zs room matches 3 run fill 32 201 -48 34 201 -48 minecraft:podzol
execute if score #zs room matches 3 run fill 36 201 -48 38 201 -48 minecraft:podzol
execute if score #zs room matches 3 run fill 31 201 -47 32 201 -47 minecraft:podzol
execute if score #zs room matches 3 run fill 38 201 -47 38 201 -47 minecraft:podzol
execute if score #zs room matches 3 run fill 30 201 -46 31 201 -46 minecraft:podzol
execute if score #zs room matches 3 run fill 16 201 -45 23 201 -42 minecraft:podzol
execute if score #zs room matches 3 run fill 29 201 -45 30 201 -45 minecraft:podzol
execute if score #zs room matches 3 run fill 29 201 -44 29 201 -42 minecraft:podzol
execute if score #zs room matches 3 run fill 28 201 -42 28 201 -42 minecraft:podzol
execute if score #zs room matches 3 run fill 33 201 -47 37 201 -46 minecraft:dirt
execute if score #zs room matches 3 run fill 33 202 -47 37 202 -46 minecraft:podzol
execute if score #zs room matches 3 run fill 32 201 -46 32 201 -45 minecraft:dirt
execute if score #zs room matches 3 run fill 32 202 -46 32 202 -45 minecraft:podzol
execute if score #zs room matches 3 run fill 38 201 -46 38 201 -45 minecraft:dirt
execute if score #zs room matches 3 run fill 38 202 -46 38 202 -45 minecraft:podzol
execute if score #zs room matches 3 run fill 31 201 -45 31 201 -42 minecraft:dirt
execute if score #zs room matches 3 run fill 31 202 -45 31 202 -42 minecraft:podzol
execute if score #zs room matches 3 run fill 30 201 -44 30 201 -42 minecraft:dirt
execute if score #zs room matches 3 run fill 30 202 -44 30 202 -42 minecraft:podzol
execute if score #zs room matches 3 run fill 33 201 -45 37 202 -42 minecraft:dirt
execute if score #zs room matches 3 run fill 33 203 -45 37 203 -42 minecraft:podzol
execute if score #zs room matches 3 run fill 32 201 -44 32 202 -42 minecraft:dirt
execute if score #zs room matches 3 run fill 32 203 -44 32 203 -42 minecraft:podzol
execute if score #zs room matches 3 run fill 38 201 -44 38 202 -42 minecraft:dirt
execute if score #zs room matches 3 run fill 38 203 -44 38 203 -42 minecraft:podzol
execute if score #zs room matches 3 run fill 21 201 -59 21 205 -59 minecraft:calcite
execute if score #zs room matches 3 run fill 21 206 -59 21 206 -59 minecraft:podzol
execute if score #zs room matches 3 run fill 19 201 -59 20 205 -59 minecraft:diorite
execute if score #zs room matches 3 run fill 19 206 -59 20 206 -59 minecraft:podzol
execute if score #zs room matches 3 run fill 29 201 -48 30 206 -47 minecraft:calcite
execute if score #zs room matches 3 run fill 29 207 -48 30 207 -47 minecraft:podzol
execute if score #zs room matches 3 run fill 25 201 -42 27 206 -42 minecraft:calcite
execute if score #zs room matches 3 run fill 25 207 -42 27 207 -42 minecraft:podzol
execute if score #zs room matches 3 run fill 0 186 -60 8 199 -53 minecraft:stone
execute if score #zs room matches 4 run fill 11 186 -60 15 199 -48 minecraft:stone
execute if score #zs room matches 5 run fill 1 186 -59 7 186 -54 minecraft:clay
execute if score #zs room matches 5 run fill 1 187 -59 7 188 -54 minecraft:water
execute if score #zs room matches 5 run fill 1 189 -59 7 201 -54 minecraft:air
execute if score #zs room matches 6 run fill 12 186 -59 14 186 -49 minecraft:clay
execute if score #zs room matches 6 run fill 12 187 -59 14 188 -49 minecraft:water
execute if score #zs room matches 6 run fill 12 189 -59 14 201 -49 minecraft:air
execute if score #zs room matches 6 run fill 22 199 -57 25 199 -56 minecraft:clay
execute if score #zs room matches 6 run fill 22 200 -57 25 200 -56 minecraft:water
execute if score #zs room matches 6 run fill 20 199 -56 21 199 -55 minecraft:clay
execute if score #zs room matches 6 run fill 20 200 -56 21 200 -55 minecraft:water
execute if score #zs room matches 6 run fill 26 199 -56 26 199 -55 minecraft:clay
execute if score #zs room matches 6 run fill 26 200 -56 26 200 -55 minecraft:water
execute if score #zs room matches 6 run fill 27 199 -55 33 199 -55 minecraft:clay
execute if score #zs room matches 6 run fill 27 200 -55 33 200 -55 minecraft:water
execute if score #zs room matches 6 run fill 27 199 -54 32 199 -54 minecraft:clay
execute if score #zs room matches 6 run fill 27 200 -54 32 200 -54 minecraft:water
execute if score #zs room matches 6 run fill 35 199 -54 35 199 -52 minecraft:clay
execute if score #zs room matches 6 run fill 35 200 -54 35 200 -52 minecraft:water
execute if score #zs room matches 6 run fill 29 199 -53 32 199 -52 minecraft:clay
execute if score #zs room matches 6 run fill 29 200 -53 32 200 -52 minecraft:water
execute if score #zs room matches 6 run fill 36 199 -53 38 199 -52 minecraft:clay
execute if score #zs room matches 6 run fill 36 200 -53 38 200 -52 minecraft:water
execute if score #zs room matches 6 run fill 33 199 -52 34 199 -51 minecraft:clay
execute if score #zs room matches 6 run fill 33 200 -52 34 200 -51 minecraft:water
execute if score #zs room matches 6 run fill 1 199 -51 5 199 -50 minecraft:clay
execute if score #zs room matches 6 run fill 1 200 -51 5 200 -50 minecraft:water
execute if score #zs room matches 6 run fill 30 199 -51 32 199 -51 minecraft:clay
execute if score #zs room matches 6 run fill 30 200 -51 32 200 -51 minecraft:water
execute if score #zs room matches 6 run fill 1 199 -49 3 199 -42 minecraft:clay
execute if score #zs room matches 6 run fill 1 200 -49 3 200 -42 minecraft:water
execute if score #zs room matches 6 run fill 7 199 -49 9 199 -48 minecraft:clay
execute if score #zs room matches 6 run fill 7 200 -49 9 200 -48 minecraft:water
execute if score #zs room matches 6 run fill 4 199 -47 4 199 -47 minecraft:clay
execute if score #zs room matches 6 run fill 4 200 -47 4 200 -47 minecraft:water
execute if score #zs room matches 6 run fill 33 200 -54 34 200 -53 minecraft:spruce_planks
execute if score #zs room matches 6 run fill 4 200 -49 6 200 -48 minecraft:spruce_planks
execute if score #zs room matches 6 run fill 30 200 -56 30 200 -56 minecraft:sand
execute if score #zs room matches 6 run fill 34 200 -56 34 200 -55 minecraft:sand
execute if score #zs room matches 6 run fill 36 200 -54 36 200 -54 minecraft:sand
execute if score #zs room matches 6 run fill 28 200 -52 28 200 -52 minecraft:sand
execute if score #zs room matches 6 run fill 6 200 -51 6 200 -50 minecraft:sand
execute if score #zs room matches 6 run fill 35 200 -51 36 200 -51 minecraft:sand
execute if score #zs room matches 6 run fill 29 200 -50 29 200 -50 minecraft:sand
execute if score #zs room matches 6 run fill 32 200 -50 32 200 -50 minecraft:sand
execute if score #zs room matches 6 run fill 34 200 -50 35 200 -50 minecraft:sand
execute if score #zs room matches 6 run fill 5 200 -47 5 200 -47 minecraft:sand
execute if score #zs room matches 6 run setblock 1 200 -51 minecraft:seagrass
execute if score #zs room matches 6 run setblock 1 200 -48 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 6 run setblock 1 200 -44 minecraft:seagrass
execute if score #zs room matches 6 run setblock 1 200 -43 minecraft:seagrass
execute if score #zs room matches 6 run setblock 2 200 -45 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 6 run setblock 3 200 -48 minecraft:seagrass
execute if score #zs room matches 6 run setblock 3 200 -47 minecraft:seagrass
execute if score #zs room matches 6 run setblock 3 200 -43 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 6 run setblock 5 200 -51 minecraft:seagrass
execute if score #zs room matches 6 run setblock 24 200 -56 minecraft:seagrass
execute if score #zs room matches 6 run setblock 30 200 -54 minecraft:seagrass
execute if score #zs room matches 6 run setblock 30 200 -51 minecraft:seagrass
execute if score #zs room matches 6 run setblock 31 200 -52 minecraft:seagrass
execute if score #zs room matches 6 positioned 33 204 -45 run function rlk:room/prop/fo_ruin_z
execute if score #zs room matches 6 positioned 18 202 -44 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 6 positioned 36 202 -48 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 6 positioned 15 201 -59 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 6 positioned 8 201 -56 run function rlk:room/prop/fo_ruin_z
execute if score #zs room matches 6 positioned 13 201 -59 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 33 201 -58 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 34 201 -50 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 5 201 -47 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 26 201 -47 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 32 201 -56 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 4 201 -56 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 27 201 -44 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 10 201 -58 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 28 201 -58 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 30 202 -46 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 34 201 -59 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 17 201 -50 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 25 201 -50 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 28 202 -42 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 10 201 -57 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 29 201 -59 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned 15 201 -52 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned 26 201 -50 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 run setblock 21 207 -59 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 25 208 -42 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 27 208 -42 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 29 208 -48 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 29 208 -47 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 30 208 -47 minecraft:birch_leaves[persistent=true] keep
return 7
