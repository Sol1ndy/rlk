# 구역 건설 (normal2_5, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 -20 39 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -20 38 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -1 38 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -19 38 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -19 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 28 200 -8 30 200 -5 minecraft:moss_block
execute if score #zs room matches 2 run fill 25 200 -18 26 200 -17 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 36 200 -12 38 200 -10 minecraft:moss_block
execute if score #zs room matches 2 run fill 23 200 -17 24 200 -15 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 209 -13 20 210 -12 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 210 -6 20 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 207 -20 20 207 -17 minecraft:calcite
execute if score #zs room matches 2 run fill 20 203 -20 20 203 -16 minecraft:diorite
execute if score #zs room matches 2 run fill 39 209 -7 39 210 -3 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 209 -4 39 210 -2 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 210 -19 39 210 -17 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 210 -12 39 210 -7 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 201 -14 39 203 -12 minecraft:moss_block
execute if score #zs room matches 2 run fill 29 204 -20 31 205 -20 minecraft:prismarine
execute if score #zs room matches 2 run fill 30 210 -20 33 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 33 209 -20 34 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 23 202 -20 27 204 -20 minecraft:diorite
execute if score #zs room matches 2 run fill 20 201 -20 24 203 -20 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill 27 210 -1 32 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 25 202 -1 30 203 -1 minecraft:calcite
execute if score #zs room matches 2 run fill 22 205 -1 24 207 -1 minecraft:prismarine
execute if score #zs room matches 2 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -20 38 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -19 38 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 30 201 -19 32 201 -19 minecraft:podzol
execute if score #zs room matches 2 run fill 34 201 -19 36 201 -19 minecraft:podzol
execute if score #zs room matches 2 run fill 29 201 -18 30 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 36 201 -18 37 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 29 201 -16 29 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 37 201 -16 37 201 -14 minecraft:podzol
execute if score #zs room matches 2 run fill 30 201 -15 34 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 36 201 -15 36 201 -14 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 -14 35 201 -14 minecraft:podzol
execute if score #zs room matches 2 run fill 38 201 -8 38 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 -6 37 201 -6 minecraft:podzol
execute if score #zs room matches 2 run fill 31 201 -5 34 201 -5 minecraft:podzol
execute if score #zs room matches 2 run fill 31 201 -4 32 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 33 201 -19 33 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill 33 202 -19 33 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 31 201 -18 32 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill 31 202 -18 32 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 34 201 -18 35 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill 34 202 -18 35 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 30 201 -16 30 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill 30 202 -16 30 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 36 201 -16 36 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill 36 202 -16 36 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 -15 35 201 -15 minecraft:dirt
execute if score #zs room matches 2 run fill 35 202 -15 35 202 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 38 201 -6 38 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 38 202 -6 38 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 -5 37 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 35 202 -5 37 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 33 201 -4 34 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 33 202 -4 34 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 28 201 -2 29 207 -2 minecraft:calcite
execute if score #zs room matches 2 run fill 28 208 -2 29 208 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 30 201 -2 30 207 -2 minecraft:diorite
execute if score #zs room matches 2 run fill 30 208 -2 30 208 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 27 199 -19 28 199 -15 minecraft:clay
execute if score #zs room matches 2 run fill 27 200 -19 28 200 -15 minecraft:water
execute if score #zs room matches 2 run fill 26 200 -19 26 200 -15 minecraft:sand
execute if score #zs room matches 2 run fill 29 200 -19 29 200 -19 minecraft:sand
execute if score #zs room matches 2 run setblock 27 200 -15 minecraft:seagrass
execute if score #zs room matches 2 run setblock 28 200 -19 minecraft:seagrass
execute if score #zs room matches 2 run setblock 28 200 -16 minecraft:seagrass
execute if score #zs room matches 2 positioned 38 201 -12 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 2 positioned 32 203 -17 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 36 203 -4 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 37 201 -19 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 27 201 -12 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 33 203 -3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 24 201 -8 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 32 203 -18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 26 201 -8 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 37 201 -8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 30 201 -9 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 run setblock 29 209 -2 minecraft:short_grass keep
return 3
