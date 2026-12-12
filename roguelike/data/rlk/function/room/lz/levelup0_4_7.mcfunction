# 구역 건설 (levelup0_4, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 0 39 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 0 38 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 19 38 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 1 38 208 18 minecraft:air
execute if score #zs room matches 2 run fill 21 209 1 38 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 31 200 9 33 200 10 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 26 200 9 30 200 12 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 20 201 6 20 204 6 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 207 8 20 207 11 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 210 13 20 210 18 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 201 16 20 201 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 204 11 20 206 13 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill 20 207 1 20 209 3 minecraft:calcite
execute if score #zs room matches 2 run fill 39 210 0 39 210 1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 210 8 39 210 10 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill 39 207 13 39 210 16 minecraft:diorite
execute if score #zs room matches 2 run fill 20 203 0 23 205 0 minecraft:calcite
execute if score #zs room matches 2 run fill 21 210 0 21 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 27 209 0 27 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 33 210 0 36 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 25 207 0 30 207 0 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill 23 201 0 28 203 0 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill 25 210 19 27 210 19 minecraft:prismarine
execute if score #zs room matches 2 run fill 33 203 19 37 205 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 34 208 19 37 210 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 28 201 19 28 203 19 minecraft:prismarine
execute if score #zs room matches 2 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 0 38 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 19 38 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 1 38 210 18 minecraft:air
execute if score #zs room matches 2 run fill 21 201 5 22 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill 22 201 6 22 201 6 minecraft:podzol
execute if score #zs room matches 2 run fill 23 201 7 24 201 7 minecraft:podzol
execute if score #zs room matches 2 run fill 25 201 8 25 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 8 38 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill 24 201 14 24 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill 23 201 15 23 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill 31 201 15 34 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill 32 201 16 34 201 16 minecraft:podzol
execute if score #zs room matches 2 run fill 33 201 17 34 201 17 minecraft:podzol
execute if score #zs room matches 2 run fill 34 201 18 34 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill 21 201 6 21 201 7 minecraft:dirt
execute if score #zs room matches 2 run fill 21 202 6 21 202 7 minecraft:podzol
execute if score #zs room matches 2 run fill 22 201 7 22 201 7 minecraft:dirt
execute if score #zs room matches 2 run fill 22 202 7 22 202 7 minecraft:podzol
execute if score #zs room matches 2 run fill 23 201 8 24 201 8 minecraft:dirt
execute if score #zs room matches 2 run fill 23 202 8 24 202 8 minecraft:podzol
execute if score #zs room matches 2 run fill 24 201 9 24 201 13 minecraft:dirt
execute if score #zs room matches 2 run fill 24 202 9 24 202 13 minecraft:podzol
execute if score #zs room matches 2 run fill 23 201 13 23 201 14 minecraft:dirt
execute if score #zs room matches 2 run fill 23 202 13 23 202 14 minecraft:podzol
execute if score #zs room matches 2 run fill 21 201 8 22 202 12 minecraft:dirt
execute if score #zs room matches 2 run fill 21 203 8 22 203 12 minecraft:podzol
execute if score #zs room matches 2 run fill 23 201 9 23 202 12 minecraft:dirt
execute if score #zs room matches 2 run fill 23 203 9 23 203 12 minecraft:podzol
execute if score #zs room matches 2 run fill 21 201 13 22 207 16 minecraft:calcite
execute if score #zs room matches 2 run fill 21 208 13 22 208 16 minecraft:podzol
execute if score #zs room matches 2 run fill 26 199 15 30 199 18 minecraft:clay
execute if score #zs room matches 2 run fill 26 200 15 30 200 18 minecraft:water
execute if score #zs room matches 2 run fill 31 199 16 31 199 18 minecraft:clay
execute if score #zs room matches 2 run fill 31 200 16 31 200 18 minecraft:water
execute if score #zs room matches 2 run fill 32 199 17 32 199 18 minecraft:clay
execute if score #zs room matches 2 run fill 32 200 17 32 200 18 minecraft:water
execute if score #zs room matches 2 run fill 25 200 15 25 200 18 minecraft:sand
execute if score #zs room matches 2 run fill 33 200 18 33 200 18 minecraft:sand
execute if score #zs room matches 2 run setblock 27 200 16 minecraft:seagrass
execute if score #zs room matches 2 positioned 37 202 17 run function rlk:room/prop/fo_rock
execute if score #zs room matches 2 positioned 25 201 5 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 2 positioned 34 202 16 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 2 positioned 21 201 3 run function rlk:room/prop/fo_rock
execute if score #zs room matches 2 positioned 35 202 10 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 2 positioned 36 201 7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 25 201 7 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 24 202 7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 29 201 8 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 26 201 7 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 25 201 15 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 22 201 17 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 32 201 3 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 30 201 2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 23 204 9 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 run setblock 21 209 14 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 21 209 15 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 21 209 16 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 22 209 13 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 22 209 16 minecraft:short_grass keep
return 3
