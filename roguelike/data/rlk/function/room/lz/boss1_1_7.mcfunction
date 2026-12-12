# 구역 건설 (boss1_1, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -15 200 5 -11 200 8 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -4 200 12 -3 200 14 minecraft:gravel
execute if score #zs room matches 2 run fill -12 200 2 -11 200 5 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 206 16 -20 207 16 minecraft:diorite
execute if score #zs room matches 2 run fill -20 204 5 -20 206 8 minecraft:calcite
execute if score #zs room matches 2 run fill -20 210 3 -20 210 5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 208 9 -1 210 11 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 209 9 -1 210 14 minecraft:prismarine
execute if score #zs room matches 2 run fill -1 209 0 -1 210 5 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 202 12 -1 203 14 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill -1 210 11 -1 210 12 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -19 204 0 -18 205 0 minecraft:calcite
execute if score #zs room matches 2 run fill -3 209 0 -3 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -7 209 0 -6 210 0 minecraft:diorite
execute if score #zs room matches 2 run fill -6 209 0 -3 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -18 202 0 -14 205 0 minecraft:calcite
execute if score #zs room matches 2 run fill -18 208 0 -15 210 0 minecraft:prismarine
execute if score #zs room matches 2 run fill -4 209 19 -4 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -9 205 19 -8 207 19 minecraft:calcite
execute if score #zs room matches 2 run fill -2 210 19 -2 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -4 201 1 -2 201 4 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 6 -18 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 7 -16 201 12 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 9 -15 201 11 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 13 -16 207 13 minecraft:calcite
execute if score #zs room matches 2 run fill -17 208 13 -16 208 13 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 14 -16 207 14 minecraft:diorite
execute if score #zs room matches 2 run fill -17 208 14 -16 208 14 minecraft:podzol
execute if score #zs room matches 2 run fill -19 199 3 -17 199 5 minecraft:clay
execute if score #zs room matches 2 run fill -19 200 3 -17 200 5 minecraft:water
execute if score #zs room matches 2 run fill -17 199 6 -17 199 6 minecraft:clay
execute if score #zs room matches 2 run fill -17 200 6 -17 200 6 minecraft:water
execute if score #zs room matches 2 run fill -19 200 2 -17 200 2 minecraft:sand
execute if score #zs room matches 2 run fill -16 200 6 -16 200 6 minecraft:sand
execute if score #zs room matches 2 run setblock -19 200 4 minecraft:seagrass
execute if score #zs room matches 2 run setblock -18 200 4 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 2 run setblock -17 200 3 minecraft:seagrass
execute if score #zs room matches 2 run setblock -17 200 6 minecraft:seagrass
execute if score #zs room matches 2 positioned -5 201 13 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 2 positioned -19 202 10 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 2 positioned -12 201 15 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -2 201 10 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -2 202 4 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -5 201 18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -8 201 5 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -9 201 8 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -10 201 2 run function rlk:room/prop/fo_flower
return 3
