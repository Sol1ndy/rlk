# 구역 건설 (levelup11_1, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -19 18 208 -1 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 0 18 208 18 minecraft:air
execute if score #zs room matches 3 run fill 1 209 0 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 15 200 -18 16 200 -17 minecraft:gravel
execute if score #zs room matches 3 run fill 11 200 -1 14 200 2 minecraft:calcite
execute if score #zs room matches 3 run fill 0 207 -7 0 207 -5 minecraft:moss_block
execute if score #zs room matches 3 run fill 0 209 -8 0 210 -6 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 206 -14 0 208 -12 minecraft:calcite
execute if score #zs room matches 3 run fill 0 202 -11 0 205 -7 minecraft:diorite
execute if score #zs room matches 3 run fill 19 208 -15 19 210 -13 minecraft:prismarine
execute if score #zs room matches 3 run fill 19 201 -19 19 204 -18 minecraft:dark_prismarine
execute if score #zs room matches 3 run fill 19 210 -18 19 210 -16 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 210 -17 19 210 -15 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 209 -17 19 210 -16 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 201 -18 19 203 -14 minecraft:calcite
execute if score #zs room matches 3 run fill 1 209 -20 5 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 209 -20 1 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 12 207 -20 16 210 -20 minecraft:moss_block
execute if score #zs room matches 3 run fill 4 210 -20 9 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 202 10 0 203 15 minecraft:calcite
execute if score #zs room matches 3 run fill 0 210 12 0 210 17 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 210 5 0 210 6 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 210 2 0 210 7 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 209 0 0 210 5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 205 0 19 207 1 minecraft:diorite
execute if score #zs room matches 3 run fill 19 202 7 19 205 12 minecraft:dark_prismarine
execute if score #zs room matches 3 run fill 19 210 6 19 210 9 minecraft:diorite
execute if score #zs room matches 3 run fill 19 204 11 19 205 12 minecraft:moss_block
execute if score #zs room matches 3 run fill 19 206 11 19 207 13 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 201 9 19 203 14 minecraft:moss_block
execute if score #zs room matches 4 run fill 2 203 19 3 205 19 minecraft:prismarine
execute if score #zs room matches 4 run fill 5 210 19 9 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 14 210 19 19 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 13 208 19 18 209 19 minecraft:calcite
execute if score #zs room matches 4 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -19 18 210 -1 minecraft:air
execute if score #zs room matches 4 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 0 18 210 18 minecraft:air
execute if score #zs room matches 4 run fill 6 201 -19 6 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -19 12 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -18 5 201 -18 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 -18 13 201 -18 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -17 4 201 -13 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 -17 14 201 -13 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -15 13 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -14 5 201 -12 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -10 5 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -9 4 201 -3 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -8 2 201 -4 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 -6 1 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -6 9 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -5 8 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 7 18 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 9 14 201 11 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 11 18 201 11 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -19 11 201 -18 minecraft:dirt
execute if score #zs room matches 4 run fill 7 202 -19 11 202 -18 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -18 6 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill 6 202 -18 6 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -18 12 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill 12 202 -18 12 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -17 5 201 -15 minecraft:dirt
execute if score #zs room matches 4 run fill 5 202 -17 5 202 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 -17 13 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill 13 202 -17 13 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -16 11 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill 7 202 -16 11 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 9 18 201 10 minecraft:dirt
execute if score #zs room matches 4 run fill 15 202 9 18 202 10 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -17 11 202 -17 minecraft:dirt
execute if score #zs room matches 4 run fill 7 203 -17 11 203 -17 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 6 4 205 7 minecraft:calcite
execute if score #zs room matches 4 run fill 3 206 6 4 206 7 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 -18 18 207 -14 minecraft:calcite
execute if score #zs room matches 4 run fill 18 208 -18 18 208 -14 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 -19 18 207 -19 minecraft:diorite
execute if score #zs room matches 4 run fill 18 208 -19 18 208 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 1 199 -16 3 199 -10 minecraft:clay
execute if score #zs room matches 4 run fill 1 200 -16 3 200 -10 minecraft:water
execute if score #zs room matches 4 run fill 15 199 -13 16 199 -6 minecraft:clay
execute if score #zs room matches 4 run fill 15 200 -13 16 200 -6 minecraft:water
execute if score #zs room matches 4 run fill 4 199 -12 4 199 -10 minecraft:clay
execute if score #zs room matches 4 run fill 4 200 -12 4 200 -10 minecraft:water
execute if score #zs room matches 4 run fill 1 199 -9 2 199 -9 minecraft:clay
execute if score #zs room matches 4 run fill 1 200 -9 2 200 -9 minecraft:water
execute if score #zs room matches 4 run fill 1 199 -8 1 199 -8 minecraft:clay
execute if score #zs room matches 4 run fill 1 200 -8 1 200 -8 minecraft:water
execute if score #zs room matches 4 run fill 14 199 -8 14 199 -5 minecraft:clay
execute if score #zs room matches 4 run fill 14 200 -8 14 200 -5 minecraft:water
execute if score #zs room matches 4 run fill 15 199 -5 15 199 -5 minecraft:clay
execute if score #zs room matches 4 run fill 15 200 -5 15 200 -5 minecraft:water
execute if score #zs room matches 4 run fill 15 199 1 18 199 6 minecraft:clay
execute if score #zs room matches 4 run fill 15 200 1 18 200 6 minecraft:water
execute if score #zs room matches 4 run fill 14 199 5 14 199 6 minecraft:clay
execute if score #zs room matches 4 run fill 14 200 5 14 200 6 minecraft:water
execute if score #zs room matches 4 run fill 1 200 -17 3 200 -17 minecraft:sand
execute if score #zs room matches 4 run fill 5 200 -11 5 200 -11 minecraft:sand
execute if score #zs room matches 4 run fill 14 200 -9 14 200 -9 minecraft:sand
execute if score #zs room matches 4 run fill 17 200 -8 17 200 -8 minecraft:sand
execute if score #zs room matches 4 run fill 1 200 -7 1 200 -7 minecraft:sand
execute if score #zs room matches 4 run fill 13 200 -6 13 200 -5 minecraft:sand
execute if score #zs room matches 4 run fill 17 200 -6 17 200 -6 minecraft:sand
execute if score #zs room matches 4 run fill 16 200 -5 16 200 -5 minecraft:sand
execute if score #zs room matches 4 run fill 15 200 0 18 200 0 minecraft:sand
execute if score #zs room matches 4 run fill 13 200 5 13 200 5 minecraft:sand
execute if score #zs room matches 4 run setblock 1 200 -15 minecraft:seagrass
execute if score #zs room matches 4 run setblock 2 200 -15 minecraft:seagrass
execute if score #zs room matches 4 run setblock 3 200 -13 minecraft:seagrass
execute if score #zs room matches 4 run setblock 3 200 -10 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 4 run setblock 4 200 -10 minecraft:seagrass
execute if score #zs room matches 4 run setblock 14 200 5 minecraft:seagrass
execute if score #zs room matches 4 run setblock 15 200 3 minecraft:seagrass
execute if score #zs room matches 4 run setblock 16 200 -11 minecraft:seagrass
execute if score #zs room matches 4 run setblock 16 200 -10 minecraft:seagrass
execute if score #zs room matches 4 run setblock 16 200 2 minecraft:seagrass
execute if score #zs room matches 4 run setblock 17 200 6 minecraft:seagrass
execute if score #zs room matches 4 run setblock 18 200 1 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 4 run setblock 18 200 3 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 4 run setblock 18 200 5 minecraft:seagrass
execute if score #zs room matches 4 positioned 4 201 3 run function rlk:room/prop/fo_crates
execute if score #zs room matches 4 positioned 6 203 -17 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 4 positioned 1 201 -2 run function rlk:room/prop/fo_rock
execute if score #zs room matches 4 positioned 1 201 6 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 2 201 6 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 14 201 15 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 13 201 4 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 11 203 -19 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 11 201 9 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 10 201 -6 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned 1 201 18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 3 201 16 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 4 201 15 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 8 201 4 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 10 201 -7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 12 201 14 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned 3 201 -2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 9 201 17 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 16 202 8 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 11 201 8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 4 201 14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 run setblock 3 207 6 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 3 207 7 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 4 207 7 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 18 209 -19 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 18 209 -18 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 18 209 -16 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 18 209 -14 minecraft:short_grass keep
return 5
