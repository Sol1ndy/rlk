# 구역 건설 (normal8_5, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -60 19 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -60 0 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -60 19 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -60 18 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -41 18 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -59 18 208 -42 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -59 18 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 8 200 -49 9 200 -46 minecraft:gravel
execute if score #zs room matches 2 run fill 0 209 -45 0 210 -43 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 209 -58 0 210 -53 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 204 -57 0 207 -53 minecraft:diorite
execute if score #zs room matches 2 run fill 0 210 -49 0 210 -46 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 -53 0 210 -52 minecraft:calcite
execute if score #zs room matches 2 run fill 19 210 -50 19 210 -46 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 206 -44 19 208 -41 minecraft:diorite
execute if score #zs room matches 2 run fill 19 209 -56 19 210 -51 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 209 -49 19 210 -47 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 206 -58 19 208 -54 minecraft:moss_block
execute if score #zs room matches 2 run fill 7 210 -60 12 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 14 209 -60 17 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 11 201 -60 13 202 -60 minecraft:moss_block
execute if score #zs room matches 2 run fill 2 209 -60 2 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 14 210 -60 17 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 12 209 -41 12 210 -41 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 3 207 -41 6 208 -41 minecraft:diorite
execute if score #zs room matches 2 run fill 12 204 -41 16 205 -41 minecraft:diorite
execute if score #zs room matches 2 run fill 12 209 -41 16 210 -41 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -60 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -60 18 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -41 18 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -59 18 210 -42 minecraft:air
execute if score #zs room matches 2 run fill 1 201 -59 5 201 -57 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -57 6 201 -57 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 -52 18 201 -51 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 -50 15 201 -47 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 -47 18 201 -47 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 -50 18 201 -48 minecraft:dirt
execute if score #zs room matches 2 run fill 16 202 -50 18 202 -48 minecraft:podzol
execute if score #zs room matches 2 run fill 8 201 -57 9 206 -57 minecraft:calcite
execute if score #zs room matches 2 run fill 8 207 -57 9 207 -57 minecraft:podzol
execute if score #zs room matches 2 run fill 8 201 -56 9 206 -56 minecraft:diorite
execute if score #zs room matches 2 run fill 8 207 -56 9 207 -56 minecraft:podzol
execute if score #zs room matches 2 run fill 7 186 -45 19 199 -41 minecraft:stone
execute if score #zs room matches 3 run fill 8 186 -44 18 186 -42 minecraft:clay
execute if score #zs room matches 3 run fill 8 187 -44 18 188 -42 minecraft:water
execute if score #zs room matches 3 run fill 8 189 -44 18 201 -42 minecraft:air
execute if score #zs room matches 3 run fill 14 199 -57 16 199 -55 minecraft:clay
execute if score #zs room matches 3 run fill 14 200 -57 16 200 -55 minecraft:water
execute if score #zs room matches 3 run fill 13 199 -56 13 199 -55 minecraft:clay
execute if score #zs room matches 3 run fill 13 200 -56 13 200 -55 minecraft:water
execute if score #zs room matches 3 run fill 17 199 -56 18 199 -53 minecraft:clay
execute if score #zs room matches 3 run fill 17 200 -56 18 200 -53 minecraft:water
execute if score #zs room matches 3 run fill 15 199 -54 16 199 -53 minecraft:clay
execute if score #zs room matches 3 run fill 15 200 -54 16 200 -53 minecraft:water
execute if score #zs room matches 3 run fill 14 200 -58 15 200 -58 minecraft:sand
execute if score #zs room matches 3 run fill 13 200 -57 13 200 -57 minecraft:sand
execute if score #zs room matches 3 run fill 17 200 -57 18 200 -57 minecraft:sand
execute if score #zs room matches 3 run setblock 16 200 -54 minecraft:seagrass
execute if score #zs room matches 3 run setblock 17 200 -53 minecraft:seagrass
execute if score #zs room matches 3 run setblock 18 200 -55 minecraft:seagrass
execute if score #zs room matches 3 positioned 1 202 -57 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 3 positioned 1 201 -43 run function rlk:room/prop/fo_rock
execute if score #zs room matches 3 positioned 6 201 -59 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 3 positioned 17 203 -48 run function rlk:room/prop/fo_flower
execute if score #zs room matches 3 positioned 4 201 -44 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned 12 201 -46 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned 16 201 -58 run function rlk:room/prop/fo_flower
execute if score #zs room matches 3 positioned 17 203 -50 run function rlk:room/prop/fo_flower
execute if score #zs room matches 3 positioned 12 201 -48 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned 9 201 -47 run function rlk:room/prop/fo_flower
execute if score #zs room matches 3 run setblock 8 208 -57 minecraft:short_grass keep
execute if score #zs room matches 3 run setblock 8 208 -56 minecraft:short_grass keep
execute if score #zs room matches 3 run setblock 9 208 -56 minecraft:birch_leaves[persistent=true] keep
return 4
