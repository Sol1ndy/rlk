# 구역 건설 (levelup0_3, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 -20 59 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 -20 40 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 -20 59 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 -20 58 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 -1 58 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 -19 58 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 41 209 -19 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 45 200 -4 49 200 -2 minecraft:gravel
execute if score #zs room matches 2 run fill 50 200 -7 53 200 -5 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 40 210 -13 40 210 -13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 209 -18 40 210 -15 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 205 -10 40 207 -5 minecraft:moss_block
execute if score #zs room matches 2 run fill 40 204 -11 40 206 -6 minecraft:calcite
execute if score #zs room matches 2 run fill 40 210 -9 40 210 -9 minecraft:moss_block
execute if score #zs room matches 2 run fill 59 206 -15 59 206 -12 minecraft:diorite
execute if score #zs room matches 2 run fill 59 205 -18 59 206 -18 minecraft:prismarine
execute if score #zs room matches 2 run fill 59 206 -8 59 208 -3 minecraft:diorite
execute if score #zs room matches 2 run fill 59 209 -10 59 210 -6 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 41 210 -20 45 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 210 -20 42 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 53 210 -20 56 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 53 208 -1 58 209 -1 minecraft:calcite
execute if score #zs room matches 2 run fill 47 202 -1 51 204 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 45 201 -1 48 202 -1 minecraft:diorite
execute if score #zs room matches 2 run fill 49 201 -1 50 203 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 49 209 -1 52 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 53 203 -1 53 203 -1 minecraft:calcite
execute if score #zs room matches 2 run fill 40 210 -20 40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -20 58 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -19 58 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 56 201 -19 58 201 -18 minecraft:podzol
execute if score #zs room matches 2 run fill 54 201 -18 55 201 -18 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 -17 56 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 52 201 -15 54 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 -14 55 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill 56 201 -7 56 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill 57 201 -6 58 201 -6 minecraft:podzol
execute if score #zs room matches 2 run fill 57 201 -17 58 201 -14 minecraft:dirt
execute if score #zs room matches 2 run fill 57 202 -17 58 202 -14 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 -16 56 201 -15 minecraft:dirt
execute if score #zs room matches 2 run fill 55 202 -16 56 202 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 56 201 -14 56 201 -8 minecraft:dirt
execute if score #zs room matches 2 run fill 56 202 -14 56 202 -8 minecraft:podzol
execute if score #zs room matches 2 run fill 57 201 -8 58 201 -7 minecraft:dirt
execute if score #zs room matches 2 run fill 57 202 -8 58 202 -7 minecraft:podzol
execute if score #zs room matches 2 run fill 57 201 -13 58 202 -9 minecraft:dirt
execute if score #zs room matches 2 run fill 57 203 -13 58 203 -9 minecraft:podzol
execute if score #zs room matches 2 run fill 53 201 -17 54 207 -16 minecraft:calcite
execute if score #zs room matches 2 run fill 53 208 -17 54 208 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 56 199 -5 58 199 -2 minecraft:clay
execute if score #zs room matches 2 run fill 56 200 -5 58 200 -2 minecraft:water
execute if score #zs room matches 2 run fill 56 200 -6 56 200 -6 minecraft:sand
execute if score #zs room matches 2 positioned 46 201 -17 run function rlk:room/prop/fo_rock
execute if score #zs room matches 2 positioned 55 202 -11 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 2 positioned 58 203 -14 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 2 positioned 51 201 -9 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 57 202 -6 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 46 201 -3 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 41 201 -9 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 52 201 -5 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 49 201 -13 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 49 201 -13 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 54 201 -2 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 run setblock 53 209 -16 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 54 209 -17 minecraft:birch_leaves[persistent=true] keep
return 3
