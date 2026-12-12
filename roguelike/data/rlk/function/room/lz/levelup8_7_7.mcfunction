# 구역 건설 (levelup8_7, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -40 20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -40 39 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -21 39 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -39 39 208 -22 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -39 39 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 40 200 -40 59 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill 59 201 -40 59 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 40 201 -40 58 209 -40 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -21 58 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -39 58 208 -22 minecraft:air
execute if score #zs room matches 3 run fill 40 209 -39 58 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 37 200 -32 41 200 -31 minecraft:calcite
execute if score #zs room matches 3 run fill 21 200 -28 25 200 -25 minecraft:calcite
execute if score #zs room matches 3 run fill 41 200 -35 43 200 -34 minecraft:gravel
execute if score #zs room matches 3 run fill 21 200 -37 23 200 -34 minecraft:moss_block
execute if score #zs room matches 3 run fill 20 204 -35 20 205 -35 minecraft:prismarine
execute if score #zs room matches 3 run fill 20 201 -30 20 201 -26 minecraft:moss_block
execute if score #zs room matches 3 run fill 20 205 -40 20 205 -39 minecraft:dark_prismarine
execute if score #zs room matches 3 run fill 20 209 -33 20 210 -32 minecraft:calcite
execute if score #zs room matches 3 run fill 20 210 -31 20 210 -29 minecraft:calcite
execute if score #zs room matches 3 run fill 21 202 -40 22 205 -40 minecraft:moss_block
execute if score #zs room matches 3 run fill 35 210 -40 37 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 28 203 -40 33 204 -40 minecraft:diorite
execute if score #zs room matches 3 run fill 38 209 -40 38 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 30 209 -40 32 210 -40 minecraft:diorite
execute if score #zs room matches 3 run fill 32 209 -21 36 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 35 210 -21 38 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 30 206 -21 30 208 -21 minecraft:diorite
execute if score #zs room matches 3 run fill 59 209 -27 59 210 -23 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 59 209 -25 59 210 -25 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 59 206 -32 59 206 -27 minecraft:calcite
execute if score #zs room matches 3 run fill 42 206 -40 44 206 -40 minecraft:moss_block
execute if score #zs room matches 3 run fill 57 201 -40 58 202 -40 minecraft:diorite
execute if score #zs room matches 3 run fill 45 209 -40 50 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 40 201 -40 45 201 -40 minecraft:moss_block
execute if score #zs room matches 3 run fill 46 210 -40 48 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 44 209 -21 47 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 41 210 -21 42 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 52 206 -21 53 209 -21 minecraft:diorite
execute if score #zs room matches 3 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 21 210 -40 39 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 21 210 -21 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 21 210 -39 39 210 -22 minecraft:air
execute if score #zs room matches 3 run fill 59 210 -40 59 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 40 210 -40 58 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 40 210 -21 58 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 40 210 -39 58 210 -22 minecraft:air
execute if score #zs room matches 3 run fill 51 201 -34 51 201 -30 minecraft:podzol
execute if score #zs room matches 3 run fill 50 201 -33 50 201 -32 minecraft:podzol
execute if score #zs room matches 3 run fill 49 201 -32 49 201 -26 minecraft:podzol
execute if score #zs room matches 3 run fill 48 201 -31 48 201 -27 minecraft:podzol
execute if score #zs room matches 3 run fill 52 201 -29 58 201 -29 minecraft:podzol
execute if score #zs room matches 3 run fill 32 201 -28 32 201 -27 minecraft:podzol
execute if score #zs room matches 3 run fill 57 201 -28 58 201 -27 minecraft:podzol
execute if score #zs room matches 3 run fill 30 201 -27 30 201 -27 minecraft:podzol
execute if score #zs room matches 3 run fill 29 201 -26 29 201 -22 minecraft:podzol
execute if score #zs room matches 3 run fill 33 201 -26 35 201 -26 minecraft:podzol
execute if score #zs room matches 3 run fill 45 201 -26 46 201 -23 minecraft:podzol
execute if score #zs room matches 3 run fill 50 201 -26 50 201 -25 minecraft:podzol
execute if score #zs room matches 3 run fill 56 201 -26 57 201 -26 minecraft:podzol
execute if score #zs room matches 3 run fill 36 201 -25 44 201 -25 minecraft:podzol
execute if score #zs room matches 3 run fill 51 201 -25 56 201 -25 minecraft:podzol
execute if score #zs room matches 3 run fill 37 201 -24 37 201 -22 minecraft:podzol
execute if score #zs room matches 3 run fill 47 201 -24 47 201 -24 minecraft:podzol
execute if score #zs room matches 3 run fill 51 201 -24 55 201 -24 minecraft:podzol
execute if score #zs room matches 3 run fill 50 201 -31 50 201 -27 minecraft:dirt
execute if score #zs room matches 3 run fill 50 202 -31 50 202 -27 minecraft:podzol
execute if score #zs room matches 3 run fill 51 201 -29 51 201 -29 minecraft:dirt
execute if score #zs room matches 3 run fill 51 202 -29 51 202 -29 minecraft:podzol
execute if score #zs room matches 3 run fill 53 201 -28 56 201 -27 minecraft:dirt
execute if score #zs room matches 3 run fill 53 202 -28 56 202 -27 minecraft:podzol
execute if score #zs room matches 3 run fill 31 201 -27 31 201 -26 minecraft:dirt
execute if score #zs room matches 3 run fill 31 202 -27 31 202 -26 minecraft:podzol
execute if score #zs room matches 3 run fill 30 201 -26 30 201 -22 minecraft:dirt
execute if score #zs room matches 3 run fill 30 202 -26 30 202 -22 minecraft:podzol
execute if score #zs room matches 3 run fill 32 201 -26 32 201 -26 minecraft:dirt
execute if score #zs room matches 3 run fill 32 202 -26 32 202 -26 minecraft:podzol
execute if score #zs room matches 3 run fill 51 201 -26 55 201 -26 minecraft:dirt
execute if score #zs room matches 3 run fill 51 202 -26 55 202 -26 minecraft:podzol
execute if score #zs room matches 3 run fill 33 201 -25 35 201 -25 minecraft:dirt
execute if score #zs room matches 3 run fill 33 202 -25 35 202 -25 minecraft:podzol
execute if score #zs room matches 3 run fill 36 201 -24 36 201 -22 minecraft:dirt
execute if score #zs room matches 3 run fill 36 202 -24 36 202 -22 minecraft:podzol
execute if score #zs room matches 3 run fill 38 201 -24 44 201 -22 minecraft:dirt
execute if score #zs room matches 3 run fill 38 202 -24 44 202 -22 minecraft:podzol
execute if score #zs room matches 3 run fill 31 201 -22 31 201 -22 minecraft:dirt
execute if score #zs room matches 3 run fill 31 202 -22 31 202 -22 minecraft:podzol
execute if score #zs room matches 3 run fill 35 201 -22 35 201 -22 minecraft:dirt
execute if score #zs room matches 3 run fill 35 202 -22 35 202 -22 minecraft:podzol
execute if score #zs room matches 3 run fill 31 201 -25 32 202 -23 minecraft:dirt
execute if score #zs room matches 3 run fill 31 203 -25 32 203 -23 minecraft:podzol
execute if score #zs room matches 3 run fill 33 201 -24 35 202 -23 minecraft:dirt
execute if score #zs room matches 3 run fill 33 203 -24 35 203 -23 minecraft:podzol
execute if score #zs room matches 3 run fill 32 201 -22 34 202 -22 minecraft:dirt
execute if score #zs room matches 3 run fill 32 203 -22 34 203 -22 minecraft:podzol
execute if score #zs room matches 3 run fill 27 201 -34 28 207 -33 minecraft:calcite
execute if score #zs room matches 3 run fill 27 208 -34 28 208 -33 minecraft:podzol
execute if score #zs room matches 3 run fill 30 201 -29 31 207 -28 minecraft:calcite
execute if score #zs room matches 3 run fill 30 208 -29 31 208 -28 minecraft:podzol
execute if score #zs room matches 3 run fill 51 201 -28 52 207 -27 minecraft:diorite
execute if score #zs room matches 3 run fill 51 208 -28 52 208 -27 minecraft:podzol
execute if score #zs room matches 3 run fill 45 201 -22 47 207 -22 minecraft:diorite
execute if score #zs room matches 3 run fill 45 208 -22 47 208 -22 minecraft:podzol
execute if score #zs room matches 3 run fill 40 199 -37 53 199 -35 minecraft:clay
execute if score #zs room matches 4 run fill 40 200 -37 53 200 -35 minecraft:water
execute if score #zs room matches 4 run fill 54 199 -36 54 199 -34 minecraft:clay
execute if score #zs room matches 4 run fill 54 200 -36 54 200 -34 minecraft:water
execute if score #zs room matches 4 run fill 55 199 -35 58 199 -33 minecraft:clay
execute if score #zs room matches 4 run fill 55 200 -35 58 200 -33 minecraft:water
execute if score #zs room matches 4 run fill 26 199 -26 28 199 -22 minecraft:clay
execute if score #zs room matches 4 run fill 26 200 -26 28 200 -22 minecraft:water
execute if score #zs room matches 4 run fill 57 199 -25 58 199 -22 minecraft:clay
execute if score #zs room matches 4 run fill 57 200 -25 58 200 -22 minecraft:water
execute if score #zs room matches 4 run fill 23 199 -24 25 199 -22 minecraft:clay
execute if score #zs room matches 4 run fill 23 200 -24 25 200 -22 minecraft:water
execute if score #zs room matches 4 run fill 56 199 -24 56 199 -22 minecraft:clay
execute if score #zs room matches 4 run fill 56 200 -24 56 200 -22 minecraft:water
execute if score #zs room matches 4 run fill 53 199 -23 55 199 -22 minecraft:clay
execute if score #zs room matches 4 run fill 53 200 -23 55 200 -22 minecraft:water
execute if score #zs room matches 4 run fill 26 200 -27 28 200 -27 minecraft:sand
execute if score #zs room matches 4 run fill 58 200 -26 58 200 -26 minecraft:sand
execute if score #zs room matches 4 run fill 22 200 -24 22 200 -22 minecraft:sand
execute if score #zs room matches 4 run fill 52 200 -23 52 200 -22 minecraft:sand
execute if score #zs room matches 4 run setblock 23 200 -22 minecraft:seagrass
execute if score #zs room matches 4 run setblock 26 200 -25 minecraft:seagrass
execute if score #zs room matches 4 run setblock 26 200 -24 minecraft:seagrass
execute if score #zs room matches 4 run setblock 26 200 -23 minecraft:seagrass
execute if score #zs room matches 4 run setblock 41 200 -36 minecraft:seagrass
execute if score #zs room matches 4 run setblock 42 200 -37 minecraft:seagrass
execute if score #zs room matches 4 run setblock 43 200 -35 minecraft:seagrass
execute if score #zs room matches 4 run setblock 45 200 -35 minecraft:seagrass
execute if score #zs room matches 4 run setblock 48 200 -36 minecraft:seagrass
execute if score #zs room matches 4 run setblock 50 200 -37 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 4 run setblock 53 200 -37 minecraft:seagrass
execute if score #zs room matches 4 run setblock 55 200 -23 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 4 run setblock 56 200 -35 minecraft:seagrass
execute if score #zs room matches 4 run setblock 58 200 -35 minecraft:seagrass
execute if score #zs room matches 4 positioned 39 201 -39 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 4 positioned 31 201 -36 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 4 positioned 26 201 -29 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 4 positioned 38 201 -31 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 53 201 -31 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned 32 201 -35 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 42 203 -22 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 37 201 -27 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 22 201 -38 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned 51 202 -25 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 28 201 -37 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 35 201 -31 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 43 201 -32 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 53 201 -39 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 40 203 -24 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 25 201 -36 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 53 201 -38 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 40 201 -30 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned 56 201 -31 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 run setblock 27 209 -34 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 28 209 -33 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 30 209 -29 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 30 209 -28 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 31 209 -29 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 31 209 -28 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 45 209 -22 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 46 209 -22 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 47 209 -22 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 51 209 -28 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 51 209 -27 minecraft:short_grass keep
return 5
