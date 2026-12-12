# 구역 건설 (levelup11_6, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 0 59 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 0 40 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 0 59 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 0 58 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 19 58 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 1 58 208 18 minecraft:air
execute if score #zs room matches 2 run fill 41 209 1 58 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 55 200 14 58 200 17 minecraft:moss_block
execute if score #zs room matches 2 run fill 40 210 4 40 210 5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 209 2 40 210 7 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 209 8 40 210 8 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 210 2 40 210 2 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 203 4 59 204 5 minecraft:diorite
execute if score #zs room matches 2 run fill 59 206 4 59 209 7 minecraft:diorite
execute if score #zs room matches 2 run fill 59 204 16 59 204 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 59 209 9 59 210 14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 209 16 59 210 18 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 208 1 59 208 1 minecraft:moss_block
execute if score #zs room matches 2 run fill 51 209 0 51 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 42 204 0 47 205 0 minecraft:diorite
execute if score #zs room matches 2 run fill 51 210 0 54 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 41 204 19 44 206 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 47 209 19 49 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 44 210 19 49 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 210 0 40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 0 58 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 19 58 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 1 58 210 18 minecraft:air
execute if score #zs room matches 2 run fill 45 201 1 45 201 1 minecraft:podzol
execute if score #zs room matches 2 run fill 51 201 1 51 201 1 minecraft:podzol
execute if score #zs room matches 2 run fill 44 201 2 44 201 4 minecraft:podzol
execute if score #zs room matches 2 run fill 52 201 2 52 201 4 minecraft:podzol
execute if score #zs room matches 2 run fill 45 201 5 51 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill 46 201 1 47 201 1 minecraft:dirt
execute if score #zs room matches 2 run fill 46 202 1 47 202 1 minecraft:podzol
execute if score #zs room matches 2 run fill 49 201 1 50 201 1 minecraft:dirt
execute if score #zs room matches 2 run fill 49 202 1 50 202 1 minecraft:podzol
execute if score #zs room matches 2 run fill 45 201 2 46 201 2 minecraft:dirt
execute if score #zs room matches 2 run fill 45 202 2 46 202 2 minecraft:podzol
execute if score #zs room matches 2 run fill 50 201 2 51 201 2 minecraft:dirt
execute if score #zs room matches 2 run fill 50 202 2 51 202 2 minecraft:podzol
execute if score #zs room matches 2 run fill 45 201 3 45 201 4 minecraft:dirt
execute if score #zs room matches 2 run fill 45 202 3 45 202 4 minecraft:podzol
execute if score #zs room matches 2 run fill 51 201 3 51 201 4 minecraft:dirt
execute if score #zs room matches 2 run fill 51 202 3 51 202 4 minecraft:podzol
execute if score #zs room matches 2 run fill 46 201 4 50 201 4 minecraft:dirt
execute if score #zs room matches 2 run fill 46 202 4 50 202 4 minecraft:podzol
execute if score #zs room matches 2 run fill 48 201 1 48 202 3 minecraft:dirt
execute if score #zs room matches 2 run fill 48 203 1 48 203 3 minecraft:podzol
execute if score #zs room matches 2 run fill 47 201 2 47 202 3 minecraft:dirt
execute if score #zs room matches 2 run fill 47 203 2 47 203 3 minecraft:podzol
execute if score #zs room matches 2 run fill 49 201 2 49 202 3 minecraft:dirt
execute if score #zs room matches 2 run fill 49 203 2 49 203 3 minecraft:podzol
execute if score #zs room matches 2 run fill 46 201 3 46 202 3 minecraft:dirt
execute if score #zs room matches 2 run fill 46 203 3 46 203 3 minecraft:podzol
execute if score #zs room matches 2 run fill 50 201 3 50 202 3 minecraft:dirt
execute if score #zs room matches 2 run fill 50 203 3 50 203 3 minecraft:podzol
execute if score #zs room matches 2 run fill 58 201 2 58 205 4 minecraft:calcite
execute if score #zs room matches 2 run fill 58 206 2 58 206 4 minecraft:podzol
execute if score #zs room matches 2 run fill 58 201 1 58 205 1 minecraft:diorite
execute if score #zs room matches 2 run fill 58 206 1 58 206 1 minecraft:podzol
execute if score #zs room matches 2 run fill 41 199 10 42 199 18 minecraft:clay
execute if score #zs room matches 2 run fill 41 200 10 42 200 18 minecraft:water
execute if score #zs room matches 2 run fill 43 199 14 43 199 18 minecraft:clay
execute if score #zs room matches 2 run fill 43 200 14 43 200 18 minecraft:water
execute if score #zs room matches 2 run fill 41 200 9 42 200 9 minecraft:sand
execute if score #zs room matches 2 run setblock 41 200 12 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 2 run setblock 41 200 18 minecraft:seagrass
execute if score #zs room matches 2 run setblock 43 200 14 minecraft:seagrass
execute if score #zs room matches 2 positioned 41 201 3 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 2 positioned 47 204 3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 46 201 9 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 45 201 7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 57 201 1 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 51 201 11 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 52 201 13 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 49 204 2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 50 201 11 run function rlk:room/prop/fo_flower
return 3
