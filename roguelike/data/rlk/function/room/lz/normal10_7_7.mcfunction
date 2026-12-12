# 구역 건설 (normal10_7, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -60 -1 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -60 -20 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -60 -1 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -60 -2 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -41 -2 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -59 -2 208 -42 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -59 -2 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -13 200 -54 -12 200 -51 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -20 208 -56 -20 208 -55 minecraft:diorite
execute if score #zs room matches 2 run fill -20 202 -48 -20 205 -46 minecraft:diorite
execute if score #zs room matches 2 run fill -20 206 -60 -20 209 -59 minecraft:calcite
execute if score #zs room matches 2 run fill -1 210 -49 -1 210 -47 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 202 -58 -1 204 -56 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 201 -51 -1 204 -47 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 203 -49 -1 205 -48 minecraft:diorite
execute if score #zs room matches 2 run fill -7 201 -60 -6 204 -60 minecraft:calcite
execute if score #zs room matches 2 run fill -18 208 -60 -17 208 -60 minecraft:calcite
execute if score #zs room matches 2 run fill -5 208 -60 -1 210 -60 minecraft:diorite
execute if score #zs room matches 2 run fill -16 210 -41 -11 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -8 205 -41 -4 207 -41 minecraft:diorite
execute if score #zs room matches 2 run fill -7 210 -41 -2 210 -41 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill -12 209 -41 -8 210 -41 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 -60 -20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -41 -2 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -59 -2 210 -42 minecraft:air
execute if score #zs room matches 2 run fill -19 201 -59 -14 201 -59 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -58 -14 201 -55 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 -57 -13 201 -55 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -54 -15 201 -54 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -53 -18 201 -53 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -52 -18 201 -52 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -47 -18 201 -46 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -46 -17 201 -42 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -58 -15 201 -55 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -58 -15 202 -55 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -54 -18 201 -54 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -54 -18 202 -54 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -45 -18 201 -42 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -45 -18 202 -42 minecraft:podzol
execute if score #zs room matches 2 run fill -2 199 -51 -2 199 -44 minecraft:clay
execute if score #zs room matches 2 run fill -2 200 -51 -2 200 -44 minecraft:water
execute if score #zs room matches 2 run fill -4 199 -46 -3 199 -44 minecraft:clay
execute if score #zs room matches 2 run fill -4 200 -46 -3 200 -44 minecraft:water
execute if score #zs room matches 2 run fill -2 200 -52 -2 200 -52 minecraft:sand
execute if score #zs room matches 2 run fill -4 200 -43 -2 200 -43 minecraft:sand
execute if score #zs room matches 2 run setblock -2 200 -47 minecraft:seagrass
execute if score #zs room matches 2 positioned -7 201 -59 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 2 positioned -10 201 -46 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -17 201 -52 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -9 201 -50 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -14 201 -52 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -2 201 -43 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -17 202 -42 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -18 203 -54 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -13 201 -46 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned -4 201 -56 run function rlk:room/prop/fo_tree_b
return 3
