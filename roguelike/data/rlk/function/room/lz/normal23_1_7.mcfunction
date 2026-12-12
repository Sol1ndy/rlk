# 구역 건설 (normal23_1, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -11 200 9 -7 200 12 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -14 200 15 -11 200 17 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -17 200 15 -15 200 18 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -20 207 1 -20 208 1 minecraft:prismarine
execute if score #zs room matches 2 run fill -20 202 8 -20 202 10 minecraft:calcite
execute if score #zs room matches 2 run fill -20 209 15 -20 210 17 minecraft:diorite
execute if score #zs room matches 2 run fill -1 210 3 -1 210 4 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 208 3 -1 210 5 minecraft:prismarine
execute if score #zs room matches 2 run fill -1 210 4 -1 210 6 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 209 13 -1 210 14 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill -1 209 1 -1 210 3 minecraft:calcite
execute if score #zs room matches 2 run fill -1 209 11 -1 210 15 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -5 210 0 -5 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -9 207 0 -8 209 0 minecraft:diorite
execute if score #zs room matches 2 run fill -11 207 0 -11 210 0 minecraft:calcite
execute if score #zs room matches 2 run fill -20 204 0 -17 206 0 minecraft:calcite
execute if score #zs room matches 2 run fill -12 209 0 -11 210 0 minecraft:moss_block
execute if score #zs room matches 2 run fill -18 209 0 -15 210 0 minecraft:moss_block
execute if score #zs room matches 2 run fill -7 202 19 -6 202 19 minecraft:calcite
execute if score #zs room matches 2 run fill -20 204 19 -19 206 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -10 207 19 -8 207 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -10 206 19 -9 206 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -10 201 19 -10 204 19 minecraft:diorite
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -4 201 1 -2 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 8 -19 205 10 minecraft:calcite
execute if score #zs room matches 2 run fill -19 206 8 -19 206 10 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 10 -17 205 10 minecraft:calcite
execute if score #zs room matches 2 run fill -18 206 10 -17 206 10 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 8 -17 205 9 minecraft:diorite
execute if score #zs room matches 2 run fill -18 206 8 -17 206 9 minecraft:podzol
execute if score #zs room matches 2 run fill -16 199 13 -15 199 18 minecraft:clay
execute if score #zs room matches 2 run fill -16 200 13 -15 200 18 minecraft:water
execute if score #zs room matches 2 run fill -17 199 14 -17 199 18 minecraft:clay
execute if score #zs room matches 2 run fill -17 200 14 -17 200 18 minecraft:water
execute if score #zs room matches 2 run fill -14 199 15 -7 199 18 minecraft:clay
execute if score #zs room matches 2 run fill -14 200 15 -7 200 18 minecraft:water
execute if score #zs room matches 2 run fill -6 199 16 -2 199 18 minecraft:clay
execute if score #zs room matches 2 run fill -6 200 16 -2 200 18 minecraft:water
execute if score #zs room matches 2 run fill -17 200 12 -15 200 12 minecraft:sand
execute if score #zs room matches 2 run fill -18 200 13 -17 200 13 minecraft:sand
execute if score #zs room matches 2 run fill -18 200 14 -18 200 18 minecraft:sand
execute if score #zs room matches 2 run setblock -16 200 15 minecraft:seagrass
execute if score #zs room matches 2 run setblock -15 200 14 minecraft:seagrass
execute if score #zs room matches 2 run setblock -13 200 18 minecraft:seagrass
execute if score #zs room matches 2 run setblock -12 200 16 minecraft:seagrass
execute if score #zs room matches 2 run setblock -10 200 15 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 2 run setblock -10 200 17 minecraft:seagrass
execute if score #zs room matches 2 run setblock -9 200 18 minecraft:seagrass
execute if score #zs room matches 2 run setblock -8 200 17 minecraft:seagrass
execute if score #zs room matches 2 run setblock -7 200 17 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 2 run setblock -5 200 17 minecraft:seagrass
execute if score #zs room matches 2 run setblock -4 200 17 minecraft:seagrass
execute if score #zs room matches 2 positioned -19 201 3 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 2 positioned -16 201 9 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -9 201 14 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -19 201 15 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -8 201 4 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -14 201 10 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -12 201 6 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -4 202 3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 run setblock -19 207 10 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -18 207 8 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -17 207 8 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -17 207 9 minecraft:birch_leaves[persistent=true] keep
return 3
