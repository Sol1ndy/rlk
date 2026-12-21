# 구역 건설 (normal16_2, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 20 19 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 20 18 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 39 18 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 21 18 208 38 minecraft:air
execute if score #zs room matches 2 run fill 1 209 21 18 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 7 200 26 11 200 29 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 0 210 24 0 210 25 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 208 20 0 210 25 minecraft:calcite
execute if score #zs room matches 2 run fill 0 207 26 0 209 31 minecraft:prismarine
execute if score #zs room matches 2 run fill 0 201 37 0 204 38 minecraft:calcite
execute if score #zs room matches 2 run fill 19 202 23 19 205 28 minecraft:diorite
execute if score #zs room matches 2 run fill 19 210 23 19 210 28 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 210 20 19 210 20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 210 33 19 210 33 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 209 28 19 210 33 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 209 21 19 210 21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 14 210 20 14 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 1 205 20 6 207 20 minecraft:diorite
execute if score #zs room matches 2 run fill 6 210 20 9 210 20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 4 209 20 4 210 20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 6 209 20 9 210 20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 4 210 39 9 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 7 209 39 9 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 13 209 39 18 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 20 18 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 39 18 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 21 18 210 38 minecraft:air
execute if score #zs room matches 2 run fill 3 201 21 3 201 24 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 24 2 201 24 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 25 1 201 25 minecraft:podzol
execute if score #zs room matches 2 run fill 9 201 35 13 201 35 minecraft:podzol
execute if score #zs room matches 2 run fill 9 201 36 9 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 14 201 36 17 201 36 minecraft:podzol
execute if score #zs room matches 2 run fill 10 201 37 10 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 37 17 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 21 2 201 23 minecraft:dirt
execute if score #zs room matches 2 run fill 1 202 21 2 202 23 minecraft:podzol
execute if score #zs room matches 2 run fill 10 201 36 13 201 36 minecraft:dirt
execute if score #zs room matches 2 run fill 10 202 36 13 202 36 minecraft:podzol
execute if score #zs room matches 2 run fill 11 201 37 15 201 38 minecraft:dirt
execute if score #zs room matches 2 run fill 11 202 37 15 202 38 minecraft:podzol
execute if score #zs room matches 2 run fill 0 186 30 4 199 39 minecraft:stone
execute if score #zs room matches 3 run fill 1 186 31 3 186 38 minecraft:clay
execute if score #zs room matches 3 run fill 1 187 31 3 188 38 minecraft:water
execute if score #zs room matches 3 run fill 1 189 31 3 201 38 minecraft:air
execute if score #zs room matches 3 run fill 6 199 35 8 199 38 minecraft:clay
execute if score #zs room matches 3 run fill 6 200 35 8 200 38 minecraft:water
execute if score #zs room matches 3 positioned 1 201 30 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 3 positioned 15 202 36 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 3 positioned 1 201 34 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned 12 201 22 run function rlk:room/prop/fo_flower
execute if score #zs room matches 3 positioned 16 201 23 run function rlk:room/prop/fo_white
execute if score #zs room matches 3 positioned 18 201 24 run function rlk:room/prop/fo_flower
execute if score #zs room matches 3 positioned 8 201 28 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned 15 202 36 run function rlk:room/prop/fo_white
execute if score #zs room matches 3 positioned 15 201 28 run function rlk:room/prop/fo_flower
return 4
