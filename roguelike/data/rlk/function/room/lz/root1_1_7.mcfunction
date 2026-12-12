# 구역 건설 (root1_1, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -1 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 1 -1 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -1 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 1 18 208 18 minecraft:air
execute if score #zs room matches 3 run fill 0 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 11 200 13 13 200 15 minecraft:calcite
execute if score #zs room matches 3 run fill 14 200 7 15 200 8 minecraft:moss_block
execute if score #zs room matches 3 run fill 4 200 5 6 200 6 minecraft:moss_block
execute if score #zs room matches 3 run fill -3 200 7 -2 200 8 minecraft:gravel
execute if score #zs room matches 3 run fill -20 210 0 -20 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 210 2 -20 210 7 minecraft:diorite
execute if score #zs room matches 3 run fill -20 210 4 -20 210 8 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -12 207 0 -9 210 0 minecraft:moss_block
execute if score #zs room matches 3 run fill -2 206 0 -2 209 0 minecraft:prismarine
execute if score #zs room matches 3 run fill -20 209 0 -20 210 0 minecraft:moss_block
execute if score #zs room matches 3 run fill -12 209 19 -10 210 19 minecraft:diorite
execute if score #zs room matches 3 run fill -5 202 19 -2 202 19 minecraft:moss_block
execute if score #zs room matches 3 run fill -3 208 19 -2 209 19 minecraft:diorite
execute if score #zs room matches 3 run fill -11 204 19 -8 205 19 minecraft:calcite
execute if score #zs room matches 3 run fill -8 210 19 -6 210 19 minecraft:dark_prismarine
execute if score #zs room matches 3 run fill 19 208 9 19 209 13 minecraft:calcite
execute if score #zs room matches 3 run fill 19 210 16 19 210 17 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 205 17 19 206 19 minecraft:calcite
execute if score #zs room matches 3 run fill 19 205 5 19 208 7 minecraft:diorite
execute if score #zs room matches 3 run fill 19 204 2 19 207 2 minecraft:prismarine
execute if score #zs room matches 3 run fill 16 205 0 17 208 0 minecraft:calcite
execute if score #zs room matches 3 run fill 9 202 0 9 202 0 minecraft:calcite
execute if score #zs room matches 3 run fill 2 206 0 2 209 0 minecraft:moss_block
execute if score #zs room matches 3 run fill 0 209 0 0 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 6 207 0 9 208 0 minecraft:calcite
execute if score #zs room matches 3 run fill 14 208 0 14 210 0 minecraft:diorite
execute if score #zs room matches 4 run fill 11 204 19 14 205 19 minecraft:calcite
execute if score #zs room matches 4 run fill 6 207 19 10 209 19 minecraft:calcite
execute if score #zs room matches 4 run fill 15 203 19 17 206 19 minecraft:calcite
execute if score #zs room matches 4 run fill 4 205 19 7 205 19 minecraft:moss_block
execute if score #zs room matches 4 run fill 14 209 19 14 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 0 -1 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 19 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 1 -1 210 18 minecraft:air
execute if score #zs room matches 4 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 1 18 210 18 minecraft:air
execute if score #zs room matches 4 run fill -3 201 3 -2 201 3 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 4 -8 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 4 -1 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 5 -7 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 5 -3 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill 0 201 5 0 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 6 -5 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 13 18 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 14 -7 201 14 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 14 -5 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 14 15 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 15 -6 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 15 -2 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 15 14 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 4 -3 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill -7 202 4 -3 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 5 -5 201 5 minecraft:dirt
execute if score #zs room matches 4 run fill -6 202 5 -5 202 5 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 14 -6 201 14 minecraft:dirt
execute if score #zs room matches 4 run fill -6 202 14 -6 202 14 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 3 10 206 4 minecraft:calcite
execute if score #zs room matches 4 run fill 9 207 3 10 207 4 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 2 -4 207 3 minecraft:calcite
execute if score #zs room matches 4 run fill -9 208 2 -4 208 3 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 3 5 207 4 minecraft:calcite
execute if score #zs room matches 4 run fill 4 208 3 5 208 4 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 1 -4 207 1 minecraft:diorite
execute if score #zs room matches 4 run fill -9 208 1 -4 208 1 minecraft:podzol
execute if score #zs room matches 4 run fill 14 199 8 18 199 12 minecraft:clay
execute if score #zs room matches 4 run fill 14 200 8 18 200 12 minecraft:water
execute if score #zs room matches 4 run fill 14 199 13 15 199 13 minecraft:clay
execute if score #zs room matches 4 run fill 14 200 13 15 200 13 minecraft:water
execute if score #zs room matches 4 run fill -13 199 14 -10 199 16 minecraft:clay
execute if score #zs room matches 4 run fill -13 200 14 -10 200 16 minecraft:water
execute if score #zs room matches 4 run fill 5 199 14 7 199 15 minecraft:clay
execute if score #zs room matches 4 run fill 5 200 14 7 200 15 minecraft:water
execute if score #zs room matches 4 run fill 12 199 14 14 199 14 minecraft:clay
execute if score #zs room matches 4 run fill 12 200 14 14 200 14 minecraft:water
execute if score #zs room matches 4 run fill -14 199 15 -14 199 16 minecraft:clay
execute if score #zs room matches 4 run fill -14 200 15 -14 200 16 minecraft:water
execute if score #zs room matches 4 run fill -9 199 15 -9 199 16 minecraft:clay
execute if score #zs room matches 4 run fill -9 200 15 -9 200 16 minecraft:water
execute if score #zs room matches 4 run fill 8 199 15 13 199 16 minecraft:clay
execute if score #zs room matches 4 run fill 8 200 15 13 200 16 minecraft:water
execute if score #zs room matches 4 run fill 14 200 7 18 200 7 minecraft:sand
execute if score #zs room matches 4 run fill 11 200 14 11 200 14 minecraft:sand
execute if score #zs room matches 4 run fill -14 200 17 -12 200 17 minecraft:sand
execute if score #zs room matches 4 run fill -10 200 17 -10 200 17 minecraft:sand
execute if score #zs room matches 4 run setblock -11 200 16 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 4 run setblock -10 200 15 minecraft:seagrass
execute if score #zs room matches 4 run setblock 9 200 15 minecraft:seagrass
execute if score #zs room matches 4 run setblock 12 200 16 minecraft:seagrass
execute if score #zs room matches 4 run setblock 13 200 15 minecraft:seagrass
execute if score #zs room matches 4 run setblock 16 200 12 minecraft:seagrass
execute if score #zs room matches 4 run setblock 18 200 12 minecraft:seagrass
execute if score #zs room matches 4 positioned 0 201 1 run function rlk:room/prop/fo_rock
execute if score #zs room matches 4 positioned 14 201 4 run function rlk:room/prop/fo_crates
execute if score #zs room matches 4 positioned -18 201 1 run function rlk:room/prop/fo_bench
execute if score #zs room matches 4 positioned 12 201 7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 17 201 3 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned -6 203 5 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -3 201 2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -4 201 11 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 0 201 15 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -5 202 7 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 6 201 9 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -10 201 7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 17 202 13 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -1 201 12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 17 201 5 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -10 201 1 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned 12 201 11 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 4 201 7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 9 201 12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 1 201 16 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 run setblock -9 209 1 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -9 209 3 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -7 209 1 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -6 209 2 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -5 209 1 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -5 209 2 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -5 209 3 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 4 209 3 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 4 209 4 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 5 209 3 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 9 208 3 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 9 208 4 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 10 208 3 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 10 208 4 minecraft:short_grass keep
return 5
