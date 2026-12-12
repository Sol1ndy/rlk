# 구역 건설 (first6_1, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 11 200 -13 12 200 -10 minecraft:gravel
execute if score #zs room matches 2 run fill 11 200 -19 15 200 -16 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 201 -16 0 203 -15 minecraft:calcite
execute if score #zs room matches 2 run fill 0 201 -4 0 201 -2 minecraft:prismarine
execute if score #zs room matches 2 run fill 0 210 -8 0 210 -5 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 204 -12 0 206 -11 minecraft:calcite
execute if score #zs room matches 2 run fill 0 204 -6 0 207 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 209 -12 0 210 -11 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 202 -11 19 205 -9 minecraft:calcite
execute if score #zs room matches 2 run fill 19 210 -5 19 210 -4 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -17 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 16 203 -20 19 203 -20 minecraft:calcite
execute if score #zs room matches 2 run fill 8 204 -20 10 206 -20 minecraft:calcite
execute if score #zs room matches 2 run fill 2 210 -20 4 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 6 204 -20 8 207 -20 minecraft:diorite
execute if score #zs room matches 2 run fill 15 206 -1 17 208 -1 minecraft:diorite
execute if score #zs room matches 2 run fill 14 204 -1 19 205 -1 minecraft:diorite
execute if score #zs room matches 2 run fill 0 210 -1 0 210 -1 minecraft:prismarine
execute if score #zs room matches 2 run fill 6 209 -1 6 210 -1 minecraft:calcite
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 3 201 -19 4 201 -19 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 -18 4 201 -18 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 -15 4 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -14 3 201 -14 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -13 1 201 -13 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -19 2 201 -15 minecraft:dirt
execute if score #zs room matches 2 run fill 1 202 -19 2 202 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 -18 3 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill 3 202 -18 3 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 8 201 -2 12 205 -2 minecraft:calcite
execute if score #zs room matches 2 run fill 8 206 -2 12 206 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 -17 5 207 -16 minecraft:calcite
execute if score #zs room matches 2 run fill 4 208 -17 5 208 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 9 201 -17 10 207 -16 minecraft:diorite
execute if score #zs room matches 2 run fill 9 208 -17 10 208 -16 minecraft:podzol
execute if score #zs room matches 2 positioned 1 201 -9 run function rlk:room/prop/fo_ruin_x
execute if score #zs room matches 2 positioned 11 201 -9 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 17 201 -11 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 6 201 -5 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 8 201 -10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 11 201 -10 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 9 201 -9 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 16 201 -12 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 11 201 -16 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 7 201 -3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 run setblock 4 209 -16 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 9 209 -17 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 10 209 -17 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 10 209 -16 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 11 207 -2 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 12 207 -2 minecraft:short_grass keep
return 3
