# 구역 건설 (normal27_1, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 8 200 -12 9 200 -10 minecraft:calcite
execute if score #zs room matches 2 run fill 15 200 -14 18 200 -13 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 204 -16 0 207 -11 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 206 -16 0 209 -12 minecraft:calcite
execute if score #zs room matches 2 run fill 0 210 -17 0 210 -15 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 209 -7 19 210 -5 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 209 -16 19 210 -13 minecraft:diorite
execute if score #zs room matches 2 run fill 19 204 -16 19 204 -11 minecraft:calcite
execute if score #zs room matches 2 run fill 19 208 -20 19 208 -20 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill 8 209 -20 13 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 7 203 -20 8 205 -20 minecraft:calcite
execute if score #zs room matches 2 run fill 5 204 -1 8 206 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 2 205 -1 2 205 -1 minecraft:calcite
execute if score #zs room matches 2 run fill 1 208 -1 3 208 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 5 204 -1 8 204 -1 minecraft:calcite
execute if score #zs room matches 2 run fill 5 208 -1 6 210 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 6 210 -1 7 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 201 -10 5 201 -10 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -9 1 201 -9 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -9 5 201 -6 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -5 9 201 -5 minecraft:podzol
execute if score #zs room matches 2 run fill 9 201 -4 9 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 8 201 -2 8 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 -9 4 201 -8 minecraft:dirt
execute if score #zs room matches 2 run fill 2 202 -9 4 202 -8 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -8 1 201 -6 minecraft:dirt
execute if score #zs room matches 2 run fill 1 202 -8 1 202 -6 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 -7 4 201 -6 minecraft:dirt
execute if score #zs room matches 2 run fill 4 202 -7 4 202 -6 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -5 5 201 -5 minecraft:dirt
execute if score #zs room matches 2 run fill 5 202 -5 5 202 -5 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -4 1 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 1 202 -4 1 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -4 8 201 -4 minecraft:dirt
execute if score #zs room matches 2 run fill 6 202 -4 8 202 -4 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -3 8 201 -3 minecraft:dirt
execute if score #zs room matches 2 run fill 7 202 -3 8 202 -3 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 -2 3 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 2 202 -2 3 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -2 7 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 5 202 -2 7 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 -7 3 202 -3 minecraft:dirt
execute if score #zs room matches 2 run fill 2 203 -7 3 203 -3 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -5 1 202 -5 minecraft:dirt
execute if score #zs room matches 2 run fill 1 203 -5 1 203 -5 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 -5 4 202 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 4 203 -5 4 203 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -4 5 202 -3 minecraft:dirt
execute if score #zs room matches 2 run fill 5 203 -4 5 203 -3 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -3 6 202 -3 minecraft:dirt
execute if score #zs room matches 2 run fill 6 203 -3 6 203 -3 minecraft:podzol
execute if score #zs room matches 2 run fill 14 199 -15 18 199 -15 minecraft:clay
execute if score #zs room matches 2 run fill 14 200 -15 18 200 -15 minecraft:water
execute if score #zs room matches 2 run fill 15 199 -14 18 199 -6 minecraft:clay
execute if score #zs room matches 2 run fill 15 200 -14 18 200 -6 minecraft:water
execute if score #zs room matches 2 run fill 13 200 -15 13 200 -15 minecraft:sand
execute if score #zs room matches 2 run fill 14 200 -5 18 200 -5 minecraft:sand
execute if score #zs room matches 2 run setblock 14 200 -15 minecraft:seagrass
execute if score #zs room matches 2 run setblock 15 200 -14 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 2 run setblock 15 200 -9 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 2 run setblock 15 200 -8 minecraft:seagrass
execute if score #zs room matches 2 run setblock 16 200 -12 minecraft:seagrass
execute if score #zs room matches 2 run setblock 17 200 -12 minecraft:seagrass
execute if score #zs room matches 2 run setblock 17 200 -10 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 2 run setblock 17 200 -6 minecraft:seagrass
execute if score #zs room matches 2 positioned 5 202 -10 run function rlk:room/prop/fo_pipe_z
execute if score #zs room matches 2 positioned 6 201 -15 run function rlk:room/prop/fo_crates
execute if score #zs room matches 2 positioned 8 202 -2 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 6 201 -10 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 18 201 -3 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 9 201 -17 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 10 201 -17 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 5 201 -19 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 5 202 -10 run function rlk:room/prop/fo_flower
return 3
