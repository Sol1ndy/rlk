# 구역 건설 (levelup4_4, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 20 59 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 20 40 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 20 59 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 20 58 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 39 58 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 21 58 208 38 minecraft:air
execute if score #zs room matches 2 run fill 41 209 21 58 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 53 200 30 56 200 31 minecraft:moss_block
execute if score #zs room matches 2 run fill 40 209 25 40 210 27 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 210 34 40 210 35 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 210 29 40 210 31 minecraft:calcite
execute if score #zs room matches 2 run fill 40 201 27 40 202 30 minecraft:prismarine
execute if score #zs room matches 2 run fill 59 210 27 59 210 30 minecraft:calcite
execute if score #zs room matches 2 run fill 59 206 20 59 209 23 minecraft:moss_block
execute if score #zs room matches 2 run fill 59 210 31 59 210 35 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 50 209 20 51 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 47 201 20 47 201 20 minecraft:calcite
execute if score #zs room matches 2 run fill 50 210 20 55 210 20 minecraft:calcite
execute if score #zs room matches 2 run fill 54 209 39 56 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 41 206 39 46 208 39 minecraft:moss_block
execute if score #zs room matches 2 run fill 40 205 39 41 207 39 minecraft:moss_block
execute if score #zs room matches 2 run fill 47 210 39 47 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 50 207 39 51 207 39 minecraft:prismarine
execute if score #zs room matches 2 run fill 40 210 20 40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 20 58 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 39 58 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 21 58 210 38 minecraft:air
execute if score #zs room matches 2 run fill 50 201 21 58 201 22 minecraft:podzol
execute if score #zs room matches 2 run fill 49 201 22 49 201 24 minecraft:podzol
execute if score #zs room matches 2 run fill 50 201 23 50 201 25 minecraft:podzol
execute if score #zs room matches 2 run fill 53 201 23 58 201 25 minecraft:podzol
execute if score #zs room matches 2 run fill 51 201 25 52 201 25 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 26 58 201 26 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 27 57 201 27 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 28 55 201 28 minecraft:podzol
execute if score #zs room matches 2 run fill 51 201 23 52 206 24 minecraft:calcite
execute if score #zs room matches 2 run fill 51 207 23 52 207 24 minecraft:podzol
execute if score #zs room matches 2 run fill 45 199 21 48 199 23 minecraft:clay
execute if score #zs room matches 2 run fill 45 200 21 48 200 23 minecraft:water
execute if score #zs room matches 2 run fill 46 199 24 48 199 24 minecraft:clay
execute if score #zs room matches 2 run fill 46 200 24 48 200 24 minecraft:water
execute if score #zs room matches 2 run fill 55 199 31 56 199 33 minecraft:clay
execute if score #zs room matches 2 run fill 55 200 31 56 200 33 minecraft:water
execute if score #zs room matches 2 run fill 44 200 21 44 200 23 minecraft:sand
execute if score #zs room matches 2 run fill 49 200 21 49 200 21 minecraft:sand
execute if score #zs room matches 2 run fill 46 200 25 49 200 25 minecraft:sand
execute if score #zs room matches 2 run fill 57 200 30 57 200 32 minecraft:sand
execute if score #zs room matches 2 run fill 57 200 34 57 200 34 minecraft:sand
execute if score #zs room matches 2 run setblock 47 200 23 minecraft:seagrass
execute if score #zs room matches 2 run setblock 48 200 21 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 2 run setblock 56 200 33 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 2 positioned 55 202 24 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 2 positioned 51 201 35 run function rlk:room/prop/fo_rock
execute if score #zs room matches 2 positioned 58 202 24 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 2 positioned 45 201 36 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 2 positioned 41 201 23 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 2 positioned 42 201 28 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 55 201 29 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 41 201 30 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 42 201 22 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 54 201 29 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 44 201 24 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 45 201 25 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 57 202 22 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 run setblock 52 208 23 minecraft:short_grass keep
return 3
