# 구역 건설 (normal19_7, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -60 -1 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -60 -20 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -60 -1 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -60 -2 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -41 -2 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -59 -2 208 -42 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -59 -2 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -5 200 -59 -4 200 -56 minecraft:moss_block
execute if score #zs room matches 2 run fill -16 200 -53 -13 200 -51 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -20 210 -46 -20 210 -41 minecraft:calcite
execute if score #zs room matches 2 run fill -20 202 -55 -20 204 -51 minecraft:calcite
execute if score #zs room matches 2 run fill -20 210 -48 -20 210 -43 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 205 -49 -20 208 -49 minecraft:diorite
execute if score #zs room matches 2 run fill -1 209 -58 -1 210 -55 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 210 -49 -1 210 -45 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 210 -59 -1 210 -59 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 209 -46 -1 210 -42 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 203 -58 -1 203 -57 minecraft:calcite
execute if score #zs room matches 2 run fill -10 209 -60 -6 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -6 207 -60 -4 210 -60 minecraft:diorite
execute if score #zs room matches 2 run fill -1 210 -60 -1 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -6 209 -41 -4 210 -41 minecraft:prismarine
execute if score #zs room matches 2 run fill -5 208 -41 -5 208 -41 minecraft:diorite
execute if score #zs room matches 2 run fill -15 209 -41 -15 210 -41 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -4 202 -41 -2 204 -41 minecraft:calcite
execute if score #zs room matches 2 run fill -20 210 -60 -20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -41 -2 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -59 -2 210 -42 minecraft:air
execute if score #zs room matches 2 run fill -14 201 -45 -6 201 -45 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -44 -15 201 -42 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -44 -6 201 -42 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -43 -17 201 -43 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 -43 -5 201 -43 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -44 -7 201 -44 minecraft:dirt
execute if score #zs room matches 2 run fill -14 202 -44 -7 202 -44 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -43 -10 201 -42 minecraft:dirt
execute if score #zs room matches 2 run fill -14 202 -43 -10 202 -42 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 -42 -7 207 -42 minecraft:calcite
execute if score #zs room matches 2 run fill -9 208 -42 -7 208 -42 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 -43 -7 207 -43 minecraft:diorite
execute if score #zs room matches 2 run fill -9 208 -43 -7 208 -43 minecraft:podzol
execute if score #zs room matches 2 run fill -6 199 -56 -2 199 -55 minecraft:clay
execute if score #zs room matches 2 run fill -6 200 -56 -2 200 -55 minecraft:water
execute if score #zs room matches 2 run fill -5 199 -54 -2 199 -54 minecraft:clay
execute if score #zs room matches 2 run fill -5 200 -54 -2 200 -54 minecraft:water
execute if score #zs room matches 2 run fill -2 199 -53 -2 199 -48 minecraft:clay
execute if score #zs room matches 2 run fill -2 200 -53 -2 200 -48 minecraft:water
execute if score #zs room matches 2 run fill -7 200 -57 -2 200 -57 minecraft:sand
execute if score #zs room matches 2 run fill -7 200 -56 -7 200 -55 minecraft:sand
execute if score #zs room matches 2 run fill -2 200 -47 -2 200 -47 minecraft:sand
execute if score #zs room matches 2 run setblock -5 200 -54 minecraft:seagrass
execute if score #zs room matches 2 run setblock -4 200 -56 minecraft:seagrass
execute if score #zs room matches 2 run setblock -4 200 -54 minecraft:seagrass
execute if score #zs room matches 2 run setblock -2 200 -52 minecraft:seagrass
execute if score #zs room matches 2 positioned -14 201 -55 run function rlk:room/prop/fo_tree_c
execute if score #zs room matches 2 positioned -3 201 -42 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -8 201 -46 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -11 201 -52 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -19 201 -52 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -6 201 -59 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -11 203 -43 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -13 201 -52 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -7 201 -48 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -14 202 -45 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -13 201 -53 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 run setblock -9 209 -43 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -9 209 -42 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -8 209 -43 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -7 209 -43 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -7 209 -42 minecraft:birch_leaves[persistent=true] keep
return 3
