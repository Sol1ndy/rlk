# 구역 건설 (levelup2_1, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -19 18 208 -1 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -19 18 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 0 18 208 18 minecraft:air
execute if score #zs room matches 3 run fill 1 209 0 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 3 200 -12 7 200 -9 minecraft:moss_block
execute if score #zs room matches 3 run fill 6 200 5 9 200 8 minecraft:moss_block
execute if score #zs room matches 3 run fill 7 200 -19 8 200 -17 minecraft:gravel
execute if score #zs room matches 3 run fill 0 207 -13 0 208 -13 minecraft:moss_block
execute if score #zs room matches 3 run fill 0 210 -6 0 210 -6 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 207 -20 0 207 -16 minecraft:diorite
execute if score #zs room matches 3 run fill 0 206 -6 0 207 -3 minecraft:calcite
execute if score #zs room matches 3 run fill 19 209 -20 19 210 -19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 209 -12 19 210 -7 minecraft:calcite
execute if score #zs room matches 3 run fill 19 210 -5 19 210 -3 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 210 -8 19 210 -5 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 2 210 -20 3 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 7 202 -20 7 202 -20 minecraft:calcite
execute if score #zs room matches 3 run fill 11 206 -20 14 207 -20 minecraft:calcite
execute if score #zs room matches 3 run fill 16 201 -20 17 203 -20 minecraft:diorite
execute if score #zs room matches 3 run fill 5 208 -20 7 209 -20 minecraft:calcite
execute if score #zs room matches 3 run fill 16 210 -20 16 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 209 2 0 210 4 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 209 1 0 210 1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 210 10 0 210 13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 209 4 0 210 9 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 205 14 19 207 15 minecraft:moss_block
execute if score #zs room matches 3 run fill 19 204 2 19 207 4 minecraft:diorite
execute if score #zs room matches 3 run fill 19 207 13 19 207 17 minecraft:moss_block
execute if score #zs room matches 3 run fill 19 205 12 19 208 14 minecraft:dark_prismarine
execute if score #zs room matches 3 run fill 19 207 8 19 208 11 minecraft:diorite
execute if score #zs room matches 3 run fill 19 205 2 19 206 5 minecraft:moss_block
execute if score #zs room matches 3 run fill 14 207 19 16 208 19 minecraft:moss_block
execute if score #zs room matches 3 run fill 6 209 19 9 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 3 210 19 7 210 19 minecraft:prismarine
execute if score #zs room matches 3 run fill 7 207 19 9 209 19 minecraft:diorite
execute if score #zs room matches 3 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 -19 18 210 -1 minecraft:air
execute if score #zs room matches 4 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 0 18 210 18 minecraft:air
execute if score #zs room matches 4 run fill 16 201 -15 16 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 -14 15 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 -14 18 201 -12 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 -11 17 201 -8 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -6 14 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 -5 14 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -4 15 201 1 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 1 16 201 2 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 2 18 201 2 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 5 15 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 6 14 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 6 17 201 6 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 7 18 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 8 18 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 9 4 201 11 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 10 3 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 10 5 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 12 18 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 13 17 201 14 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 14 8 201 14 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 14 13 201 14 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 14 16 201 14 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 15 8 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 15 15 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 17 6 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 18 7 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 -7 17 201 -6 minecraft:dirt
execute if score #zs room matches 4 run fill 17 202 -7 17 202 -6 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -6 16 201 -6 minecraft:dirt
execute if score #zs room matches 4 run fill 15 202 -6 16 202 -6 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -5 15 201 -5 minecraft:dirt
execute if score #zs room matches 4 run fill 15 202 -5 15 202 -5 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 -4 16 201 0 minecraft:dirt
execute if score #zs room matches 4 run fill 16 202 -4 16 202 0 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 0 18 201 1 minecraft:dirt
execute if score #zs room matches 4 run fill 17 202 0 18 202 1 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 6 15 201 14 minecraft:dirt
execute if score #zs room matches 4 run fill 15 202 6 15 202 14 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 7 16 201 8 minecraft:dirt
execute if score #zs room matches 4 run fill 16 202 7 16 202 8 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 8 17 201 12 minecraft:dirt
execute if score #zs room matches 4 run fill 17 202 8 17 202 12 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 9 18 201 11 minecraft:dirt
execute if score #zs room matches 4 run fill 18 202 9 18 202 11 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 11 3 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill 1 202 11 3 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 12 4 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill 4 202 12 4 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 12 16 201 13 minecraft:dirt
execute if score #zs room matches 4 run fill 16 202 12 16 202 13 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 14 5 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill 5 202 14 5 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 14 14 201 14 minecraft:dirt
execute if score #zs room matches 4 run fill 14 202 14 14 202 14 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 15 6 201 16 minecraft:dirt
execute if score #zs room matches 4 run fill 6 202 15 6 202 16 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 -5 18 202 -5 minecraft:dirt
execute if score #zs room matches 4 run fill 16 203 -5 18 203 -5 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 -4 18 202 -1 minecraft:dirt
execute if score #zs room matches 4 run fill 17 203 -4 18 203 -1 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 9 16 202 11 minecraft:dirt
execute if score #zs room matches 4 run fill 16 203 9 16 203 11 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 -10 18 207 -6 minecraft:calcite
execute if score #zs room matches 4 run fill 18 208 -10 18 208 -6 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 6 3 207 7 minecraft:calcite
execute if score #zs room matches 4 run fill 1 208 6 3 208 7 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 8 3 207 9 minecraft:calcite
execute if score #zs room matches 4 run fill 3 208 8 3 208 9 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 -11 18 207 -11 minecraft:diorite
execute if score #zs room matches 4 run fill 18 208 -11 18 208 -11 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 8 2 207 9 minecraft:diorite
execute if score #zs room matches 4 run fill 1 208 8 2 208 9 minecraft:podzol
execute if score #zs room matches 4 run fill 5 199 -6 11 199 -5 minecraft:clay
execute if score #zs room matches 4 run fill 5 200 -6 11 200 -5 minecraft:water
execute if score #zs room matches 4 run fill 4 199 -5 4 199 -1 minecraft:clay
execute if score #zs room matches 4 run fill 4 200 -5 4 200 -1 minecraft:water
execute if score #zs room matches 4 run fill 5 199 -4 5 199 -1 minecraft:clay
execute if score #zs room matches 4 run fill 5 200 -4 5 200 -1 minecraft:water
execute if score #zs room matches 4 run fill 9 199 14 10 199 18 minecraft:clay
execute if score #zs room matches 4 run fill 9 200 14 10 200 18 minecraft:water
execute if score #zs room matches 4 run fill 11 199 15 12 199 18 minecraft:clay
execute if score #zs room matches 4 run fill 11 200 15 12 200 18 minecraft:water
execute if score #zs room matches 4 run fill 4 200 -7 5 200 -7 minecraft:sand
execute if score #zs room matches 4 run fill 3 200 -6 4 200 -6 minecraft:sand
execute if score #zs room matches 4 run fill 3 200 -5 3 200 0 minecraft:sand
execute if score #zs room matches 4 run fill 12 200 -5 12 200 -5 minecraft:sand
execute if score #zs room matches 4 run fill 4 200 0 5 200 0 minecraft:sand
execute if score #zs room matches 4 run fill 13 200 16 13 200 18 minecraft:sand
execute if score #zs room matches 4 run fill 8 200 18 8 200 18 minecraft:sand
execute if score #zs room matches 4 run setblock 5 200 -3 minecraft:seagrass
execute if score #zs room matches 4 run setblock 7 200 -5 minecraft:seagrass
execute if score #zs room matches 4 run setblock 9 200 14 minecraft:seagrass
execute if score #zs room matches 4 run setblock 9 200 17 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 4 run setblock 10 200 15 minecraft:seagrass
execute if score #zs room matches 4 run setblock 11 200 16 minecraft:seagrass
execute if score #zs room matches 4 run setblock 12 200 16 minecraft:seagrass
execute if score #zs room matches 4 positioned 15 202 -11 run function rlk:room/prop/fo_pipe_z
execute if score #zs room matches 4 positioned 15 201 18 run function rlk:room/prop/fo_crates
execute if score #zs room matches 4 positioned 6 203 16 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 4 positioned 12 201 -17 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 11 201 0 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 13 201 3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 11 201 -18 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 13 201 2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 10 201 10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 16 204 10 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned 5 201 -10 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 11 201 -15 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned 8 201 -2 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 12 201 9 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 3 201 -1 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 14 202 8 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 1 201 -11 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 16 204 11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 run setblock 1 209 6 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 1 209 7 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 2 209 6 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 2 209 7 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 2 209 8 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 2 209 9 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 3 209 9 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 18 209 -10 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 18 209 -9 minecraft:birch_leaves[persistent=true] keep
return 5
