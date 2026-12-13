# 구역 건설 (normal18_1, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 11 200 -10 12 200 -7 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 13 200 -6 14 200 -3 minecraft:calcite
execute if score #zs room matches 2 run fill 0 209 -6 0 209 -4 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 206 -8 0 208 -3 minecraft:calcite
execute if score #zs room matches 2 run fill 0 210 -16 0 210 -13 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -16 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 209 -16 0 210 -16 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 210 -13 19 210 -8 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 210 -9 19 210 -9 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 209 -8 19 209 -6 minecraft:calcite
execute if score #zs room matches 2 run fill 15 209 -20 16 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 9 206 -20 14 207 -20 minecraft:diorite
execute if score #zs room matches 2 run fill 2 209 -20 5 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 8 201 -20 13 201 -20 minecraft:diorite
execute if score #zs room matches 2 run fill 7 210 -1 9 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 9 205 -1 11 208 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 6 210 -1 8 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 3 201 -19 3 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 11 201 -19 11 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 -17 5 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -16 6 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 10 201 -16 10 201 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -15 9 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 -19 4 201 -18 minecraft:dirt
execute if score #zs room matches 2 run fill 4 202 -19 4 202 -18 minecraft:podzol
execute if score #zs room matches 2 run fill 10 201 -19 10 201 -17 minecraft:dirt
execute if score #zs room matches 2 run fill 10 202 -19 10 202 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -18 5 201 -18 minecraft:dirt
execute if score #zs room matches 2 run fill 5 202 -18 5 202 -18 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -17 6 201 -17 minecraft:dirt
execute if score #zs room matches 2 run fill 6 202 -17 6 202 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 9 201 -17 9 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill 9 202 -17 9 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -16 8 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill 7 202 -16 8 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -19 9 202 -19 minecraft:dirt
execute if score #zs room matches 2 run fill 5 203 -19 9 203 -19 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -18 9 202 -18 minecraft:dirt
execute if score #zs room matches 2 run fill 6 203 -18 9 203 -18 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -17 8 202 -17 minecraft:dirt
execute if score #zs room matches 2 run fill 7 203 -17 8 203 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 12 199 -17 14 199 -17 minecraft:clay
execute if score #zs room matches 2 run fill 12 200 -17 14 200 -17 minecraft:water
execute if score #zs room matches 2 run fill 11 199 -16 13 199 -15 minecraft:clay
execute if score #zs room matches 2 run fill 11 200 -16 13 200 -15 minecraft:water
execute if score #zs room matches 2 run fill 12 200 -18 12 200 -18 minecraft:sand
execute if score #zs room matches 2 run fill 15 200 -17 15 200 -17 minecraft:sand
execute if score #zs room matches 2 run fill 10 200 -15 10 200 -15 minecraft:sand
execute if score #zs room matches 2 positioned 16 201 -19 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 2 positioned 1 201 -17 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 2 positioned 12 201 -10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 7 201 -14 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 17 201 -2 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 2 201 -14 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 18 201 -12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 15 201 -3 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 16 201 -14 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 2 201 -6 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 3 201 -5 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 2 201 -3 run function rlk:room/prop/fo_flower
return 3
