# 구역 건설 (root4_1, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -1 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -19 -1 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -1 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 3 run fill 0 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -6 200 -18 -5 200 -16 minecraft:calcite
execute if score #zs room matches 3 run fill -20 207 -20 -20 207 -15 minecraft:moss_block
execute if score #zs room matches 3 run fill -20 210 -18 -20 210 -14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 208 -17 -20 210 -14 minecraft:dark_prismarine
execute if score #zs room matches 3 run fill -20 209 -15 -20 210 -15 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 209 -20 -20 210 -17 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 208 -3 -20 209 -3 minecraft:diorite
execute if score #zs room matches 3 run fill -19 210 -20 -17 210 -20 minecraft:calcite
execute if score #zs room matches 3 run fill -10 209 -20 -9 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -8 210 -20 -6 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -19 209 -20 -16 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -17 210 -20 -16 210 -20 minecraft:moss_block
execute if score #zs room matches 3 run fill -17 204 -20 -12 204 -20 minecraft:moss_block
execute if score #zs room matches 3 run fill -6 210 -1 -3 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -15 201 -1 -12 201 -1 minecraft:diorite
execute if score #zs room matches 3 run fill -10 209 -1 -8 210 -1 minecraft:moss_block
execute if score #zs room matches 3 run fill 19 207 -10 19 209 -7 minecraft:calcite
execute if score #zs room matches 3 run fill 19 209 -4 19 210 -2 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 203 -6 19 204 -1 minecraft:calcite
execute if score #zs room matches 3 run fill 19 201 -19 19 204 -15 minecraft:prismarine
execute if score #zs room matches 3 run fill 0 210 -20 5 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 2 209 -20 3 209 -20 minecraft:calcite
execute if score #zs room matches 3 run fill 5 209 -20 7 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 9 210 -20 14 210 -20 minecraft:dark_prismarine
execute if score #zs room matches 3 run fill 4 209 -1 6 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 8 210 -1 9 210 -1 minecraft:calcite
execute if score #zs room matches 3 run fill 3 210 -1 5 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -20 -1 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -1 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -19 -1 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 10 201 -19 10 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -18 9 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 -16 -1 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -15 -13 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 0 201 -15 4 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -15 8 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -14 -15 201 -9 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -14 5 201 -11 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -13 -19 201 -10 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -8 -15 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -6 -15 201 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -5 -16 201 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -3 -17 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -2 -19 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -19 3 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill 2 202 -19 3 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -18 8 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill 4 202 -18 8 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill 0 201 -16 1 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill 0 202 -16 1 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -15 5 201 -15 minecraft:dirt
execute if score #zs room matches 4 run fill 5 202 -15 5 202 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -9 -19 201 -3 minecraft:dirt
execute if score #zs room matches 4 run fill -19 202 -9 -19 202 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -8 -17 201 -4 minecraft:dirt
execute if score #zs room matches 4 run fill -18 202 -8 -17 202 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -6 -16 201 -6 minecraft:dirt
execute if score #zs room matches 4 run fill -16 202 -6 -16 202 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 -19 1 207 -17 minecraft:calcite
execute if score #zs room matches 4 run fill -2 208 -19 1 208 -17 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -19 9 207 -19 minecraft:calcite
execute if score #zs room matches 4 run fill 6 208 -19 9 208 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -19 5 207 -19 minecraft:diorite
execute if score #zs room matches 4 run fill 4 208 -19 5 208 -19 minecraft:podzol
execute if score #zs room matches 4 run fill -19 199 -19 -7 199 -16 minecraft:clay
execute if score #zs room matches 4 run fill -19 200 -19 -7 200 -16 minecraft:water
execute if score #zs room matches 4 run fill -19 199 -15 -18 199 -15 minecraft:clay
execute if score #zs room matches 4 run fill -19 200 -15 -18 200 -15 minecraft:water
execute if score #zs room matches 4 run fill -12 199 -15 -7 199 -15 minecraft:clay
execute if score #zs room matches 4 run fill -12 200 -15 -7 200 -15 minecraft:water
execute if score #zs room matches 4 run fill -6 199 -11 -5 199 -9 minecraft:clay
execute if score #zs room matches 4 run fill -6 200 -11 -5 200 -9 minecraft:water
execute if score #zs room matches 4 run fill 5 199 -5 5 199 -4 minecraft:clay
execute if score #zs room matches 4 run fill 5 200 -5 5 200 -4 minecraft:water
execute if score #zs room matches 4 run fill 8 199 -5 13 199 -4 minecraft:clay
execute if score #zs room matches 4 run fill 8 200 -5 13 200 -4 minecraft:water
execute if score #zs room matches 4 run fill 6 200 -6 6 200 -5 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 7 200 -5 7 200 -4 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -6 200 -19 -6 200 -14 minecraft:sand
execute if score #zs room matches 4 run fill -19 200 -14 -19 200 -14 minecraft:sand
execute if score #zs room matches 4 run fill -6 200 -12 -5 200 -12 minecraft:sand
execute if score #zs room matches 4 run fill -6 200 -8 -6 200 -8 minecraft:sand
execute if score #zs room matches 4 run setblock -19 200 -17 minecraft:seagrass
execute if score #zs room matches 4 run setblock -18 200 -17 minecraft:seagrass
execute if score #zs room matches 4 run setblock -17 200 -19 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 4 run setblock -17 200 -18 minecraft:seagrass
execute if score #zs room matches 4 run setblock -16 200 -17 minecraft:seagrass
execute if score #zs room matches 4 run setblock -15 200 -17 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 4 run setblock -15 200 -16 minecraft:seagrass
execute if score #zs room matches 4 run setblock -13 200 -16 minecraft:seagrass
execute if score #zs room matches 4 run setblock -11 200 -17 minecraft:seagrass
execute if score #zs room matches 4 run setblock -11 200 -16 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 4 run setblock -10 200 -18 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 4 run setblock -9 200 -17 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 4 run setblock -9 200 -15 minecraft:seagrass
execute if score #zs room matches 4 run setblock -7 200 -19 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 4 run setblock 8 200 -5 minecraft:seagrass
execute if score #zs room matches 4 positioned -8 201 -4 run function rlk:room/prop/fo_ruin_x
execute if score #zs room matches 4 positioned -19 203 -9 run function rlk:room/prop/fo_ruin_z
execute if score #zs room matches 4 positioned -15 201 -2 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 4 positioned -12 201 -6 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 4 positioned -18 202 -2 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -9 201 -3 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned 3 203 -16 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -10 201 -6 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 18 201 -3 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned 10 201 -11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -4 201 -13 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 12 201 -8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 14 201 -19 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 5 201 -9 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 17 201 -8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -19 203 -4 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 7 201 -8 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned -17 202 -3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 8 201 -6 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -3 201 -4 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -18 203 -8 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 run setblock -2 209 -19 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -2 209 -17 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -1 209 -17 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 0 209 -19 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 0 209 -18 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 1 209 -19 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 1 209 -18 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 1 209 -17 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 5 209 -19 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 6 209 -19 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 9 209 -19 minecraft:birch_leaves[persistent=true] keep
return 5
