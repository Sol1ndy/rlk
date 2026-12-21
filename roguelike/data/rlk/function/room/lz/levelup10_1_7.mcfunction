# 구역 건설 (levelup10_1, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -1 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 0 18 208 18 minecraft:air
execute if score #zs room matches 3 run fill 1 209 0 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 6 200 17 10 200 18 minecraft:moss_block
execute if score #zs room matches 3 run fill 6 200 -1 8 200 1 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 6 200 -5 7 200 -4 minecraft:gravel
execute if score #zs room matches 3 run fill 7 200 6 8 200 8 minecraft:moss_block
execute if score #zs room matches 3 run fill 0 208 -11 0 210 -8 minecraft:calcite
execute if score #zs room matches 3 run fill 0 209 -12 0 210 -7 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 210 -7 0 210 -3 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 209 -11 0 210 -6 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 210 -6 0 210 -3 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 210 -18 19 210 -15 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 201 -14 19 204 -11 minecraft:calcite
execute if score #zs room matches 3 run fill 19 207 -15 19 208 -11 minecraft:diorite
execute if score #zs room matches 4 run fill 19 206 -10 19 207 -10 minecraft:diorite
execute if score #zs room matches 4 run fill 19 203 -14 19 204 -11 minecraft:prismarine
execute if score #zs room matches 4 run fill 15 208 -20 16 209 -20 minecraft:prismarine
execute if score #zs room matches 4 run fill 4 210 -20 8 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 7 205 -20 12 207 -20 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill 13 204 -20 16 207 -20 minecraft:calcite
execute if score #zs room matches 4 run fill 16 210 -20 18 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 209 0 0 210 2 minecraft:prismarine
execute if score #zs room matches 4 run fill 0 207 5 0 207 8 minecraft:prismarine
execute if score #zs room matches 4 run fill 0 210 17 0 210 19 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill 0 209 5 0 210 7 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 209 6 19 210 7 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 210 13 19 210 14 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 202 1 19 204 6 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill 19 210 2 19 210 3 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill 19 205 4 19 205 4 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill 19 210 15 19 210 15 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 3 209 19 3 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 9 201 19 12 202 19 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill 8 210 19 8 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -19 18 210 -1 minecraft:air
execute if score #zs room matches 4 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 0 18 210 18 minecraft:air
execute if score #zs room matches 4 run fill 14 201 -8 18 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -6 13 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 -6 18 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -5 9 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 -5 14 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -4 15 201 4 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 2 18 201 4 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 3 17 201 4 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 10 16 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 11 15 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 11 17 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 12 18 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 13 14 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 14 13 201 14 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 15 12 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 16 10 201 16 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 -6 17 201 -6 minecraft:dirt
execute if score #zs room matches 4 run fill 14 202 -6 17 202 -6 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -5 18 201 -5 minecraft:dirt
execute if score #zs room matches 4 run fill 15 202 -5 18 202 -5 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 -4 16 201 2 minecraft:dirt
execute if score #zs room matches 4 run fill 16 202 -4 16 202 2 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 -1 18 201 1 minecraft:dirt
execute if score #zs room matches 4 run fill 17 202 -1 18 202 1 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 2 17 201 2 minecraft:dirt
execute if score #zs room matches 4 run fill 17 202 2 17 202 2 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 13 18 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill 15 202 13 18 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 14 14 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill 14 202 14 14 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 15 13 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill 13 202 15 13 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 6 4 206 7 minecraft:calcite
execute if score #zs room matches 4 run fill 3 207 6 4 207 7 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 9 18 207 9 minecraft:calcite
execute if score #zs room matches 4 run fill 18 208 9 18 208 9 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 -4 18 207 -2 minecraft:diorite
execute if score #zs room matches 4 run fill 17 208 -4 18 208 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 10 18 207 11 minecraft:diorite
execute if score #zs room matches 4 run fill 18 208 10 18 208 11 minecraft:podzol
execute if score #zs room matches 4 run fill 1 199 13 2 199 14 minecraft:clay
execute if score #zs room matches 4 run fill 1 200 13 2 200 14 minecraft:water
execute if score #zs room matches 4 run fill 3 199 14 6 199 15 minecraft:clay
execute if score #zs room matches 4 run fill 3 200 14 6 200 15 minecraft:water
execute if score #zs room matches 4 run fill 10 199 14 10 199 15 minecraft:clay
execute if score #zs room matches 4 run fill 10 200 14 10 200 15 minecraft:water
execute if score #zs room matches 4 run fill 7 199 15 9 199 16 minecraft:clay
execute if score #zs room matches 4 run fill 7 200 15 9 200 16 minecraft:water
execute if score #zs room matches 4 run setblock 2 200 13 minecraft:seagrass
execute if score #zs room matches 4 run setblock 9 200 15 minecraft:seagrass
execute if score #zs room matches 4 positioned 8 201 -5 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 4 positioned 15 203 -6 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 4 positioned 1 201 5 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 4 positioned 10 201 6 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned 9 201 -7 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 14 203 17 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 10 201 -18 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 3 201 -6 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 11 201 -1 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 15 203 13 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 17 201 -18 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 8 201 -1 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 1 201 -7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 14 201 -3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 1 201 -19 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned 16 203 2 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 2 201 -2 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 12 202 18 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 4 201 0 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 4 201 18 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 run setblock 3 208 6 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 3 208 7 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 4 208 6 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 4 208 7 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 17 209 -4 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 17 209 -3 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 18 209 -4 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 18 209 -3 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 18 209 -2 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 18 209 9 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 18 209 10 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 18 209 11 minecraft:short_grass keep
return 5
