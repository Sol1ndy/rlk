# 구역 건설 (first1_1, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 5 200 -14 6 200 -13 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 0 204 -15 0 206 -13 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 202 -19 0 202 -15 minecraft:diorite
execute if score #zs room matches 2 run fill 0 210 -13 0 210 -11 minecraft:prismarine
execute if score #zs room matches 2 run fill 0 202 -1 0 203 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 205 -6 0 207 -4 minecraft:prismarine
execute if score #zs room matches 2 run fill 19 210 -9 19 210 -4 minecraft:calcite
execute if score #zs room matches 2 run fill 19 201 -15 19 202 -12 minecraft:diorite
execute if score #zs room matches 2 run fill 19 209 -11 19 210 -11 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill 19 205 -9 19 206 -5 minecraft:diorite
execute if score #zs room matches 2 run fill 19 207 -5 19 210 -2 minecraft:calcite
execute if score #zs room matches 2 run fill 5 207 -20 9 208 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 4 210 -20 8 210 -20 minecraft:calcite
execute if score #zs room matches 2 run fill 2 202 -20 5 202 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 14 202 -20 18 205 -20 minecraft:prismarine
execute if score #zs room matches 2 run fill 7 210 -20 8 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 209 -20 1 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 11 208 -1 11 208 -1 minecraft:calcite
execute if score #zs room matches 2 run fill 6 204 -1 8 205 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 8 208 -1 13 210 -1 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill 2 209 -1 5 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 2 201 -1 6 201 -1 minecraft:calcite
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 5 201 -6 5 201 -5 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -5 13 201 -5 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 -4 4 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 14 201 -4 14 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -4 13 201 -4 minecraft:dirt
execute if score #zs room matches 2 run fill 5 202 -4 13 202 -4 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -3 6 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 5 202 -3 6 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 12 201 -3 13 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 12 202 -3 13 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -3 11 202 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 7 203 -3 11 203 -2 minecraft:podzol
execute if score #zs room matches 2 positioned 17 201 -5 run function rlk:room/prop/fo_crates
execute if score #zs room matches 2 positioned 8 201 -17 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 4 201 -14 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 16 201 -17 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 5 201 -11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 16 201 -18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 3 201 -4 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 11 201 -10 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 12 201 -6 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 12 201 -15 run function rlk:room/prop/fo_flower
return 3
