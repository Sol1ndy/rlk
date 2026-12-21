# 구역 건설 (levelup0_1, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 3 run fill -11 200 -9 -8 200 -8 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 12 200 -15 13 200 -12 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -20 203 -2 -20 203 -2 minecraft:calcite
execute if score #zs room matches 3 run fill -20 209 -9 -20 210 -6 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 204 -5 -20 207 -2 minecraft:diorite
execute if score #zs room matches 3 run fill -20 210 -19 -20 210 -16 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 209 -20 -20 210 -20 minecraft:prismarine
execute if score #zs room matches 3 run fill -4 208 -20 -4 209 -20 minecraft:prismarine
execute if score #zs room matches 3 run fill -20 209 -20 -16 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -18 201 -20 -14 202 -20 minecraft:prismarine
execute if score #zs room matches 3 run fill -15 209 -20 -14 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -19 204 -1 -18 204 -1 minecraft:diorite
execute if score #zs room matches 3 run fill -7 204 -1 -2 204 -1 minecraft:diorite
execute if score #zs room matches 3 run fill -9 210 -1 -5 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -15 205 -1 -13 207 -1 minecraft:diorite
execute if score #zs room matches 3 run fill -16 207 -1 -13 210 -1 minecraft:dark_prismarine
execute if score #zs room matches 3 run fill -10 202 -1 -7 202 -1 minecraft:diorite
execute if score #zs room matches 3 run fill 19 209 -5 19 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 201 -18 19 202 -14 minecraft:prismarine
execute if score #zs room matches 3 run fill 19 208 -16 19 209 -11 minecraft:diorite
execute if score #zs room matches 3 run fill 7 207 -20 12 207 -20 minecraft:dark_prismarine
execute if score #zs room matches 3 run fill 1 210 -20 2 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 7 210 -20 11 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 10 209 -20 15 209 -20 minecraft:moss_block
execute if score #zs room matches 3 run fill 6 204 -20 8 206 -20 minecraft:prismarine
execute if score #zs room matches 3 run fill 2 209 -1 5 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 3 209 -1 8 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 17 205 -1 19 208 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill 5 209 -1 6 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -20 -1 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -1 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -19 -1 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 4 run fill -15 201 -19 -14 201 -18 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 -19 -5 201 -14 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -19 9 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 -19 13 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -18 7 201 -17 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -18 12 201 -17 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -17 -15 201 -17 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 -17 -4 201 -17 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -17 5 201 -13 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -16 -15 201 -14 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -16 6 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -16 11 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -15 -7 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -15 10 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 -13 -6 201 -13 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 -11 -5 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -6 -7 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -6 -5 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -5 -12 201 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 -5 4 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -4 -11 201 -3 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -4 5 201 -4 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -3 4 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 -2 -9 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -2 -4 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 -19 -7 201 -18 minecraft:dirt
execute if score #zs room matches 4 run fill -13 202 -19 -7 202 -18 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -19 12 201 -19 minecraft:dirt
execute if score #zs room matches 4 run fill 10 202 -19 12 202 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -18 11 201 -17 minecraft:dirt
execute if score #zs room matches 4 run fill 8 202 -18 11 202 -17 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -17 -7 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill -12 202 -17 -7 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -16 10 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill 7 202 -16 10 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 -6 -6 201 -6 minecraft:dirt
execute if score #zs room matches 4 run fill -6 202 -6 -6 202 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -5 -7 201 -5 minecraft:dirt
execute if score #zs room matches 4 run fill -11 202 -5 -7 202 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -5 -5 201 -5 minecraft:dirt
execute if score #zs room matches 4 run fill -5 202 -5 -5 202 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 -4 -10 201 -3 minecraft:dirt
execute if score #zs room matches 4 run fill -10 202 -4 -10 202 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 -4 4 201 -4 minecraft:dirt
execute if score #zs room matches 4 run fill -4 202 -4 4 202 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -3 -3 201 -3 minecraft:dirt
execute if score #zs room matches 4 run fill -9 202 -3 -3 202 -3 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -3 3 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill 3 202 -3 3 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 -2 -6 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill -8 202 -2 -6 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -3 201 -2 -2 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill -3 202 -2 -2 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -2 2 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill 2 202 -2 2 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 -5 -6 202 -4 minecraft:dirt
execute if score #zs room matches 4 run fill -6 203 -5 -6 203 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -4 -7 202 -4 minecraft:dirt
execute if score #zs room matches 4 run fill -9 203 -4 -7 203 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -4 -5 202 -4 minecraft:dirt
execute if score #zs room matches 4 run fill -5 203 -4 -5 203 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 -3 2 202 -3 minecraft:dirt
execute if score #zs room matches 4 run fill -2 203 -3 2 203 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 -2 1 202 -2 minecraft:dirt
execute if score #zs room matches 4 run fill -1 203 -2 1 203 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -4 -19 206 -4 minecraft:calcite
execute if score #zs room matches 4 run fill -19 207 -4 -19 207 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -6 -19 206 -5 minecraft:diorite
execute if score #zs room matches 4 run fill -19 207 -6 -19 207 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -17 -13 207 -17 minecraft:calcite
execute if score #zs room matches 4 run fill -14 208 -17 -13 208 -17 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -16 -13 207 -16 minecraft:diorite
execute if score #zs room matches 4 run fill -14 208 -16 -13 208 -16 minecraft:podzol
execute if score #zs room matches 4 run fill -3 199 -19 -1 199 -15 minecraft:clay
execute if score #zs room matches 4 run fill -3 200 -19 -1 200 -15 minecraft:water
execute if score #zs room matches 4 run fill -4 199 -16 -4 199 -15 minecraft:clay
execute if score #zs room matches 4 run fill -4 200 -16 -4 200 -15 minecraft:water
execute if score #zs room matches 4 run fill -17 199 -13 -15 199 -8 minecraft:clay
execute if score #zs room matches 4 run fill -17 200 -13 -15 200 -8 minecraft:water
execute if score #zs room matches 4 run fill 5 199 -6 12 199 -5 minecraft:clay
execute if score #zs room matches 4 run fill 5 200 -6 12 200 -5 minecraft:water
execute if score #zs room matches 4 run fill -4 200 -19 -4 200 -18 minecraft:sand
execute if score #zs room matches 4 run fill 0 200 -19 0 200 -15 minecraft:sand
execute if score #zs room matches 4 run fill 7 200 -4 10 200 -4 minecraft:sand
execute if score #zs room matches 4 run fill 12 200 -4 12 200 -4 minecraft:sand
execute if score #zs room matches 4 run setblock -17 200 -9 minecraft:seagrass
execute if score #zs room matches 4 run setblock -16 200 -9 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 4 run setblock -15 200 -8 minecraft:seagrass
execute if score #zs room matches 4 run setblock -3 200 -16 minecraft:seagrass
execute if score #zs room matches 4 run setblock -2 200 -15 minecraft:seagrass
execute if score #zs room matches 4 run setblock -1 200 -16 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 4 run setblock 8 200 -6 minecraft:seagrass
execute if score #zs room matches 4 run setblock 10 200 -6 minecraft:seagrass
execute if score #zs room matches 4 positioned -10 202 -15 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 4 positioned 8 202 -15 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 4 positioned -19 201 -17 run function rlk:room/prop/fo_ruin_z
execute if score #zs room matches 4 positioned 14 201 -5 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned 18 201 -12 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned -8 203 -3 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned 9 201 -9 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned -3 203 -4 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 7 201 -3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 17 201 -9 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -10 201 -7 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned 2 201 -18 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -15 202 -19 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned -18 201 -11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 13 201 -4 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -19 201 -15 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 17 201 -6 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 7 202 -15 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -5 202 -11 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 run setblock -19 208 -6 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -14 209 -17 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -13 209 -16 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 positioned 2 201 -17 run function rlk:room/prop/fo_tree_b
return 5
