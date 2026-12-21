# 구역 건설 (first5_1, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 13 200 13 17 200 14 minecraft:gravel
execute if score #zs room matches 2 run fill 5 200 8 6 200 11 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 0 210 17 0 210 19 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill 0 210 5 0 210 5 minecraft:diorite
execute if score #zs room matches 2 run fill 0 202 15 0 202 17 minecraft:diorite
execute if score #zs room matches 2 run fill 0 209 16 0 210 17 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 207 13 0 207 13 minecraft:calcite
execute if score #zs room matches 2 run fill 19 202 12 19 205 17 minecraft:calcite
execute if score #zs room matches 2 run fill 19 210 1 19 210 5 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 202 17 19 205 19 minecraft:diorite
execute if score #zs room matches 2 run fill 19 207 4 19 208 9 minecraft:prismarine
execute if score #zs room matches 2 run fill 19 209 13 19 210 14 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 5 204 0 7 207 0 minecraft:moss_block
execute if score #zs room matches 2 run fill 18 209 0 18 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 11 208 0 16 209 0 minecraft:moss_block
execute if score #zs room matches 2 run fill 12 209 0 13 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 14 210 19 19 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 11 209 19 16 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 14 207 19 19 210 19 minecraft:calcite
execute if score #zs room matches 2 run fill 11 210 19 13 210 19 minecraft:calcite
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 7 201 15 13 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 16 8 201 16 minecraft:podzol
execute if score #zs room matches 2 run fill 14 201 16 18 201 16 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 17 7 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill 8 201 18 8 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill 9 201 16 13 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill 9 202 16 13 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill 8 201 17 8 201 17 minecraft:dirt
execute if score #zs room matches 2 run fill 8 202 17 8 202 17 minecraft:podzol
execute if score #zs room matches 2 run fill 14 201 17 18 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill 14 202 17 18 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill 1 199 1 4 199 2 minecraft:clay
execute if score #zs room matches 2 run fill 1 200 1 4 200 2 minecraft:water
execute if score #zs room matches 2 run fill 1 199 3 2 199 16 minecraft:clay
execute if score #zs room matches 2 run fill 1 200 3 2 200 16 minecraft:water
execute if score #zs room matches 2 run fill 3 199 5 3 199 16 minecraft:clay
execute if score #zs room matches 2 run fill 3 200 5 3 200 16 minecraft:water
execute if score #zs room matches 2 run fill 4 199 6 5 199 16 minecraft:clay
execute if score #zs room matches 2 run fill 4 200 6 5 200 16 minecraft:water
execute if score #zs room matches 2 run fill 6 199 15 6 199 16 minecraft:clay
execute if score #zs room matches 2 run fill 6 200 15 6 200 16 minecraft:water
execute if score #zs room matches 2 run fill 3 200 3 4 200 4 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 4 200 5 5 200 5 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 6 200 5 6 200 5 minecraft:sand
execute if score #zs room matches 2 run fill 1 200 17 6 200 17 minecraft:sand
execute if score #zs room matches 2 run setblock 1 200 1 minecraft:seagrass
execute if score #zs room matches 2 run setblock 1 200 2 minecraft:seagrass
execute if score #zs room matches 2 run setblock 1 200 3 minecraft:seagrass
execute if score #zs room matches 2 run setblock 2 200 9 minecraft:seagrass
execute if score #zs room matches 2 run setblock 2 200 11 minecraft:seagrass
execute if score #zs room matches 2 run setblock 2 200 12 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 2 run setblock 3 200 6 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 2 run setblock 3 200 8 minecraft:seagrass
execute if score #zs room matches 2 run setblock 6 200 16 minecraft:seagrass
execute if score #zs room matches 2 positioned 12 203 17 run function rlk:room/prop/fo_rock
execute if score #zs room matches 2 positioned 13 201 9 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 14 201 7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 10 201 4 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 8 201 2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 15 201 12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 11 201 8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 18 201 3 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 17 201 10 run function rlk:room/prop/fo_white
return 3
