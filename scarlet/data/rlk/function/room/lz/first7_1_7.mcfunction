# 구역 건설 (first7_1, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 13 200 4 17 200 7 minecraft:calcite
execute if score #zs room matches 2 run fill 12 200 10 16 200 12 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 204 8 0 206 9 minecraft:diorite
execute if score #zs room matches 2 run fill 0 201 1 0 201 3 minecraft:diorite
execute if score #zs room matches 2 run fill 0 207 3 0 207 6 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 203 9 0 204 11 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 209 13 0 210 14 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 5 0 210 8 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 209 6 19 210 6 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 209 13 19 210 14 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 210 17 19 210 17 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 11 210 0 13 210 0 minecraft:calcite
execute if score #zs room matches 2 run fill 6 209 0 8 210 0 minecraft:moss_block
execute if score #zs room matches 2 run fill 6 202 0 10 205 0 minecraft:calcite
execute if score #zs room matches 2 run fill 12 210 0 14 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 16 201 0 18 201 0 minecraft:moss_block
execute if score #zs room matches 2 run fill 1 207 0 3 210 0 minecraft:calcite
execute if score #zs room matches 2 run fill 14 210 19 19 210 19 minecraft:prismarine
execute if score #zs room matches 2 run fill 15 206 19 18 206 19 minecraft:calcite
execute if score #zs room matches 2 run fill 14 206 19 18 209 19 minecraft:calcite
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 3 201 3 5 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 4 2 201 4 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 4 7 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 5 1 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill 8 201 5 8 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 6 5 201 13 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 11 1 201 12 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 12 2 201 12 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 13 4 201 13 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 15 13 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 16 6 201 17 minecraft:podzol
execute if score #zs room matches 2 run fill 14 201 16 15 201 17 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 18 7 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill 13 201 18 14 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 4 5 201 5 minecraft:dirt
execute if score #zs room matches 2 run fill 3 202 4 5 202 5 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 5 2 201 6 minecraft:dirt
execute if score #zs room matches 2 run fill 2 202 5 2 202 6 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 6 1 201 10 minecraft:dirt
execute if score #zs room matches 2 run fill 1 202 6 1 202 10 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 6 4 201 10 minecraft:dirt
execute if score #zs room matches 2 run fill 4 202 6 4 202 10 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 10 2 201 11 minecraft:dirt
execute if score #zs room matches 2 run fill 2 202 10 2 202 11 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 16 13 201 17 minecraft:dirt
execute if score #zs room matches 2 run fill 7 202 16 13 202 17 minecraft:podzol
execute if score #zs room matches 2 run fill 8 201 18 12 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill 8 202 18 12 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 6 3 202 10 minecraft:dirt
execute if score #zs room matches 2 run fill 3 203 6 3 203 10 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 7 2 202 9 minecraft:dirt
execute if score #zs room matches 2 run fill 2 203 7 2 203 9 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 11 4 207 12 minecraft:calcite
execute if score #zs room matches 2 run fill 3 208 11 4 208 12 minecraft:podzol
execute if score #zs room matches 2 run fill 8 199 3 13 199 4 minecraft:clay
execute if score #zs room matches 2 run fill 8 200 3 13 200 4 minecraft:water
execute if score #zs room matches 2 run fill 9 199 5 13 199 5 minecraft:clay
execute if score #zs room matches 2 run fill 9 200 5 13 200 5 minecraft:water
execute if score #zs room matches 2 run fill 11 200 2 11 200 2 minecraft:sand
execute if score #zs room matches 2 run fill 13 200 2 13 200 2 minecraft:sand
execute if score #zs room matches 2 run setblock 9 200 3 minecraft:seagrass
execute if score #zs room matches 2 run setblock 10 200 3 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 2 run setblock 12 200 3 minecraft:seagrass
execute if score #zs room matches 2 run setblock 12 200 5 minecraft:seagrass
execute if score #zs room matches 2 positioned 6 202 18 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 2 positioned 13 201 13 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 5 201 18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 6 202 16 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 18 201 3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 9 201 1 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 15 201 5 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 8 201 14 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 13 201 12 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 run setblock 3 209 12 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 4 209 12 minecraft:short_grass keep
return 3
