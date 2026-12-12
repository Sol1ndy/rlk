# 구역 건설 (normal3_6, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 40 39 200 59 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 40 20 209 59 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 40 39 209 59 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 40 38 209 40 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 59 38 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 41 38 208 58 minecraft:air
execute if score #zs room matches 2 run fill 21 209 41 38 209 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 22 200 41 23 200 42 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 34 200 44 37 200 45 minecraft:moss_block
execute if score #zs room matches 2 run fill 25 200 55 26 200 56 minecraft:calcite
execute if score #zs room matches 2 run fill 20 204 58 20 207 59 minecraft:prismarine
execute if score #zs room matches 2 run fill 20 208 42 20 208 42 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 210 41 20 210 46 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 203 48 20 204 50 minecraft:diorite
execute if score #zs room matches 2 run fill 20 201 58 20 201 58 minecraft:prismarine
execute if score #zs room matches 2 run fill 39 210 47 39 210 51 minecraft:calcite
execute if score #zs room matches 2 run fill 39 208 49 39 210 53 minecraft:calcite
execute if score #zs room matches 2 run fill 39 203 56 39 206 56 minecraft:prismarine
execute if score #zs room matches 2 run fill 30 202 40 34 202 40 minecraft:prismarine
execute if score #zs room matches 2 run fill 34 210 40 34 210 40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 33 210 59 37 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 21 207 59 26 207 59 minecraft:diorite
execute if score #zs room matches 2 run fill 31 210 59 36 210 59 minecraft:calcite
execute if score #zs room matches 2 run fill 33 207 59 35 207 59 minecraft:moss_block
execute if score #zs room matches 2 run fill 22 209 59 24 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 210 40 20 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 40 39 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 40 38 210 40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 59 38 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 41 38 210 58 minecraft:air
execute if score #zs room matches 2 run fill 35 201 53 38 201 53 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 54 35 201 54 minecraft:podzol
execute if score #zs room matches 2 run fill 38 201 54 38 201 54 minecraft:podzol
execute if score #zs room matches 2 run fill 32 201 55 34 201 55 minecraft:podzol
execute if score #zs room matches 2 run fill 32 201 56 32 201 58 minecraft:podzol
execute if score #zs room matches 2 run fill 36 201 54 37 201 58 minecraft:dirt
execute if score #zs room matches 2 run fill 36 202 54 37 202 58 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 55 35 201 58 minecraft:dirt
execute if score #zs room matches 2 run fill 35 202 55 35 202 58 minecraft:podzol
execute if score #zs room matches 2 run fill 38 201 55 38 201 58 minecraft:dirt
execute if score #zs room matches 2 run fill 38 202 55 38 202 58 minecraft:podzol
execute if score #zs room matches 2 run fill 33 201 56 34 201 58 minecraft:dirt
execute if score #zs room matches 2 run fill 33 202 56 34 202 58 minecraft:podzol
execute if score #zs room matches 2 positioned 26 201 55 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 2 positioned 37 201 45 run function rlk:room/prop/fo_rock
execute if score #zs room matches 2 positioned 36 201 49 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 2 positioned 23 201 47 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 28 201 44 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 35 201 49 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 38 201 46 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 29 201 49 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 37 203 58 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 34 201 47 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 21 201 55 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 21 201 43 run function rlk:room/prop/fo_flower
return 3
