# 구역 건설 (root4_2, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 -20 39 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -20 38 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -1 38 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -19 38 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -19 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 26 200 -13 28 200 -11 minecraft:calcite
execute if score #zs room matches 2 run fill 20 207 -20 20 207 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 210 -18 20 210 -18 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 209 -16 20 210 -16 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 210 -13 20 210 -11 minecraft:prismarine
execute if score #zs room matches 2 run fill 20 204 -16 20 205 -11 minecraft:calcite
execute if score #zs room matches 2 run fill 39 203 -8 39 203 -3 minecraft:calcite
execute if score #zs room matches 2 run fill 39 210 -7 39 210 -4 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 209 -13 39 210 -12 minecraft:diorite
execute if score #zs room matches 2 run fill 24 210 -20 28 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 31 209 -20 32 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 34 201 -20 38 202 -20 minecraft:diorite
execute if score #zs room matches 2 run fill 28 204 -20 33 206 -20 minecraft:calcite
execute if score #zs room matches 2 run fill 35 209 -20 35 210 -20 minecraft:diorite
execute if score #zs room matches 2 run fill 21 204 -20 24 207 -20 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill 27 209 -1 28 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 35 210 -1 38 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 29 210 -1 32 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -20 38 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -19 38 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 26 201 -5 34 201 -5 minecraft:podzol
execute if score #zs room matches 2 run fill 25 201 -4 26 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 34 201 -4 35 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 27 201 -4 33 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 27 202 -4 33 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 30 201 -17 30 205 -16 minecraft:calcite
execute if score #zs room matches 2 run fill 30 206 -17 30 206 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 29 201 -17 29 205 -16 minecraft:diorite
execute if score #zs room matches 2 run fill 29 206 -17 29 206 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 21 199 -4 24 199 -2 minecraft:clay
execute if score #zs room matches 2 run fill 21 200 -4 24 200 -2 minecraft:water
execute if score #zs room matches 2 run setblock 22 200 -4 minecraft:seagrass
execute if score #zs room matches 2 run setblock 22 200 -2 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 2 run setblock 23 200 -2 minecraft:seagrass
execute if score #zs room matches 2 positioned 31 201 -19 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 2 positioned 24 201 -15 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 28 201 -9 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 36 201 -18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 34 202 -3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 29 201 -13 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 34 202 -4 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 26 202 -2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 28 201 -7 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 36 201 -18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 23 201 -12 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 run setblock 29 207 -17 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 29 207 -16 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 30 207 -17 minecraft:short_grass keep
return 3
