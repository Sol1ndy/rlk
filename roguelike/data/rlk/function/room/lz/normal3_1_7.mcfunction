# 구역 건설 (normal3_1, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 8 200 10 11 200 11 minecraft:moss_block
execute if score #zs room matches 2 run fill 7 200 7 11 200 9 minecraft:gravel
execute if score #zs room matches 2 run fill 0 205 7 0 206 9 minecraft:calcite
execute if score #zs room matches 2 run fill 0 207 11 0 210 14 minecraft:prismarine
execute if score #zs room matches 2 run fill 0 202 6 0 204 8 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill 19 202 6 19 205 11 minecraft:diorite
execute if score #zs room matches 2 run fill 19 208 17 19 209 17 minecraft:prismarine
execute if score #zs room matches 2 run fill 19 209 10 19 210 15 minecraft:prismarine
execute if score #zs room matches 2 run fill 19 210 17 19 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 209 15 19 210 16 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 10 207 0 13 209 0 minecraft:calcite
execute if score #zs room matches 2 run fill 0 207 0 0 209 0 minecraft:calcite
execute if score #zs room matches 2 run fill 15 201 0 15 201 0 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill 1 201 0 5 201 0 minecraft:prismarine
execute if score #zs room matches 2 run fill 8 201 19 13 203 19 minecraft:prismarine
execute if score #zs room matches 2 run fill 2 209 19 7 210 19 minecraft:diorite
execute if score #zs room matches 2 run fill 7 202 19 11 204 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 1 201 11 5 201 11 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 12 1 201 12 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 12 5 201 13 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 13 4 201 13 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 14 3 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 12 4 201 12 minecraft:dirt
execute if score #zs room matches 2 run fill 2 202 12 4 202 12 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 13 3 201 13 minecraft:dirt
execute if score #zs room matches 2 run fill 1 202 13 3 202 13 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 14 2 201 14 minecraft:dirt
execute if score #zs room matches 2 run fill 1 202 14 2 202 14 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 15 2 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill 2 202 15 2 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 15 1 202 18 minecraft:dirt
execute if score #zs room matches 2 run fill 1 203 15 1 203 18 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 8 4 205 9 minecraft:calcite
execute if score #zs room matches 2 run fill 3 206 8 4 206 9 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 4 1 207 5 minecraft:calcite
execute if score #zs room matches 2 run fill 1 208 4 1 208 5 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 3 1 207 3 minecraft:diorite
execute if score #zs room matches 2 run fill 1 208 3 1 208 3 minecraft:podzol
execute if score #zs room matches 2 positioned 1 202 11 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 2 positioned 10 201 4 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 10 201 10 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 18 201 6 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 4 203 12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 4 202 11 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 9 201 16 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 13 201 17 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 14 201 6 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 11 201 11 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 3 201 2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 run setblock 4 207 8 minecraft:short_grass keep
return 3
