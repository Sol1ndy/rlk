# 구역 건설 (normal1_1, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 6 200 -13 8 200 -10 minecraft:gravel
execute if score #zs room matches 2 run fill 5 200 -11 9 200 -9 minecraft:calcite
execute if score #zs room matches 2 run fill 0 205 -15 0 206 -11 minecraft:diorite
execute if score #zs room matches 2 run fill 0 205 -6 0 208 -6 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill 0 207 -20 0 208 -19 minecraft:calcite
execute if score #zs room matches 2 run fill 0 206 -13 0 208 -12 minecraft:diorite
execute if score #zs room matches 2 run fill 0 209 -10 0 210 -5 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 209 -10 0 209 -9 minecraft:diorite
execute if score #zs room matches 2 run fill 19 210 -13 19 210 -10 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 209 -13 19 210 -11 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 203 -6 19 203 -4 minecraft:calcite
execute if score #zs room matches 2 run fill 19 204 -16 19 207 -12 minecraft:calcite
execute if score #zs room matches 2 run fill 14 207 -20 19 208 -20 minecraft:diorite
execute if score #zs room matches 2 run fill 0 209 -20 0 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 10 201 -20 15 204 -20 minecraft:calcite
execute if score #zs room matches 2 run fill 2 210 -20 4 210 -20 minecraft:calcite
execute if score #zs room matches 2 run fill 0 201 -20 0 204 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 10 209 -20 15 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 209 -1 3 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 10 210 -1 14 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 5 210 -1 7 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 16 204 -1 16 204 -1 minecraft:diorite
execute if score #zs room matches 2 run fill 6 208 -1 10 210 -1 minecraft:prismarine
execute if score #zs room matches 2 run fill 14 202 -1 17 205 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 5 201 -19 6 201 -18 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 -19 17 201 -19 minecraft:podzol
execute if score #zs room matches 2 run fill 14 201 -18 14 201 -18 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -17 6 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 13 201 -17 13 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 12 201 -16 12 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -15 11 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -19 14 201 -19 minecraft:dirt
execute if score #zs room matches 2 run fill 7 202 -19 14 202 -19 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -18 13 201 -18 minecraft:dirt
execute if score #zs room matches 2 run fill 7 202 -18 13 202 -18 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -17 12 201 -17 minecraft:dirt
execute if score #zs room matches 2 run fill 7 202 -17 12 202 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -16 11 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill 7 202 -16 11 202 -16 minecraft:podzol
execute if score #zs room matches 2 positioned 8 203 -19 run function rlk:room/prop/fo_rock
execute if score #zs room matches 2 positioned 12 201 -10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 9 201 -6 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 6 202 -15 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 16 202 -19 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 15 201 -17 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 17 201 -14 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 6 202 -15 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 6 202 -15 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 13 201 -16 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 13 201 -14 run function rlk:room/prop/p_grass
return 3
