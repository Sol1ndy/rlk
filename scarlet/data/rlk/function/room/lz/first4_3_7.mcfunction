# 구역 건설 (first4_3, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 1 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 11 200 14 12 200 15 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 0 204 18 0 204 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 205 13 0 206 18 minecraft:calcite
execute if score #zs room matches 2 run fill 0 209 11 0 210 13 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 208 14 19 210 17 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 201 10 19 201 12 minecraft:calcite
execute if score #zs room matches 2 run fill 19 207 14 19 208 17 minecraft:calcite
execute if score #zs room matches 2 run fill 1 208 0 5 209 0 minecraft:prismarine
execute if score #zs room matches 2 run fill 12 206 0 14 207 0 minecraft:prismarine
execute if score #zs room matches 2 run fill 2 209 0 3 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 1 202 0 2 204 0 minecraft:prismarine
execute if score #zs room matches 2 run fill 5 210 0 10 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 13 210 0 18 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 15 201 19 19 203 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 15 208 19 16 210 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 7 209 19 11 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 1 204 19 6 204 19 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill 2 210 19 6 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 1 201 1 2 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill 12 201 1 13 201 2 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 3 5 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill 13 201 3 13 201 4 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 4 6 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 5 12 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 1 11 201 2 minecraft:dirt
execute if score #zs room matches 2 run fill 3 202 1 11 202 2 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 3 10 201 3 minecraft:dirt
execute if score #zs room matches 2 run fill 6 202 3 10 202 3 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 4 10 201 4 minecraft:dirt
execute if score #zs room matches 2 run fill 7 202 4 10 202 4 minecraft:podzol
execute if score #zs room matches 2 run fill 11 201 3 11 207 4 minecraft:calcite
execute if score #zs room matches 2 run fill 11 208 3 11 208 4 minecraft:podzol
execute if score #zs room matches 2 run fill 12 201 4 12 207 4 minecraft:calcite
execute if score #zs room matches 2 run fill 12 208 4 12 208 4 minecraft:podzol
execute if score #zs room matches 2 run fill 12 201 3 12 207 3 minecraft:diorite
execute if score #zs room matches 2 run fill 12 208 3 12 208 3 minecraft:podzol
execute if score #zs room matches 2 run fill 15 186 0 19 199 12 minecraft:stone
execute if score #zs room matches 3 run fill 16 186 1 18 186 11 minecraft:clay
execute if score #zs room matches 3 run fill 16 187 1 18 188 11 minecraft:water
execute if score #zs room matches 3 run fill 16 189 1 18 201 11 minecraft:air
execute if score #zs room matches 3 run fill 16 199 14 18 199 18 minecraft:clay
execute if score #zs room matches 3 run fill 16 200 14 18 200 18 minecraft:water
execute if score #zs room matches 3 run fill 6 199 15 15 199 18 minecraft:clay
execute if score #zs room matches 3 run fill 6 200 15 15 200 18 minecraft:water
execute if score #zs room matches 3 run fill 5 199 16 5 199 18 minecraft:clay
execute if score #zs room matches 3 run fill 5 200 16 5 200 18 minecraft:water
execute if score #zs room matches 3 run fill 15 200 14 15 200 14 minecraft:sand
execute if score #zs room matches 3 run fill 4 200 16 4 200 18 minecraft:sand
execute if score #zs room matches 3 run setblock 6 200 18 minecraft:seagrass
execute if score #zs room matches 3 run setblock 7 200 16 minecraft:seagrass
execute if score #zs room matches 3 run setblock 8 200 16 minecraft:seagrass
execute if score #zs room matches 3 run setblock 9 200 17 minecraft:seagrass
execute if score #zs room matches 3 run setblock 9 200 18 minecraft:seagrass
execute if score #zs room matches 3 run setblock 11 200 18 minecraft:seagrass
execute if score #zs room matches 3 run setblock 14 200 15 minecraft:seagrass
execute if score #zs room matches 3 run setblock 15 200 16 minecraft:seagrass
execute if score #zs room matches 3 run setblock 15 200 18 minecraft:seagrass
execute if score #zs room matches 3 run setblock 17 200 16 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 3 run setblock 17 200 17 minecraft:seagrass
execute if score #zs room matches 3 run setblock 18 200 15 minecraft:seagrass
execute if score #zs room matches 3 run setblock 18 200 18 minecraft:seagrass
execute if score #zs room matches 3 positioned 8 203 4 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 3 positioned 7 203 1 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 3 positioned 7 203 1 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned 16 201 7 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned 7 201 8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 3 positioned 13 201 8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 3 positioned 2 202 1 run function rlk:room/prop/fo_flower
execute if score #zs room matches 3 positioned 18 201 4 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned 4 201 5 run function rlk:room/prop/fo_white
execute if score #zs room matches 3 positioned 6 201 13 run function rlk:room/prop/fo_white
execute if score #zs room matches 3 run setblock 11 209 3 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 3 run setblock 11 209 4 minecraft:short_grass keep
return 4
