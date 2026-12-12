# 구역 건설 (normal0_5, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -60 19 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -60 0 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -60 19 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -60 18 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -41 18 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -59 18 208 -42 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -59 18 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 205 -56 0 206 -53 minecraft:calcite
execute if score #zs room matches 2 run fill 0 210 -44 0 210 -42 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 204 -56 0 206 -52 minecraft:calcite
execute if score #zs room matches 2 run fill 0 208 -52 0 210 -50 minecraft:diorite
execute if score #zs room matches 2 run fill 19 208 -50 19 208 -47 minecraft:prismarine
execute if score #zs room matches 2 run fill 19 209 -58 19 210 -55 minecraft:prismarine
execute if score #zs room matches 2 run fill 14 209 -60 17 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 15 210 -60 16 210 -60 minecraft:diorite
execute if score #zs room matches 2 run fill 12 208 -60 14 209 -60 minecraft:prismarine
execute if score #zs room matches 2 run fill 3 209 -60 3 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 3 207 -60 4 210 -60 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill 13 205 -60 16 207 -60 minecraft:prismarine
execute if score #zs room matches 2 run fill 3 204 -41 7 206 -41 minecraft:diorite
execute if score #zs room matches 2 run fill 6 204 -41 10 205 -41 minecraft:calcite
execute if score #zs room matches 2 run fill 11 210 -41 16 210 -41 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 11 204 -41 16 205 -41 minecraft:prismarine
execute if score #zs room matches 2 run fill 8 209 -41 12 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -60 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -60 18 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -41 18 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -59 18 210 -42 minecraft:air
execute if score #zs room matches 2 run fill 8 201 -45 14 201 -45 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -44 7 201 -43 minecraft:podzol
execute if score #zs room matches 2 run fill 14 201 -44 15 201 -42 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -42 6 201 -42 minecraft:podzol
execute if score #zs room matches 2 run fill 8 201 -44 13 201 -42 minecraft:dirt
execute if score #zs room matches 2 run fill 8 202 -44 13 202 -42 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -42 7 201 -42 minecraft:dirt
execute if score #zs room matches 2 run fill 7 202 -42 7 202 -42 minecraft:podzol
execute if score #zs room matches 2 run fill 10 201 -59 11 206 -59 minecraft:calcite
execute if score #zs room matches 2 run fill 10 207 -59 11 207 -59 minecraft:podzol
execute if score #zs room matches 2 run fill 12 201 -59 13 206 -59 minecraft:diorite
execute if score #zs room matches 2 run fill 12 207 -59 13 207 -59 minecraft:podzol
execute if score #zs room matches 2 run fill 15 199 -57 15 199 -56 minecraft:clay
execute if score #zs room matches 2 run fill 15 200 -57 15 200 -56 minecraft:water
execute if score #zs room matches 2 run fill 9 199 -56 14 199 -55 minecraft:clay
execute if score #zs room matches 2 run fill 9 200 -56 14 200 -55 minecraft:water
execute if score #zs room matches 2 run fill 16 199 -56 16 199 -56 minecraft:clay
execute if score #zs room matches 2 run fill 16 200 -56 16 200 -56 minecraft:water
execute if score #zs room matches 2 run fill 16 200 -57 17 200 -57 minecraft:sand
execute if score #zs room matches 2 run fill 17 200 -56 17 200 -56 minecraft:sand
execute if score #zs room matches 2 positioned 16 201 -50 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 2 positioned 13 203 -44 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 5 201 -45 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 3 201 -50 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 6 201 -44 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 8 201 -48 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 18 201 -45 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 18 201 -48 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 18 201 -50 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 8 201 -48 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 4 201 -59 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 run setblock 10 208 -59 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 11 208 -59 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 12 208 -59 minecraft:birch_leaves[persistent=true] keep
return 3
