# 구역 건설 (root0_1, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 3 run fill -1 200 -9 1 200 -6 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -2 200 -15 2 200 -13 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -20 206 -9 -20 209 -6 minecraft:diorite
execute if score #zs room matches 3 run fill -20 201 -15 -20 201 -12 minecraft:prismarine
execute if score #zs room matches 3 run fill -20 208 -17 -20 210 -17 minecraft:diorite
execute if score #zs room matches 3 run fill -20 210 -14 -20 210 -9 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 210 -7 -20 210 -2 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 204 -1 -20 205 -1 minecraft:moss_block
execute if score #zs room matches 3 run fill -19 210 -20 -15 210 -20 minecraft:calcite
execute if score #zs room matches 3 run fill -17 210 -20 -14 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -9 209 -20 -7 210 -20 minecraft:moss_block
execute if score #zs room matches 3 run fill -14 206 -1 -14 206 -1 minecraft:moss_block
execute if score #zs room matches 3 run fill -12 206 -1 -9 206 -1 minecraft:prismarine
execute if score #zs room matches 3 run fill -14 204 -1 -10 206 -1 minecraft:diorite
execute if score #zs room matches 3 run fill -16 203 -1 -11 205 -1 minecraft:moss_block
execute if score #zs room matches 3 run fill -8 209 -1 -3 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 209 -18 19 210 -16 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 205 -7 19 208 -2 minecraft:moss_block
execute if score #zs room matches 3 run fill 19 210 -6 19 210 -6 minecraft:moss_block
execute if score #zs room matches 3 run fill 19 207 -7 19 210 -2 minecraft:calcite
execute if score #zs room matches 3 run fill 19 204 -5 19 205 -2 minecraft:diorite
execute if score #zs room matches 3 run fill 5 209 -20 9 209 -20 minecraft:calcite
execute if score #zs room matches 3 run fill 2 205 -20 7 205 -20 minecraft:diorite
execute if score #zs room matches 3 run fill 4 210 -20 9 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 13 210 -20 16 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 13 201 -20 16 203 -20 minecraft:moss_block
execute if score #zs room matches 3 run fill 0 210 -1 5 210 -1 minecraft:dark_prismarine
execute if score #zs room matches 3 run fill 6 209 -1 10 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 11 201 -1 16 203 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill 7 210 -1 11 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 10 209 -1 11 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 5 201 -1 10 201 -1 minecraft:diorite
execute if score #zs room matches 4 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -20 -1 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -1 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -19 -1 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 4 201 -19 6 201 -18 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 -19 16 201 -17 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -17 6 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 -16 15 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -15 13 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 -14 14 201 -14 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 -13 18 201 -3 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 -12 15 201 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 -10 -5 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -6 -7 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -6 -5 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 -6 13 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -5 -12 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 -5 4 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 -4 -13 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -4 4 201 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 -3 -6 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -3 2 201 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -2 -12 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 -2 -8 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -19 13 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill 7 202 -19 13 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 -6 -6 201 -4 minecraft:dirt
execute if score #zs room matches 4 run fill -6 202 -6 -6 202 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -5 -7 201 -4 minecraft:dirt
execute if score #zs room matches 4 run fill -11 202 -5 -7 202 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -5 -5 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill -5 202 -5 -5 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -4 -12 201 -3 minecraft:dirt
execute if score #zs room matches 4 run fill -12 202 -4 -12 202 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 -4 2 201 -4 minecraft:dirt
execute if score #zs room matches 4 run fill -4 202 -4 2 202 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -3 -8 201 -3 minecraft:dirt
execute if score #zs room matches 4 run fill -11 202 -3 -8 202 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 -3 1 201 -3 minecraft:dirt
execute if score #zs room matches 4 run fill -4 202 -3 1 202 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -2 -9 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill -11 202 -2 -9 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 -2 -2 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill -4 202 -2 -2 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -17 4 207 -16 minecraft:calcite
execute if score #zs room matches 4 run fill 3 208 -17 4 208 -16 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 -2 2 207 -2 minecraft:calcite
execute if score #zs room matches 4 run fill -1 208 -2 2 208 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -2 4 207 -2 minecraft:diorite
execute if score #zs room matches 4 run fill 3 208 -2 4 208 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -14 199 -17 -11 199 -16 minecraft:clay
execute if score #zs room matches 4 run fill -14 200 -17 -11 200 -16 minecraft:water
execute if score #zs room matches 4 run fill -8 199 -17 -4 199 -16 minecraft:clay
execute if score #zs room matches 4 run fill -8 200 -17 -4 200 -16 minecraft:water
execute if score #zs room matches 4 run fill 17 199 -17 18 199 -14 minecraft:clay
execute if score #zs room matches 4 run fill 17 200 -17 18 200 -14 minecraft:water
execute if score #zs room matches 4 run fill -10 199 -16 -9 199 -15 minecraft:clay
execute if score #zs room matches 4 run fill -10 200 -16 -9 200 -15 minecraft:water
execute if score #zs room matches 4 run fill -3 199 -16 -2 199 -15 minecraft:clay
execute if score #zs room matches 4 run fill -3 200 -16 -2 200 -15 minecraft:water
execute if score #zs room matches 4 run fill 16 199 -16 16 199 -14 minecraft:clay
execute if score #zs room matches 4 run fill 16 200 -16 16 200 -14 minecraft:water
execute if score #zs room matches 4 run fill 15 199 -14 15 199 -14 minecraft:clay
execute if score #zs room matches 4 run fill 15 200 -14 15 200 -14 minecraft:water
execute if score #zs room matches 4 run fill 5 199 -8 5 199 -4 minecraft:clay
execute if score #zs room matches 4 run fill 5 200 -8 5 200 -4 minecraft:water
execute if score #zs room matches 4 run fill 6 199 -6 7 199 -4 minecraft:clay
execute if score #zs room matches 4 run fill 6 200 -6 7 200 -4 minecraft:water
execute if score #zs room matches 4 run fill 10 199 -5 12 199 -4 minecraft:clay
execute if score #zs room matches 4 run fill 10 200 -5 12 200 -4 minecraft:water
execute if score #zs room matches 4 run fill 8 200 -6 8 200 -5 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 9 200 -5 9 200 -4 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 17 200 -18 18 200 -18 minecraft:sand
execute if score #zs room matches 4 run fill 14 200 -13 15 200 -13 minecraft:sand
execute if score #zs room matches 4 run fill 6 200 -3 6 200 -3 minecraft:sand
execute if score #zs room matches 4 run setblock -14 200 -16 minecraft:seagrass
execute if score #zs room matches 4 run setblock -9 200 -16 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 4 run setblock 10 200 -5 minecraft:seagrass
execute if score #zs room matches 4 positioned 11 202 -15 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 4 positioned 5 201 -14 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 4 positioned -4 201 -8 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -11 201 -10 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned 9 201 -11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 10 203 -18 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -1 203 -4 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -15 201 -9 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -6 201 -11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -17 201 -8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 10 201 -13 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned 9 201 -4 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -17 201 -15 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -3 201 -11 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned -3 201 -17 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned -7 203 -4 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned 12 201 -10 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned 3 201 -13 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 5 202 -18 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -19 201 -18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 run setblock 0 209 -2 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 2 209 -2 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 3 209 -17 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 3 209 -2 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 4 209 -17 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 4 209 -16 minecraft:birch_leaves[persistent=true] keep
return 5
