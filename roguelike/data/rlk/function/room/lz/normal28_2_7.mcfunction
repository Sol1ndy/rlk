# 구역 건설 (normal28_2, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 3 run fill -11 200 -4 -8 200 -2 minecraft:moss_block
execute if score #zs room matches 3 run fill 1 200 -16 3 200 -15 minecraft:gravel
execute if score #zs room matches 3 run fill 7 200 -15 11 200 -14 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 9 200 -4 11 200 -2 minecraft:calcite
execute if score #zs room matches 3 run fill 13 200 -16 15 200 -15 minecraft:gravel
execute if score #zs room matches 3 run fill 9 200 -15 11 200 -12 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -15 200 -6 -12 200 -4 minecraft:gravel
execute if score #zs room matches 3 run fill -20 209 -7 -20 210 -5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 204 -13 -20 207 -12 minecraft:diorite
execute if score #zs room matches 3 run fill -20 201 -13 -20 201 -12 minecraft:calcite
execute if score #zs room matches 3 run fill -20 209 -13 -20 210 -12 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 204 -11 -20 204 -7 minecraft:moss_block
execute if score #zs room matches 3 run fill -8 205 -20 -4 208 -20 minecraft:prismarine
execute if score #zs room matches 3 run fill -7 210 -20 -6 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -16 209 -20 -12 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -16 202 -1 -12 205 -1 minecraft:prismarine
execute if score #zs room matches 3 run fill -14 209 -1 -13 210 -1 minecraft:diorite
execute if score #zs room matches 3 run fill -12 210 -1 -9 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -12 205 -1 -9 208 -1 minecraft:moss_block
execute if score #zs room matches 3 run fill -19 206 -1 -14 208 -1 minecraft:dark_prismarine
execute if score #zs room matches 3 run fill 19 209 -15 19 210 -12 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 206 -12 19 208 -12 minecraft:calcite
execute if score #zs room matches 3 run fill 19 204 -10 19 206 -9 minecraft:calcite
execute if score #zs room matches 3 run fill 19 209 -15 19 209 -13 minecraft:calcite
execute if score #zs room matches 3 run fill 14 210 -20 14 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 15 202 -20 15 203 -20 minecraft:prismarine
execute if score #zs room matches 3 run fill 16 202 -20 18 202 -20 minecraft:moss_block
execute if score #zs room matches 3 run fill 12 209 -20 14 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 9 209 -20 12 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 3 208 -1 7 210 -1 minecraft:prismarine
execute if score #zs room matches 3 run fill 12 201 -1 17 202 -1 minecraft:moss_block
execute if score #zs room matches 3 run fill 4 208 -1 8 210 -1 minecraft:diorite
execute if score #zs room matches 3 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -20 -1 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -1 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -19 -1 210 -2 minecraft:air
execute if score #zs room matches 3 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 0 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 0 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 0 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 3 run fill -17 201 -19 -17 201 -15 minecraft:podzol
execute if score #zs room matches 3 run fill -16 201 -14 -15 201 -14 minecraft:podzol
execute if score #zs room matches 3 run fill -19 201 -13 -16 201 -13 minecraft:podzol
execute if score #zs room matches 3 run fill -19 201 -8 -18 201 -7 minecraft:podzol
execute if score #zs room matches 3 run fill -17 201 -7 -17 201 -2 minecraft:podzol
execute if score #zs room matches 3 run fill 5 201 -7 5 201 -7 minecraft:podzol
execute if score #zs room matches 3 run fill -1 201 -5 3 201 -5 minecraft:podzol
execute if score #zs room matches 3 run fill -2 201 -4 -1 201 -2 minecraft:podzol
execute if score #zs room matches 3 run fill 3 201 -4 3 201 -2 minecraft:podzol
execute if score #zs room matches 3 run fill -19 201 -19 -18 201 -14 minecraft:dirt
execute if score #zs room matches 3 run fill -19 202 -19 -18 202 -14 minecraft:podzol
execute if score #zs room matches 3 run fill -17 201 -14 -17 201 -14 minecraft:dirt
execute if score #zs room matches 3 run fill -17 202 -14 -17 202 -14 minecraft:podzol
execute if score #zs room matches 3 run fill -19 201 -6 -18 201 -2 minecraft:dirt
execute if score #zs room matches 3 run fill -19 202 -6 -18 202 -2 minecraft:podzol
execute if score #zs room matches 3 run fill 0 201 -4 2 201 -2 minecraft:dirt
execute if score #zs room matches 3 run fill 0 202 -4 2 202 -2 minecraft:podzol
execute if score #zs room matches 3 run fill -10 201 -12 -9 205 -11 minecraft:calcite
execute if score #zs room matches 3 run fill -10 206 -12 -9 206 -11 minecraft:podzol
execute if score #zs room matches 3 run fill -11 201 -11 -11 205 -10 minecraft:calcite
execute if score #zs room matches 3 run fill -11 206 -11 -11 206 -10 minecraft:podzol
execute if score #zs room matches 3 run fill -10 201 -10 -10 205 -10 minecraft:calcite
execute if score #zs room matches 3 run fill -10 206 -10 -10 206 -10 minecraft:podzol
execute if score #zs room matches 3 run fill -2 201 -19 1 206 -19 minecraft:calcite
execute if score #zs room matches 3 run fill -2 207 -19 1 207 -19 minecraft:podzol
execute if score #zs room matches 3 run fill -17 201 -12 -16 207 -11 minecraft:calcite
execute if score #zs room matches 3 run fill -17 208 -12 -16 208 -11 minecraft:podzol
execute if score #zs room matches 3 run fill 5 186 -20 10 199 -10 minecraft:stone
execute if score #zs room matches 3 run fill 6 186 -19 9 186 -11 minecraft:clay
execute if score #zs room matches 3 run fill 6 187 -19 9 188 -11 minecraft:water
execute if score #zs room matches 3 run fill 6 189 -19 9 201 -11 minecraft:air
execute if score #zs room matches 3 run fill 12 199 -19 14 199 -7 minecraft:clay
execute if score #zs room matches 3 run fill 12 200 -19 14 200 -7 minecraft:water
execute if score #zs room matches 3 run fill -7 199 -9 -5 199 -2 minecraft:clay
execute if score #zs room matches 3 run fill -7 200 -9 -5 200 -2 minecraft:water
execute if score #zs room matches 3 run fill 10 199 -8 11 199 -7 minecraft:clay
execute if score #zs room matches 3 run fill 10 200 -8 11 200 -7 minecraft:water
execute if score #zs room matches 3 run fill -16 199 -6 -8 199 -2 minecraft:clay
execute if score #zs room matches 3 run fill -16 200 -6 -8 200 -2 minecraft:water
execute if score #zs room matches 3 run fill -4 199 -5 -3 199 -2 minecraft:clay
execute if score #zs room matches 3 run fill -4 200 -5 -3 200 -2 minecraft:water
execute if score #zs room matches 3 run fill 15 200 -19 15 200 -17 minecraft:sand
execute if score #zs room matches 3 run fill -6 200 -10 -5 200 -10 minecraft:sand
execute if score #zs room matches 3 run fill -8 200 -9 -8 200 -7 minecraft:sand
execute if score #zs room matches 3 run fill 9 200 -8 9 200 -8 minecraft:sand
execute if score #zs room matches 3 run fill -16 200 -7 -9 200 -7 minecraft:sand
execute if score #zs room matches 3 run fill -2 200 -5 -2 200 -5 minecraft:sand
execute if score #zs room matches 3 run setblock -16 200 -4 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 3 run setblock -15 200 -4 minecraft:seagrass
execute if score #zs room matches 3 run setblock -15 200 -3 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 3 run setblock -12 200 -3 minecraft:seagrass
execute if score #zs room matches 3 run setblock -11 200 -3 minecraft:seagrass
execute if score #zs room matches 3 run setblock -10 200 -2 minecraft:seagrass
execute if score #zs room matches 3 run setblock -9 200 -4 minecraft:seagrass
execute if score #zs room matches 3 run setblock -5 200 -7 minecraft:seagrass
execute if score #zs room matches 3 run setblock -5 200 -3 minecraft:seagrass
execute if score #zs room matches 3 run setblock -4 200 -2 minecraft:seagrass
execute if score #zs room matches 3 run setblock -3 200 -2 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 3 run setblock 12 200 -7 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 3 run setblock 13 200 -14 minecraft:seagrass
execute if score #zs room matches 3 run setblock 13 200 -11 minecraft:seagrass
execute if score #zs room matches 4 positioned -4 201 -16 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 5 positioned 17 201 -17 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 5 positioned 5 201 -19 run function rlk:room/prop/fo_pipe_z
execute if score #zs room matches 5 positioned 2 203 -3 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -11 201 -15 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -7 201 -13 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned -19 203 -2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 12 201 -6 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 13 201 -6 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 1 201 -7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 4 201 -14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 9 201 -13 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -11 201 -15 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned 8 201 -5 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -15 201 -12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 18 201 -11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -1 201 -11 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -9 201 -14 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 run setblock -17 209 -12 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -16 209 -12 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -16 209 -11 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -11 207 -10 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -10 207 -12 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -9 207 -12 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -9 207 -11 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -2 208 -19 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -1 208 -19 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 0 208 -19 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 1 208 -19 minecraft:short_grass keep
return 6
