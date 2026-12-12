# 구역 건설 (first3_1, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -18 200 3 -16 200 4 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -20 209 2 -20 210 7 minecraft:prismarine
execute if score #zs room matches 2 run fill -20 210 11 -20 210 13 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 209 0 -20 209 1 minecraft:diorite
execute if score #zs room matches 2 run fill -20 201 0 -20 202 4 minecraft:calcite
execute if score #zs room matches 2 run fill -20 201 10 -20 202 14 minecraft:calcite
execute if score #zs room matches 2 run fill -1 209 5 -1 210 7 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 209 3 -1 210 3 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 209 13 -1 210 15 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 201 0 -18 202 0 minecraft:moss_block
execute if score #zs room matches 2 run fill -16 209 0 -13 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -19 208 0 -19 210 0 minecraft:calcite
execute if score #zs room matches 2 run fill -7 210 0 -5 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -13 209 0 -8 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -13 210 0 -10 210 0 minecraft:diorite
execute if score #zs room matches 2 run fill -12 203 19 -10 205 19 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill -17 204 19 -15 204 19 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill -6 207 19 -5 207 19 minecraft:calcite
execute if score #zs room matches 2 run fill -14 202 19 -10 204 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -5 201 19 -2 203 19 minecraft:diorite
execute if score #zs room matches 2 run fill -17 210 19 -12 210 19 minecraft:calcite
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -17 201 7 -15 201 13 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 8 -18 201 12 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 18 -2 206 18 minecraft:calcite
execute if score #zs room matches 2 run fill -5 207 18 -2 207 18 minecraft:podzol
execute if score #zs room matches 2 run fill -19 199 1 -17 199 6 minecraft:clay
execute if score #zs room matches 2 run fill -19 200 1 -17 200 6 minecraft:water
execute if score #zs room matches 2 run fill -16 199 6 -16 199 6 minecraft:clay
execute if score #zs room matches 2 run fill -16 200 6 -16 200 6 minecraft:water
execute if score #zs room matches 2 run fill -19 199 7 -18 199 7 minecraft:clay
execute if score #zs room matches 2 run fill -19 200 7 -18 200 7 minecraft:water
execute if score #zs room matches 2 run fill -19 199 8 -19 199 16 minecraft:clay
execute if score #zs room matches 2 run fill -19 200 8 -19 200 16 minecraft:water
execute if score #zs room matches 2 run fill -18 199 13 -18 199 16 minecraft:clay
execute if score #zs room matches 2 run fill -18 200 13 -18 200 16 minecraft:water
execute if score #zs room matches 2 run fill -17 199 14 -15 199 16 minecraft:clay
execute if score #zs room matches 2 run fill -17 200 14 -15 200 16 minecraft:water
execute if score #zs room matches 2 run fill -14 199 15 -9 199 16 minecraft:clay
execute if score #zs room matches 2 run fill -14 200 15 -9 200 16 minecraft:water
execute if score #zs room matches 2 run fill -15 200 6 -15 200 6 minecraft:sand
execute if score #zs room matches 2 run setblock -18 200 14 minecraft:seagrass
execute if score #zs room matches 2 run setblock -17 200 1 minecraft:seagrass
execute if score #zs room matches 2 run setblock -16 200 6 minecraft:seagrass
execute if score #zs room matches 2 run setblock -16 200 16 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 2 run setblock -13 200 16 minecraft:seagrass
execute if score #zs room matches 2 run setblock -10 200 16 minecraft:seagrass
execute if score #zs room matches 2 positioned -10 201 8 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -5 201 12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -18 202 9 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -8 201 16 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -10 201 14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -10 201 7 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -5 201 16 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -16 201 18 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -15 202 8 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 run setblock -5 208 18 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -3 208 18 minecraft:short_grass keep
return 3
