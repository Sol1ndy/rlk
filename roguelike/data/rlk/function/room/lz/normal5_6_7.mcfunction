# 구역 건설 (normal5_6, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 1 -2 208 19 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 20 -1 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill -20 201 20 -20 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -1 201 20 -1 209 39 minecraft:stone
execute if score #zs room matches 3 run fill -19 201 39 -2 209 39 minecraft:stone
execute if score #zs room matches 3 run fill -19 201 20 -2 208 38 minecraft:air
execute if score #zs room matches 3 run fill -19 209 20 -2 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -10 200 2 -8 200 4 minecraft:gravel
execute if score #zs room matches 3 run fill -19 200 2 -16 200 3 minecraft:gravel
execute if score #zs room matches 3 run fill -15 200 2 -13 200 4 minecraft:moss_block
execute if score #zs room matches 3 run fill -15 200 12 -12 200 14 minecraft:calcite
execute if score #zs room matches 3 run fill -20 210 18 -20 210 18 minecraft:moss_block
execute if score #zs room matches 3 run fill -20 210 3 -20 210 5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 209 8 -20 210 9 minecraft:moss_block
execute if score #zs room matches 3 run fill -1 206 10 -1 206 10 minecraft:moss_block
execute if score #zs room matches 3 run fill -1 210 9 -1 210 13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -1 210 11 -1 210 15 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -1 206 10 -1 206 10 minecraft:prismarine
execute if score #zs room matches 3 run fill -1 202 5 -1 202 9 minecraft:moss_block
execute if score #zs room matches 3 run fill -1 209 9 -1 210 12 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -8 210 0 -4 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -18 209 0 -14 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -14 210 0 -9 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 209 35 -20 210 37 minecraft:calcite
execute if score #zs room matches 3 run fill -20 202 21 -20 202 26 minecraft:calcite
execute if score #zs room matches 3 run fill -20 207 36 -20 207 38 minecraft:calcite
execute if score #zs room matches 3 run fill -20 207 20 -20 208 23 minecraft:calcite
execute if score #zs room matches 3 run fill -20 203 32 -20 203 35 minecraft:calcite
execute if score #zs room matches 3 run fill -1 210 33 -1 210 36 minecraft:moss_block
execute if score #zs room matches 3 run fill -1 209 38 -1 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -1 206 32 -1 209 33 minecraft:moss_block
execute if score #zs room matches 3 run fill -1 206 35 -1 206 37 minecraft:calcite
execute if score #zs room matches 3 run fill -1 206 29 -1 209 31 minecraft:calcite
execute if score #zs room matches 3 run fill -1 207 28 -1 207 30 minecraft:diorite
execute if score #zs room matches 3 run fill -20 203 39 -18 204 39 minecraft:diorite
execute if score #zs room matches 3 run fill -11 207 39 -8 210 39 minecraft:diorite
execute if score #zs room matches 3 run fill -13 204 39 -12 205 39 minecraft:diorite
execute if score #zs room matches 3 run fill -9 209 39 -5 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -10 202 39 -6 202 39 minecraft:calcite
execute if score #zs room matches 3 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 1 -2 210 19 minecraft:air
execute if score #zs room matches 4 run fill -20 210 20 -20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 20 -1 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 39 -2 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 20 -2 210 38 minecraft:air
execute if score #zs room matches 4 run fill -5 201 13 -2 201 23 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 14 -6 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 15 -13 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 15 -7 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 16 -15 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 24 -16 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 26 -18 201 26 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 28 -11 201 29 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 29 -14 201 29 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 29 -9 201 30 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 30 -12 201 38 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 30 -8 201 33 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 31 -9 201 31 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 32 -3 201 33 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 33 -2 201 38 minecraft:podzol
execute if score #zs room matches 4 run fill -3 201 34 -3 201 34 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 36 -10 201 38 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 37 -11 201 38 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 38 -13 201 38 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 16 -16 201 23 minecraft:dirt
execute if score #zs room matches 4 run fill -19 202 16 -16 202 23 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 30 -11 201 36 minecraft:dirt
execute if score #zs room matches 4 run fill -11 202 30 -11 202 36 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 31 -10 201 35 minecraft:dirt
execute if score #zs room matches 4 run fill -10 202 31 -10 202 35 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 32 -9 201 38 minecraft:dirt
execute if score #zs room matches 4 run fill -9 202 32 -9 202 38 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 34 -4 201 38 minecraft:dirt
execute if score #zs room matches 4 run fill -8 202 34 -4 202 38 minecraft:podzol
execute if score #zs room matches 4 run fill -3 201 35 -3 201 38 minecraft:dirt
execute if score #zs room matches 4 run fill -3 202 35 -3 202 38 minecraft:podzol
execute if score #zs room matches 4 run fill -15 199 6 -6 199 9 minecraft:clay
execute if score #zs room matches 4 run fill -15 200 6 -6 200 9 minecraft:water
execute if score #zs room matches 4 run fill -2 199 6 -2 199 8 minecraft:clay
execute if score #zs room matches 4 run fill -2 200 6 -2 200 8 minecraft:water
execute if score #zs room matches 4 run fill -19 199 7 -16 199 9 minecraft:clay
execute if score #zs room matches 4 run fill -19 200 7 -16 200 9 minecraft:water
execute if score #zs room matches 4 run fill -5 199 7 -5 199 9 minecraft:clay
execute if score #zs room matches 4 run fill -5 200 7 -5 200 9 minecraft:water
execute if score #zs room matches 4 run fill -13 199 10 -6 199 10 minecraft:clay
execute if score #zs room matches 4 run fill -13 200 10 -6 200 10 minecraft:water
execute if score #zs room matches 4 run fill -14 199 25 -5 199 26 minecraft:clay
execute if score #zs room matches 4 run fill -14 200 25 -5 200 26 minecraft:water
execute if score #zs room matches 4 run fill -2 199 25 -2 199 27 minecraft:clay
execute if score #zs room matches 4 run fill -2 200 25 -2 200 27 minecraft:water
execute if score #zs room matches 4 run fill -16 199 26 -15 199 26 minecraft:clay
execute if score #zs room matches 4 run fill -16 200 26 -15 200 26 minecraft:water
execute if score #zs room matches 4 run fill -9 199 27 -5 199 27 minecraft:clay
execute if score #zs room matches 4 run fill -9 200 27 -5 200 27 minecraft:water
execute if score #zs room matches 4 run fill -4 200 6 -4 200 8 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -3 200 7 -3 200 9 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -3 200 24 -3 200 26 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -4 200 25 -4 200 27 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -16 200 6 -16 200 6 minecraft:sand
execute if score #zs room matches 4 run fill -5 200 6 -5 200 6 minecraft:sand
execute if score #zs room matches 4 run fill -17 200 26 -17 200 27 minecraft:sand
execute if score #zs room matches 4 run fill -16 200 27 -10 200 27 minecraft:sand
execute if score #zs room matches 4 run setblock -18 200 8 minecraft:seagrass
execute if score #zs room matches 4 run setblock -17 200 9 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 4 run setblock -16 200 9 minecraft:seagrass
execute if score #zs room matches 4 run setblock -13 200 26 minecraft:seagrass
execute if score #zs room matches 4 run setblock -11 200 8 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 4 run setblock -11 200 25 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 4 run setblock -9 200 7 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 4 run setblock -8 200 6 minecraft:seagrass
execute if score #zs room matches 4 run setblock -8 200 9 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 4 run setblock -8 200 25 minecraft:seagrass
execute if score #zs room matches 4 run setblock -8 200 26 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 4 run setblock -7 200 9 minecraft:seagrass
execute if score #zs room matches 4 run setblock -7 200 25 minecraft:seagrass
execute if score #zs room matches 4 run setblock -7 200 26 minecraft:seagrass
execute if score #zs room matches 4 positioned -9 201 13 run function rlk:room/prop/fo_bench
execute if score #zs room matches 4 positioned -13 202 38 run function rlk:room/prop/fo_crates
execute if score #zs room matches 4 positioned -10 203 32 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 4 positioned -16 202 15 run function rlk:room/prop/fo_bench
execute if score #zs room matches 4 positioned -16 201 35 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 4 positioned -8 202 33 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 4 positioned -14 201 31 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 4 positioned -13 201 33 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 4 positioned -12 202 29 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 4 positioned -12 201 11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -6 201 30 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -7 201 3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -4 201 11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -3 203 37 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned -17 202 25 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -9 201 2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -5 201 3 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -5 202 13 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -19 201 6 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -18 201 1 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -2 201 32 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -9 203 34 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned -2 201 31 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -15 202 29 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -13 201 12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -17 202 25 run function rlk:room/prop/fo_flower
return 5
