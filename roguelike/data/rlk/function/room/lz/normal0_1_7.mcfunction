# 구역 건설 (normal0_1, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 10 200 4 13 200 7 minecraft:calcite
execute if score #zs room matches 2 run fill 0 209 10 0 209 15 minecraft:calcite
execute if score #zs room matches 2 run fill 0 210 8 0 210 11 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 204 7 0 205 7 minecraft:diorite
execute if score #zs room matches 2 run fill 0 208 2 0 210 3 minecraft:diorite
execute if score #zs room matches 2 run fill 0 209 13 0 210 17 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 209 15 19 209 15 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill 19 209 17 19 210 18 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 204 15 19 206 15 minecraft:calcite
execute if score #zs room matches 2 run fill 1 203 0 4 205 0 minecraft:prismarine
execute if score #zs room matches 2 run fill 7 210 0 8 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 7 209 0 10 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 8 210 0 9 210 0 minecraft:moss_block
execute if score #zs room matches 2 run fill 15 208 0 19 210 0 minecraft:calcite
execute if score #zs room matches 2 run fill 2 209 0 6 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 3 210 19 8 210 19 minecraft:prismarine
execute if score #zs room matches 2 run fill 14 201 19 18 201 19 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill 6 208 19 8 209 19 minecraft:prismarine
execute if score #zs room matches 2 run fill 9 210 19 13 210 19 minecraft:calcite
execute if score #zs room matches 2 run fill 13 204 19 16 207 19 minecraft:calcite
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 16 201 1 16 201 6 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 5 17 201 6 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 6 18 201 6 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 1 18 201 4 minecraft:dirt
execute if score #zs room matches 2 run fill 17 202 1 18 202 4 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 5 18 201 5 minecraft:dirt
execute if score #zs room matches 2 run fill 18 202 5 18 202 5 minecraft:podzol
execute if score #zs room matches 2 run fill 15 199 8 16 199 18 minecraft:clay
execute if score #zs room matches 2 run fill 15 200 8 16 200 18 minecraft:water
execute if score #zs room matches 2 run fill 4 199 10 5 199 14 minecraft:clay
execute if score #zs room matches 2 run fill 4 200 10 5 200 14 minecraft:water
execute if score #zs room matches 2 run fill 3 199 11 3 199 13 minecraft:clay
execute if score #zs room matches 2 run fill 3 200 11 3 200 13 minecraft:water
execute if score #zs room matches 2 run fill 2 200 10 2 200 10 minecraft:sand
execute if score #zs room matches 2 run fill 2 200 12 2 200 12 minecraft:sand
execute if score #zs room matches 2 run fill 2 200 14 2 200 14 minecraft:sand
execute if score #zs room matches 2 run fill 4 200 15 6 200 15 minecraft:sand
execute if score #zs room matches 2 run setblock 3 200 12 minecraft:seagrass
execute if score #zs room matches 2 run setblock 15 200 13 minecraft:seagrass
execute if score #zs room matches 2 run setblock 16 200 8 minecraft:seagrass
execute if score #zs room matches 2 run setblock 16 200 15 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 2 positioned 5 201 8 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 5 201 17 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 10 201 13 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 17 201 9 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 9 201 9 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 12 201 1 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 5 201 4 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 1 201 18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 8 201 17 run function rlk:room/prop/p_grass
return 3
