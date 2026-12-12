# 구역 건설 (levelup1_2, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 0 39 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 0 38 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 19 38 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 1 38 208 18 minecraft:air
execute if score #zs room matches 2 run fill 21 209 1 38 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 22 200 16 26 200 18 minecraft:calcite
execute if score #zs room matches 2 run fill 31 200 1 34 200 2 minecraft:calcite
execute if score #zs room matches 2 run fill 20 209 6 20 210 9 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 210 1 20 210 6 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 202 7 20 203 12 minecraft:calcite
execute if score #zs room matches 2 run fill 20 201 16 20 204 19 minecraft:diorite
execute if score #zs room matches 2 run fill 39 203 13 39 203 17 minecraft:diorite
execute if score #zs room matches 2 run fill 39 209 4 39 209 6 minecraft:calcite
execute if score #zs room matches 2 run fill 36 203 0 37 205 0 minecraft:calcite
execute if score #zs room matches 2 run fill 23 209 0 26 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 24 209 0 26 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 24 207 19 28 207 19 minecraft:diorite
execute if score #zs room matches 2 run fill 28 201 19 33 202 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 22 209 19 22 210 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 29 205 19 31 208 19 minecraft:diorite
execute if score #zs room matches 2 run fill 25 204 19 25 207 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 22 209 19 22 210 19 minecraft:diorite
execute if score #zs room matches 2 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 0 38 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 19 38 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 1 38 210 18 minecraft:air
execute if score #zs room matches 2 run fill 35 201 6 38 201 6 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 7 35 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill 37 201 7 38 201 7 minecraft:podzol
execute if score #zs room matches 2 run fill 37 201 13 38 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill 36 201 14 36 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill 36 201 7 36 201 13 minecraft:dirt
execute if score #zs room matches 2 run fill 36 202 7 36 202 13 minecraft:podzol
execute if score #zs room matches 2 run fill 37 201 8 38 201 12 minecraft:dirt
execute if score #zs room matches 2 run fill 37 202 8 38 202 12 minecraft:podzol
execute if score #zs room matches 2 run fill 36 199 1 38 199 5 minecraft:clay
execute if score #zs room matches 2 run fill 36 200 1 38 200 5 minecraft:water
execute if score #zs room matches 2 run setblock 36 200 1 minecraft:seagrass
execute if score #zs room matches 2 run setblock 37 200 5 minecraft:seagrass
execute if score #zs room matches 2 run setblock 38 200 1 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 2 positioned 36 201 15 run function rlk:room/prop/fo_ruin_z
execute if score #zs room matches 2 positioned 36 203 8 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 2 positioned 23 201 18 run function rlk:room/prop/fo_pipe_x
execute if score #zs room matches 2 positioned 32 201 17 run function rlk:room/prop/fo_rock
execute if score #zs room matches 2 positioned 33 201 11 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 34 201 7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 25 201 9 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 27 201 7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 22 201 11 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 31 201 8 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 30 201 14 run function rlk:room/prop/fo_flower
return 3
