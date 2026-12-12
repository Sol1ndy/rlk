# 구역 건설 (levelup10_4, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 -20 59 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 -20 40 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 -20 59 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 -20 58 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 -1 58 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 -19 58 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 41 209 -19 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 46 200 -18 47 200 -17 minecraft:calcite
execute if score #zs room matches 2 run fill 55 200 -17 56 200 -15 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 40 206 -9 40 207 -5 minecraft:calcite
execute if score #zs room matches 2 run fill 40 210 -12 40 210 -9 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 203 -10 40 204 -8 minecraft:diorite
execute if score #zs room matches 2 run fill 40 210 -12 40 210 -10 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 204 -15 59 206 -14 minecraft:diorite
execute if score #zs room matches 2 run fill 59 204 -17 59 204 -16 minecraft:moss_block
execute if score #zs room matches 2 run fill 59 205 -7 59 205 -4 minecraft:calcite
execute if score #zs room matches 2 run fill 59 210 -7 59 210 -2 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 54 206 -20 55 209 -20 minecraft:calcite
execute if score #zs room matches 2 run fill 47 206 -20 51 206 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 51 209 -20 53 210 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 53 210 -1 55 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 55 210 -1 55 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 210 -1 41 210 -1 minecraft:prismarine
execute if score #zs room matches 2 run fill 44 209 -1 47 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 55 207 -1 59 207 -1 minecraft:calcite
execute if score #zs room matches 2 run fill 40 210 -20 40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -20 58 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -19 58 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 43 201 -15 43 201 -14 minecraft:podzol
execute if score #zs room matches 2 run fill 42 201 -14 42 201 -10 minecraft:podzol
execute if score #zs room matches 2 run fill 44 201 -14 45 201 -14 minecraft:podzol
execute if score #zs room matches 2 run fill 45 201 -13 45 201 -9 minecraft:podzol
execute if score #zs room matches 2 run fill 43 201 -11 44 201 -9 minecraft:podzol
execute if score #zs room matches 2 run fill 43 201 -13 44 206 -13 minecraft:calcite
execute if score #zs room matches 2 run fill 43 207 -13 44 207 -13 minecraft:podzol
execute if score #zs room matches 2 run fill 43 201 -12 44 206 -12 minecraft:diorite
execute if score #zs room matches 2 run fill 43 207 -12 44 207 -12 minecraft:podzol
execute if score #zs room matches 2 run fill 56 199 -19 58 199 -11 minecraft:clay
execute if score #zs room matches 2 run fill 56 200 -19 58 200 -11 minecraft:water
execute if score #zs room matches 2 run fill 55 199 -14 55 199 -7 minecraft:clay
execute if score #zs room matches 2 run fill 55 200 -14 55 200 -7 minecraft:water
execute if score #zs room matches 2 run fill 56 199 -10 56 199 -7 minecraft:clay
execute if score #zs room matches 2 run fill 56 200 -10 56 200 -7 minecraft:water
execute if score #zs room matches 2 run fill 57 200 -10 58 200 -10 minecraft:sand
execute if score #zs room matches 2 run setblock 55 200 -10 minecraft:seagrass
execute if score #zs room matches 2 run setblock 55 200 -7 minecraft:seagrass
execute if score #zs room matches 2 run setblock 56 200 -16 minecraft:seagrass
execute if score #zs room matches 2 run setblock 56 200 -12 minecraft:seagrass
execute if score #zs room matches 2 run setblock 56 200 -7 minecraft:seagrass
execute if score #zs room matches 2 run setblock 57 200 -12 minecraft:seagrass
execute if score #zs room matches 2 positioned 42 201 -7 run function rlk:room/prop/fo_bench
execute if score #zs room matches 2 positioned 41 201 -14 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 2 positioned 42 201 -3 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 50 201 -5 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 50 201 -18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 50 201 -2 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 41 201 -12 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 53 201 -2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 53 201 -8 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 run setblock 43 208 -13 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 44 208 -12 minecraft:short_grass keep
return 3
