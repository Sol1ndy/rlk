# 구역 건설 (levelup10_6, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 20 59 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 20 40 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 20 59 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 20 58 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 39 58 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 21 58 208 38 minecraft:air
execute if score #zs room matches 2 run fill 41 209 21 58 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 48 200 23 49 200 26 minecraft:moss_block
execute if score #zs room matches 2 run fill 49 200 32 50 200 33 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 40 209 27 40 210 28 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 209 24 40 210 27 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 203 28 40 206 31 minecraft:moss_block
execute if score #zs room matches 2 run fill 40 207 37 40 210 39 minecraft:calcite
execute if score #zs room matches 2 run fill 59 210 24 59 210 24 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 207 28 59 209 32 minecraft:calcite
execute if score #zs room matches 2 run fill 59 210 31 59 210 34 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 208 28 59 209 29 minecraft:diorite
execute if score #zs room matches 2 run fill 48 209 20 53 210 20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 47 204 20 48 204 20 minecraft:prismarine
execute if score #zs room matches 2 run fill 53 205 20 54 206 20 minecraft:diorite
execute if score #zs room matches 2 run fill 47 202 39 48 204 39 minecraft:moss_block
execute if score #zs room matches 2 run fill 57 201 39 57 201 39 minecraft:calcite
execute if score #zs room matches 2 run fill 44 210 39 44 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 55 202 39 57 202 39 minecraft:diorite
execute if score #zs room matches 2 run fill 52 209 39 53 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 49 209 39 50 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 210 20 40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 20 58 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 39 58 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 21 58 210 38 minecraft:air
execute if score #zs room matches 2 run fill 51 201 35 55 201 37 minecraft:podzol
execute if score #zs room matches 2 run fill 50 201 36 50 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 56 201 36 56 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 49 201 38 49 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 54 201 38 55 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 57 201 38 57 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 51 201 38 53 206 38 minecraft:calcite
execute if score #zs room matches 2 run fill 51 207 38 53 207 38 minecraft:podzol
execute if score #zs room matches 2 run fill 56 199 21 58 199 35 minecraft:clay
execute if score #zs room matches 2 run fill 56 200 21 58 200 35 minecraft:water
execute if score #zs room matches 2 run fill 55 199 26 55 199 34 minecraft:clay
execute if score #zs room matches 2 run fill 55 200 26 55 200 34 minecraft:water
execute if score #zs room matches 2 run fill 57 199 36 58 199 36 minecraft:clay
execute if score #zs room matches 2 run fill 57 200 36 58 200 36 minecraft:water
execute if score #zs room matches 2 run fill 57 200 37 58 200 37 minecraft:sand
execute if score #zs room matches 2 run setblock 55 200 29 minecraft:seagrass
execute if score #zs room matches 2 run setblock 56 200 21 minecraft:seagrass
execute if score #zs room matches 2 run setblock 56 200 32 minecraft:seagrass
execute if score #zs room matches 2 run setblock 58 200 23 minecraft:seagrass
execute if score #zs room matches 2 run setblock 58 200 27 minecraft:seagrass
execute if score #zs room matches 2 run setblock 58 200 34 minecraft:seagrass
execute if score #zs room matches 2 positioned 47 201 36 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 2 positioned 54 201 32 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 53 201 29 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 47 201 24 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 54 201 32 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 42 201 37 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 47 201 32 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 42 201 33 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 49 201 31 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 run setblock 51 208 38 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 52 208 38 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 53 208 38 minecraft:short_grass keep
return 3
