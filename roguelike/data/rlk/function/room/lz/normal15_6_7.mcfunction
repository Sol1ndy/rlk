# 구역 건설 (normal15_6, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 3 run fill 5 200 15 9 200 16 minecraft:calcite
execute if score #zs room matches 3 run fill 3 200 -1 6 200 2 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 12 200 9 13 200 12 minecraft:gravel
execute if score #zs room matches 3 run fill 4 200 -1 8 200 2 minecraft:gravel
execute if score #zs room matches 3 run fill 0 210 -13 0 210 -11 minecraft:calcite
execute if score #zs room matches 3 run fill 0 210 -15 0 210 -13 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 206 -10 0 206 -6 minecraft:dark_prismarine
execute if score #zs room matches 3 run fill 0 210 -14 0 210 -9 minecraft:moss_block
execute if score #zs room matches 3 run fill 0 209 -8 0 210 -7 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 210 -18 0 210 -13 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 210 -15 19 210 -14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 202 -7 19 205 -4 minecraft:dark_prismarine
execute if score #zs room matches 3 run fill 19 209 -2 19 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 203 -8 19 204 -8 minecraft:prismarine
execute if score #zs room matches 3 run fill 16 210 -20 18 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 1 209 -20 2 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 9 210 -20 13 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 207 7 0 209 9 minecraft:calcite
execute if score #zs room matches 3 run fill 0 207 4 0 210 6 minecraft:calcite
execute if score #zs room matches 3 run fill 0 207 14 0 210 18 minecraft:diorite
execute if score #zs room matches 3 run fill 0 203 11 0 206 13 minecraft:calcite
execute if score #zs room matches 3 run fill 0 210 17 0 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 209 5 19 210 10 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 209 15 19 210 16 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 203 16 19 206 17 minecraft:moss_block
execute if score #zs room matches 3 run fill 19 209 3 19 210 3 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 210 2 19 210 4 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 5 210 19 9 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 7 209 19 11 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 17 210 19 17 210 19 minecraft:prismarine
execute if score #zs room matches 3 run fill 14 209 19 15 210 19 minecraft:moss_block
execute if score #zs room matches 3 run fill 7 201 19 12 201 19 minecraft:moss_block
execute if score #zs room matches 3 run fill 7 204 19 12 205 19 minecraft:calcite
execute if score #zs room matches 3 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 -19 18 210 -1 minecraft:air
execute if score #zs room matches 3 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 0 18 210 18 minecraft:air
execute if score #zs room matches 3 run fill 8 201 -19 9 201 -19 minecraft:podzol
execute if score #zs room matches 3 run fill 15 201 -19 16 201 -19 minecraft:podzol
execute if score #zs room matches 3 run fill 7 201 -18 8 201 -15 minecraft:podzol
execute if score #zs room matches 3 run fill 16 201 -18 17 201 -17 minecraft:podzol
execute if score #zs room matches 3 run fill 14 201 -17 15 201 -17 minecraft:podzol
execute if score #zs room matches 3 run fill 13 201 -16 13 201 -8 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -15 6 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -14 7 201 -14 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -9 12 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -8 7 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -8 11 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -7 8 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -6 10 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 3 5 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 3 15 201 6 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 4 4 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 4 16 201 6 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 5 14 201 6 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 7 5 201 9 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -19 14 201 -18 minecraft:dirt
execute if score #zs room matches 4 run fill 10 202 -19 14 202 -18 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -18 9 201 -17 minecraft:dirt
execute if score #zs room matches 4 run fill 9 202 -18 9 202 -17 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -18 15 201 -18 minecraft:dirt
execute if score #zs room matches 4 run fill 15 202 -18 15 202 -18 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -17 13 201 -17 minecraft:dirt
execute if score #zs room matches 4 run fill 10 202 -17 13 202 -17 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -16 12 201 -10 minecraft:dirt
execute if score #zs room matches 4 run fill 11 202 -16 12 202 -10 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -14 10 201 -9 minecraft:dirt
execute if score #zs room matches 4 run fill 8 202 -14 10 202 -9 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -13 7 201 -9 minecraft:dirt
execute if score #zs room matches 4 run fill 7 202 -13 7 202 -9 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -9 11 201 -9 minecraft:dirt
execute if score #zs room matches 4 run fill 11 202 -9 11 202 -9 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -8 8 201 -8 minecraft:dirt
execute if score #zs room matches 4 run fill 8 202 -8 8 202 -8 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 6 5 201 6 minecraft:dirt
execute if score #zs room matches 4 run fill 5 202 6 5 202 6 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 -2 2 206 1 minecraft:calcite
execute if score #zs room matches 4 run fill 1 207 -2 2 207 1 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 2 2 206 3 minecraft:diorite
execute if score #zs room matches 4 run fill 1 207 2 2 207 3 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -8 10 207 -7 minecraft:calcite
execute if score #zs room matches 4 run fill 9 208 -8 10 208 -7 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -16 10 207 -15 minecraft:diorite
execute if score #zs room matches 4 run fill 9 208 -16 10 208 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 7 186 8 19 199 13 minecraft:stone
execute if score #zs room matches 5 run fill 0 186 12 6 199 16 minecraft:stone
execute if score #zs room matches 5 run fill 8 186 12 19 199 16 minecraft:stone
execute if score #zs room matches 6 run fill 8 186 9 18 186 12 minecraft:clay
execute if score #zs room matches 6 run fill 8 187 9 18 188 12 minecraft:water
execute if score #zs room matches 6 run fill 8 189 9 18 201 12 minecraft:air
execute if score #zs room matches 6 run fill 1 186 13 5 186 15 minecraft:clay
execute if score #zs room matches 6 run fill 1 187 13 5 188 15 minecraft:water
execute if score #zs room matches 6 run fill 1 189 13 5 201 15 minecraft:air
execute if score #zs room matches 6 run fill 9 186 13 18 186 15 minecraft:clay
execute if score #zs room matches 6 run fill 9 187 13 18 188 15 minecraft:water
execute if score #zs room matches 7 run fill 9 189 13 18 201 15 minecraft:air
execute if score #zs room matches 7 run fill 3 199 -19 6 199 -17 minecraft:clay
execute if score #zs room matches 7 run fill 3 200 -19 6 200 -17 minecraft:water
execute if score #zs room matches 7 run fill 4 199 18 16 199 18 minecraft:clay
execute if score #zs room matches 7 run fill 4 200 18 16 200 18 minecraft:water
execute if score #zs room matches 7 run fill 2 200 -19 2 200 -17 minecraft:sand
execute if score #zs room matches 7 run fill 7 200 -19 7 200 -19 minecraft:sand
execute if score #zs room matches 7 run fill 6 200 -16 6 200 -16 minecraft:sand
execute if score #zs room matches 7 run fill 3 200 18 3 200 18 minecraft:sand
execute if score #zs room matches 7 run fill 17 200 18 17 200 18 minecraft:sand
execute if score #zs room matches 7 run setblock 5 200 -19 minecraft:seagrass
execute if score #zs room matches 7 run setblock 8 200 18 minecraft:seagrass
execute if score #zs room matches 7 positioned 15 201 -3 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 7 positioned 1 201 12 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 7 positioned 13 201 8 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 7 positioned 8 203 -12 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned 1 201 9 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 7 positioned 15 202 6 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 7 positioned 7 203 -9 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned 6 201 15 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 7 positioned 18 201 6 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 9 201 9 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 4 201 1 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 18 201 3 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 13 203 -19 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 13 203 -18 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 5 202 9 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 2 201 -18 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 7 201 -4 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 14 201 3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 10 203 -18 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 18 201 3 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 16 201 14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 15 201 17 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 5 201 -2 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 4 202 5 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 3 201 18 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 2 201 5 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 run setblock 1 208 -2 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 1 208 -1 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 1 208 1 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 1 208 2 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 1 208 3 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 2 208 -1 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 2 208 0 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 9 209 -16 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 9 209 -15 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 9 209 -8 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 10 209 -16 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 10 209 -15 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 10 209 -7 minecraft:short_grass keep
return 8
