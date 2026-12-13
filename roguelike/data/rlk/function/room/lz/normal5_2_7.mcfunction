# 구역 건설 (normal5_2, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 1 200 -14 2 200 -11 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 10 200 -9 13 200 -8 minecraft:moss_block
execute if score #zs room matches 2 run fill 8 200 -15 11 200 -12 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 0 210 -16 0 210 -15 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 209 -8 0 210 -6 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 -9 0 210 -9 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 -9 0 210 -4 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 -17 0 210 -12 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 210 -17 0 210 -15 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 203 -16 19 203 -13 minecraft:diorite
execute if score #zs room matches 2 run fill 19 202 -14 19 202 -11 minecraft:diorite
execute if score #zs room matches 2 run fill 19 203 -17 19 206 -12 minecraft:diorite
execute if score #zs room matches 2 run fill 19 210 -14 19 210 -9 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 205 -18 19 208 -13 minecraft:diorite
execute if score #zs room matches 2 run fill 0 209 -20 4 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 7 210 -20 9 210 -20 minecraft:diorite
execute if score #zs room matches 2 run fill 5 209 -20 7 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 1 209 -20 5 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 1 201 -20 6 201 -20 minecraft:prismarine
execute if score #zs room matches 2 run fill 3 201 -1 4 204 -1 minecraft:diorite
execute if score #zs room matches 2 run fill 1 209 -1 6 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 10 210 -1 10 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 16 201 -19 16 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 -14 15 201 -10 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 -11 18 201 -10 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 -19 18 201 -12 minecraft:dirt
execute if score #zs room matches 2 run fill 17 202 -19 18 202 -12 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 -14 16 201 -12 minecraft:dirt
execute if score #zs room matches 2 run fill 16 202 -14 16 202 -12 minecraft:podzol
execute if score #zs room matches 2 positioned 18 201 -7 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 2 positioned 15 201 -8 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 2 positioned 18 203 -13 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 2 positioned 16 201 -4 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 18 203 -14 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 5 201 -15 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 16 202 -17 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 12 201 -17 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 9 201 -15 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 5 201 -12 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 8 201 -10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 16 202 -16 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 6 201 -11 run function rlk:room/prop/p_grass
return 3
