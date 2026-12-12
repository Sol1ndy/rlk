# 구역 건설 (normal2_4, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 205 -10 0 206 -7 minecraft:diorite
execute if score #zs room matches 2 run fill 0 210 -6 0 210 -4 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 -5 0 210 -5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 205 -15 0 208 -15 minecraft:diorite
execute if score #zs room matches 2 run fill 19 209 -15 19 209 -14 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 210 -6 19 210 -2 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 210 -13 19 210 -10 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 209 -9 19 210 -5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 209 -8 19 210 -3 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 11 210 -20 12 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 6 207 -20 6 207 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 209 -20 1 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 8 203 -20 9 206 -20 minecraft:prismarine
execute if score #zs room matches 2 run fill 2 203 -20 5 204 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 1 205 -20 1 205 -20 minecraft:calcite
execute if score #zs room matches 2 run fill 4 203 -1 5 204 -1 minecraft:diorite
execute if score #zs room matches 2 run fill 7 207 -1 11 208 -1 minecraft:calcite
execute if score #zs room matches 2 run fill 10 210 -1 11 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 16 210 -1 16 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 5 206 -1 9 206 -1 minecraft:prismarine
execute if score #zs room matches 2 run fill 14 210 -1 14 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 8 201 -19 14 201 -19 minecraft:podzol
execute if score #zs room matches 2 run fill 8 201 -18 13 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -17 7 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -11 5 201 -11 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -10 5 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -8 1 201 -8 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 -7 4 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 -6 3 201 -5 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 -4 3 201 -4 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -10 4 201 -9 minecraft:dirt
execute if score #zs room matches 2 run fill 1 202 -10 4 202 -9 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 -8 4 201 -8 minecraft:dirt
execute if score #zs room matches 2 run fill 2 202 -8 4 202 -8 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 -7 3 201 -7 minecraft:dirt
execute if score #zs room matches 2 run fill 2 202 -7 3 202 -7 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -7 1 207 -7 minecraft:calcite
execute if score #zs room matches 2 run fill 1 208 -7 1 208 -7 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -4 1 207 -4 minecraft:calcite
execute if score #zs room matches 2 run fill 1 208 -4 1 208 -4 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -6 1 207 -5 minecraft:diorite
execute if score #zs room matches 2 run fill 1 208 -6 1 208 -5 minecraft:podzol
execute if score #zs room matches 2 run fill 0 186 -20 5 199 -13 minecraft:stone
execute if score #zs room matches 3 run fill 1 186 -19 4 186 -14 minecraft:clay
execute if score #zs room matches 3 run fill 1 187 -19 4 188 -14 minecraft:water
execute if score #zs room matches 3 run fill 1 189 -19 4 201 -14 minecraft:air
execute if score #zs room matches 3 positioned 12 202 -16 run function rlk:room/prop/fo_rock
execute if score #zs room matches 3 positioned 3 203 -8 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 3 positioned 16 201 -5 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 3 positioned 2 202 -11 run function rlk:room/prop/fo_bench
execute if score #zs room matches 3 positioned 15 201 -14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 3 positioned 9 202 -18 run function rlk:room/prop/fo_white
execute if score #zs room matches 3 positioned 8 201 -8 run function rlk:room/prop/fo_white
execute if score #zs room matches 3 positioned 3 202 -5 run function rlk:room/prop/fo_flower
execute if score #zs room matches 3 positioned 10 202 -19 run function rlk:room/prop/fo_white
execute if score #zs room matches 3 positioned 13 201 -9 run function rlk:room/prop/fo_flower
execute if score #zs room matches 3 positioned 18 201 -14 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned 5 201 -6 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned 15 201 -17 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 run setblock 1 209 -6 minecraft:short_grass keep
execute if score #zs room matches 3 run setblock 1 209 -5 minecraft:short_grass keep
execute if score #zs room matches 3 run setblock 1 209 -4 minecraft:short_grass keep
return 4
