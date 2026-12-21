# 구역 건설 (levelup4_1, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -1 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -19 -1 208 -2 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -19 -1 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 3 run fill 0 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -7 200 -9 -3 200 -7 minecraft:gravel
execute if score #zs room matches 3 run fill -12 200 -13 -8 200 -10 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 6 200 -15 9 200 -13 minecraft:moss_block
execute if score #zs room matches 3 run fill -9 200 -12 -5 200 -10 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 2 200 -7 3 200 -6 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -20 210 -19 -20 210 -17 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 206 -20 -20 208 -18 minecraft:dark_prismarine
execute if score #zs room matches 3 run fill -20 208 -7 -20 209 -2 minecraft:calcite
execute if score #zs room matches 3 run fill -20 209 -15 -20 210 -15 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 205 -20 -20 208 -20 minecraft:calcite
execute if score #zs room matches 3 run fill -7 204 -20 -4 204 -20 minecraft:diorite
execute if score #zs room matches 3 run fill -18 210 -20 -16 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -10 203 -20 -8 205 -20 minecraft:moss_block
execute if score #zs room matches 3 run fill -15 202 -20 -13 205 -20 minecraft:diorite
execute if score #zs room matches 3 run fill -14 210 -20 -11 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -15 205 -20 -13 205 -20 minecraft:moss_block
execute if score #zs room matches 3 run fill -10 204 -1 -7 206 -1 minecraft:moss_block
execute if score #zs room matches 3 run fill -4 209 -1 -4 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -11 209 -1 -10 210 -1 minecraft:moss_block
execute if score #zs room matches 3 run fill -6 210 -1 -3 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 210 -5 19 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 205 -8 19 206 -5 minecraft:calcite
execute if score #zs room matches 3 run fill 19 205 -13 19 208 -10 minecraft:diorite
execute if score #zs room matches 3 run fill 19 201 -13 19 201 -8 minecraft:calcite
execute if score #zs room matches 3 run fill 19 209 -18 19 210 -13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 210 -12 19 210 -11 minecraft:diorite
execute if score #zs room matches 3 run fill 11 205 -20 15 208 -20 minecraft:calcite
execute if score #zs room matches 3 run fill 11 207 -20 14 207 -20 minecraft:calcite
execute if score #zs room matches 3 run fill 5 210 -20 8 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 3 202 -20 6 205 -20 minecraft:moss_block
execute if score #zs room matches 3 run fill 5 210 -1 6 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 8 205 -1 9 205 -1 minecraft:calcite
execute if score #zs room matches 3 run fill 12 202 -1 13 203 -1 minecraft:prismarine
execute if score #zs room matches 3 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -20 -1 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -1 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -19 -1 210 -2 minecraft:air
execute if score #zs room matches 3 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 0 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 0 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 0 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 3 run fill -19 201 -19 -18 201 -19 minecraft:podzol
execute if score #zs room matches 3 run fill -19 201 -18 -19 201 -18 minecraft:podzol
execute if score #zs room matches 3 run fill -8 201 -17 -8 201 -15 minecraft:podzol
execute if score #zs room matches 3 run fill -14 201 -15 -9 201 -15 minecraft:podzol
execute if score #zs room matches 3 run fill -15 201 -14 -15 201 -6 minecraft:podzol
execute if score #zs room matches 3 run fill 5 201 -10 5 201 -6 minecraft:podzol
execute if score #zs room matches 3 run fill -19 201 -7 -19 201 -6 minecraft:podzol
execute if score #zs room matches 3 run fill -18 201 -6 -16 201 -6 minecraft:podzol
execute if score #zs room matches 3 run fill 6 201 -6 11 201 -6 minecraft:podzol
execute if score #zs room matches 3 run fill -5 201 -5 4 201 -5 minecraft:podzol
execute if score #zs room matches 3 run fill 11 201 -5 11 201 -3 minecraft:podzol
execute if score #zs room matches 3 run fill -5 201 -4 -4 201 -4 minecraft:podzol
execute if score #zs room matches 3 run fill -5 201 -3 -5 201 -2 minecraft:podzol
execute if score #zs room matches 3 run fill 10 201 -3 10 201 -2 minecraft:podzol
execute if score #zs room matches 3 run fill -4 201 -2 -4 201 -2 minecraft:podzol
execute if score #zs room matches 3 run fill -17 201 -19 -13 201 -19 minecraft:dirt
execute if score #zs room matches 3 run fill -17 202 -19 -13 202 -19 minecraft:podzol
execute if score #zs room matches 3 run fill -18 201 -18 -16 201 -18 minecraft:dirt
execute if score #zs room matches 3 run fill -18 202 -18 -16 202 -18 minecraft:podzol
execute if score #zs room matches 3 run fill -19 201 -17 -17 201 -17 minecraft:dirt
execute if score #zs room matches 3 run fill -19 202 -17 -17 202 -17 minecraft:podzol
execute if score #zs room matches 3 run fill -11 201 -17 -9 201 -16 minecraft:dirt
execute if score #zs room matches 3 run fill -11 202 -17 -9 202 -16 minecraft:podzol
execute if score #zs room matches 3 run fill -19 201 -16 -18 201 -16 minecraft:dirt
execute if score #zs room matches 3 run fill -19 202 -16 -18 202 -16 minecraft:podzol
execute if score #zs room matches 3 run fill -14 201 -16 -12 201 -16 minecraft:dirt
execute if score #zs room matches 3 run fill -14 202 -16 -12 202 -16 minecraft:podzol
execute if score #zs room matches 3 run fill -19 201 -15 -19 201 -15 minecraft:dirt
execute if score #zs room matches 3 run fill -19 202 -15 -19 202 -15 minecraft:podzol
execute if score #zs room matches 3 run fill -15 201 -15 -15 201 -15 minecraft:dirt
execute if score #zs room matches 3 run fill -15 202 -15 -15 202 -15 minecraft:podzol
execute if score #zs room matches 3 run fill -16 201 -14 -16 201 -7 minecraft:dirt
execute if score #zs room matches 3 run fill -16 202 -14 -16 202 -7 minecraft:podzol
execute if score #zs room matches 3 run fill -19 201 -9 -19 201 -8 minecraft:dirt
execute if score #zs room matches 3 run fill -19 202 -9 -19 202 -8 minecraft:podzol
execute if score #zs room matches 3 run fill -18 201 -8 -17 201 -7 minecraft:dirt
execute if score #zs room matches 3 run fill -18 202 -8 -17 202 -7 minecraft:podzol
execute if score #zs room matches 3 run fill 5 201 -5 10 201 -5 minecraft:dirt
execute if score #zs room matches 3 run fill 5 202 -5 10 202 -5 minecraft:podzol
execute if score #zs room matches 3 run fill -3 201 -4 4 201 -4 minecraft:dirt
execute if score #zs room matches 3 run fill -3 202 -4 4 202 -4 minecraft:podzol
execute if score #zs room matches 3 run fill 9 201 -4 10 201 -4 minecraft:dirt
execute if score #zs room matches 3 run fill 9 202 -4 10 202 -4 minecraft:podzol
execute if score #zs room matches 3 run fill -4 201 -3 -3 201 -3 minecraft:dirt
execute if score #zs room matches 3 run fill -4 202 -3 -3 202 -3 minecraft:podzol
execute if score #zs room matches 3 run fill 9 201 -3 9 201 -2 minecraft:dirt
execute if score #zs room matches 3 run fill 9 202 -3 9 202 -2 minecraft:podzol
execute if score #zs room matches 3 run fill -3 201 -2 -3 201 -2 minecraft:dirt
execute if score #zs room matches 3 run fill -3 202 -2 -3 202 -2 minecraft:podzol
execute if score #zs room matches 3 run fill 5 201 -2 8 201 -2 minecraft:dirt
execute if score #zs room matches 3 run fill 5 202 -2 8 202 -2 minecraft:podzol
execute if score #zs room matches 3 run fill -15 201 -18 -13 202 -17 minecraft:dirt
execute if score #zs room matches 3 run fill -15 203 -18 -13 203 -17 minecraft:podzol
execute if score #zs room matches 3 run fill -16 201 -17 -16 202 -15 minecraft:dirt
execute if score #zs room matches 3 run fill -16 203 -17 -16 203 -15 minecraft:podzol
execute if score #zs room matches 3 run fill -12 201 -17 -12 202 -17 minecraft:dirt
execute if score #zs room matches 3 run fill -12 203 -17 -12 203 -17 minecraft:podzol
execute if score #zs room matches 3 run fill -17 201 -16 -17 202 -9 minecraft:dirt
execute if score #zs room matches 3 run fill -17 203 -16 -17 203 -9 minecraft:podzol
execute if score #zs room matches 3 run fill -15 201 -16 -15 202 -16 minecraft:dirt
execute if score #zs room matches 3 run fill -15 203 -16 -15 203 -16 minecraft:podzol
execute if score #zs room matches 3 run fill -18 201 -15 -18 202 -9 minecraft:dirt
execute if score #zs room matches 3 run fill -18 203 -15 -18 203 -9 minecraft:podzol
execute if score #zs room matches 3 run fill -19 201 -14 -19 202 -10 minecraft:dirt
execute if score #zs room matches 3 run fill -19 203 -14 -19 203 -10 minecraft:podzol
execute if score #zs room matches 3 run fill 5 201 -4 8 202 -3 minecraft:dirt
execute if score #zs room matches 3 run fill 5 203 -4 8 203 -3 minecraft:podzol
execute if score #zs room matches 3 run fill -2 201 -3 4 202 -2 minecraft:dirt
execute if score #zs room matches 3 run fill -2 203 -3 4 203 -2 minecraft:podzol
execute if score #zs room matches 3 run fill 10 201 -17 11 206 -16 minecraft:diorite
execute if score #zs room matches 3 run fill 10 207 -17 11 207 -16 minecraft:podzol
execute if score #zs room matches 3 run fill -12 201 -19 -10 207 -18 minecraft:calcite
execute if score #zs room matches 3 run fill -12 208 -19 -10 208 -18 minecraft:podzol
execute if score #zs room matches 3 run fill 2 201 -19 2 207 -17 minecraft:calcite
execute if score #zs room matches 3 run fill 2 208 -19 2 208 -17 minecraft:podzol
execute if score #zs room matches 3 run fill 6 201 -19 7 207 -17 minecraft:calcite
execute if score #zs room matches 3 run fill 6 208 -19 7 208 -17 minecraft:podzol
execute if score #zs room matches 3 run fill -9 201 -18 -7 207 -18 minecraft:calcite
execute if score #zs room matches 3 run fill -9 208 -18 -7 208 -18 minecraft:podzol
execute if score #zs room matches 3 run fill 3 201 -18 5 207 -17 minecraft:calcite
execute if score #zs room matches 3 run fill 3 208 -18 5 208 -17 minecraft:podzol
execute if score #zs room matches 3 run fill -9 201 -19 -7 207 -19 minecraft:diorite
execute if score #zs room matches 3 run fill -9 208 -19 -7 208 -19 minecraft:podzol
execute if score #zs room matches 3 run fill 3 201 -19 5 207 -19 minecraft:diorite
execute if score #zs room matches 3 run fill 3 208 -19 5 208 -19 minecraft:podzol
execute if score #zs room matches 3 run fill -6 199 -11 -5 199 -6 minecraft:clay
execute if score #zs room matches 4 run fill -6 200 -11 -5 200 -6 minecraft:water
execute if score #zs room matches 4 run fill -14 199 -6 -7 199 -2 minecraft:clay
execute if score #zs room matches 4 run fill -14 200 -6 -7 200 -2 minecraft:water
execute if score #zs room matches 4 run fill 12 199 -6 14 199 -2 minecraft:clay
execute if score #zs room matches 4 run fill 12 200 -6 14 200 -2 minecraft:water
execute if score #zs room matches 4 run fill -6 199 -5 -6 199 -2 minecraft:clay
execute if score #zs room matches 4 run fill -6 200 -5 -6 200 -2 minecraft:water
execute if score #zs room matches 4 run fill 14 200 -7 14 200 -7 minecraft:sand
execute if score #zs room matches 4 run fill -15 200 -5 -15 200 -2 minecraft:sand
execute if score #zs room matches 4 run fill 15 200 -4 15 200 -2 minecraft:sand
execute if score #zs room matches 4 run fill 11 200 -2 11 200 -2 minecraft:sand
execute if score #zs room matches 4 run setblock -14 200 -5 minecraft:seagrass
execute if score #zs room matches 4 run setblock -14 200 -2 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 4 run setblock -13 200 -4 minecraft:seagrass
execute if score #zs room matches 4 run setblock -12 200 -5 minecraft:seagrass
execute if score #zs room matches 4 run setblock -12 200 -2 minecraft:seagrass
execute if score #zs room matches 4 run setblock -11 200 -4 minecraft:seagrass
execute if score #zs room matches 4 run setblock -10 200 -6 minecraft:seagrass
execute if score #zs room matches 4 run setblock -9 200 -3 minecraft:seagrass
execute if score #zs room matches 4 run setblock -9 200 -2 minecraft:seagrass
execute if score #zs room matches 4 run setblock -8 200 -4 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 4 run setblock -6 200 -4 minecraft:seagrass
execute if score #zs room matches 4 run setblock -6 200 -2 minecraft:seagrass
execute if score #zs room matches 4 run setblock -5 200 -10 minecraft:seagrass
execute if score #zs room matches 4 run setblock 12 200 -6 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 4 run setblock 12 200 -3 minecraft:seagrass
execute if score #zs room matches 4 run setblock 13 200 -6 minecraft:seagrass
execute if score #zs room matches 4 run setblock 13 200 -3 minecraft:seagrass
execute if score #zs room matches 4 run setblock 14 200 -5 minecraft:seagrass
execute if score #zs room matches 4 run setblock 14 200 -2 minecraft:seagrass
execute if score #zs room matches 4 positioned -11 202 -15 run function rlk:room/prop/fo_ruin_x
execute if score #zs room matches 4 positioned -17 201 -5 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 4 positioned -2 201 -15 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 4 positioned -19 204 -13 run function rlk:room/prop/fo_rock
execute if score #zs room matches 4 positioned 11 201 -15 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -1 201 -11 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -2 201 -13 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned 14 201 -13 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned 16 201 -11 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -7 201 -10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 15 201 -3 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned 5 202 -8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -19 202 -19 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 10 202 -2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -1 202 -5 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned 4 203 -4 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned -7 201 -14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -16 203 -11 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 1 201 -12 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -13 204 -17 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 12 201 -11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 5 202 -10 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 run setblock -12 209 -19 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -12 209 -18 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -11 209 -19 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -11 209 -18 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -10 209 -19 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -9 209 -19 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -9 209 -18 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -8 209 -19 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -7 209 -18 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 2 209 -19 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 2 209 -18 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 2 209 -17 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 3 209 -18 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 4 209 -19 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 5 209 -17 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 6 209 -18 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 6 209 -17 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 7 209 -19 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 7 209 -17 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 10 208 -17 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 10 208 -16 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 11 208 -16 minecraft:short_grass keep
return 5
