# 구역 건설 (first2_3, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -20 -60 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 -20 -41 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -20 -42 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -1 -42 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -19 -42 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -59 209 -19 -42 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -56 200 -6 -54 200 -5 minecraft:calcite
execute if score #zs room matches 2 run fill -60 209 -8 -60 210 -5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -60 209 -17 -60 210 -12 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -60 207 -17 -60 209 -12 minecraft:moss_block
execute if score #zs room matches 2 run fill -60 209 -9 -60 210 -4 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -41 208 -20 -41 208 -18 minecraft:calcite
execute if score #zs room matches 2 run fill -41 202 -13 -41 204 -9 minecraft:calcite
execute if score #zs room matches 2 run fill -41 210 -2 -41 210 -1 minecraft:calcite
execute if score #zs room matches 2 run fill -41 201 -15 -41 204 -13 minecraft:calcite
execute if score #zs room matches 2 run fill -50 210 -20 -49 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -46 209 -20 -42 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -57 201 -20 -52 201 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -42 206 -20 -42 207 -20 minecraft:calcite
execute if score #zs room matches 2 run fill -50 202 -20 -46 202 -20 minecraft:prismarine
execute if score #zs room matches 2 run fill -45 203 -1 -42 205 -1 minecraft:diorite
execute if score #zs room matches 2 run fill -45 203 -1 -43 206 -1 minecraft:calcite
execute if score #zs room matches 2 run fill -55 209 -1 -51 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -45 209 -1 -41 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -58 203 -1 -53 204 -1 minecraft:calcite
execute if score #zs room matches 2 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -41 210 -20 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -20 -42 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -1 -42 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -19 -42 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -59 201 -19 -56 201 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -55 201 -18 -55 201 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -56 201 -17 -56 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill -54 201 -17 -54 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -53 201 -15 -53 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -57 201 -14 -56 201 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -58 201 -13 -58 201 -8 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 -10 -59 201 -8 minecraft:podzol
execute if score #zs room matches 2 run fill -42 201 -7 -42 201 -6 minecraft:podzol
execute if score #zs room matches 2 run fill -44 201 -6 -43 201 -6 minecraft:podzol
execute if score #zs room matches 2 run fill -44 201 -5 -44 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 -17 -57 201 -15 minecraft:dirt
execute if score #zs room matches 2 run fill -59 202 -17 -57 202 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -56 201 -16 -56 201 -15 minecraft:dirt
execute if score #zs room matches 2 run fill -56 202 -16 -56 202 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 -14 -58 201 -14 minecraft:dirt
execute if score #zs room matches 2 run fill -59 202 -14 -58 202 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 -13 -59 201 -11 minecraft:dirt
execute if score #zs room matches 2 run fill -59 202 -13 -59 202 -11 minecraft:podzol
execute if score #zs room matches 2 run fill -43 201 -5 -42 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill -43 202 -5 -42 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -44 201 -19 -42 206 -19 minecraft:calcite
execute if score #zs room matches 2 run fill -44 207 -19 -42 207 -19 minecraft:podzol
execute if score #zs room matches 2 run fill -44 201 -18 -42 206 -18 minecraft:diorite
execute if score #zs room matches 2 run fill -44 207 -18 -42 207 -18 minecraft:podzol
execute if score #zs room matches 2 positioned -57 201 -6 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 2 positioned -48 201 -14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -56 201 -6 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -45 201 -14 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -43 201 -14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -59 203 -16 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -42 203 -4 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -51 201 -9 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -54 201 -5 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -57 202 -19 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -44 202 -2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 run setblock -44 208 -18 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -43 208 -18 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -42 208 -18 minecraft:birch_leaves[persistent=true] keep
return 3
