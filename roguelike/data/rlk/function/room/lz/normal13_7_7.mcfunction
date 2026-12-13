# 구역 건설 (normal13_7, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -60 -1 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -60 -20 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -60 -1 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -60 -2 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -41 -2 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -59 -2 208 -42 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -59 -2 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -11 200 -54 -9 200 -52 minecraft:gravel
execute if score #zs room matches 2 run fill -10 200 -52 -8 200 -50 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -6 200 -58 -2 200 -55 minecraft:gravel
execute if score #zs room matches 2 run fill -16 200 -54 -14 200 -53 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 209 -43 -20 210 -41 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 208 -54 -20 210 -49 minecraft:prismarine
execute if score #zs room matches 2 run fill -20 209 -49 -20 210 -45 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 -55 -20 210 -51 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 206 -43 -20 208 -41 minecraft:calcite
execute if score #zs room matches 2 run fill -20 207 -58 -20 207 -57 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 209 -50 -1 210 -48 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 210 -54 -1 210 -53 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 206 -53 -1 206 -51 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 206 -50 -1 208 -48 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 201 -48 -1 201 -43 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 209 -54 -1 210 -51 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -14 210 -60 -13 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -2 204 -60 -2 204 -60 minecraft:moss_block
execute if score #zs room matches 2 run fill -17 209 -60 -16 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -5 201 -60 -1 204 -60 minecraft:calcite
execute if score #zs room matches 2 run fill -17 210 -60 -12 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -13 210 -60 -13 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -16 210 -41 -12 210 -41 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -14 209 -41 -9 210 -41 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill -17 205 -41 -13 208 -41 minecraft:diorite
execute if score #zs room matches 2 run fill -16 201 -41 -12 201 -41 minecraft:moss_block
execute if score #zs room matches 2 run fill -3 203 -41 -1 205 -41 minecraft:calcite
execute if score #zs room matches 2 run fill -20 210 -60 -20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -41 -2 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -59 -2 210 -42 minecraft:air
execute if score #zs room matches 2 run fill -19 201 -54 -18 201 -42 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -46 -17 201 -43 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -59 -13 205 -59 minecraft:calcite
execute if score #zs room matches 2 run fill -14 206 -59 -13 206 -59 minecraft:podzol
execute if score #zs room matches 2 run fill -12 201 -58 -9 205 -58 minecraft:calcite
execute if score #zs room matches 2 run fill -12 206 -58 -9 206 -58 minecraft:podzol
execute if score #zs room matches 2 run fill -12 201 -59 -9 205 -59 minecraft:diorite
execute if score #zs room matches 2 run fill -12 206 -59 -9 206 -59 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -58 -13 205 -58 minecraft:diorite
execute if score #zs room matches 2 run fill -14 206 -58 -13 206 -58 minecraft:podzol
execute if score #zs room matches 2 run fill -5 199 -59 -4 199 -54 minecraft:clay
execute if score #zs room matches 2 run fill -5 200 -59 -4 200 -54 minecraft:water
execute if score #zs room matches 2 run fill -4 199 -46 -2 199 -42 minecraft:clay
execute if score #zs room matches 2 run fill -4 200 -46 -2 200 -42 minecraft:water
execute if score #zs room matches 2 run fill -2 200 -47 -2 200 -47 minecraft:sand
execute if score #zs room matches 2 run setblock -4 200 -58 minecraft:seagrass
execute if score #zs room matches 2 run setblock -4 200 -44 minecraft:seagrass
execute if score #zs room matches 2 positioned -19 202 -44 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 2 positioned -15 201 -55 run function rlk:room/prop/fo_ruin_x
execute if score #zs room matches 2 positioned -10 201 -48 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -15 201 -53 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -10 201 -53 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -11 201 -48 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -14 201 -53 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -7 201 -46 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -5 201 -45 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -17 201 -54 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 run setblock -14 207 -59 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -14 207 -58 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -13 207 -59 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -13 207 -58 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -12 207 -59 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -11 207 -59 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -9 207 -59 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -9 207 -58 minecraft:birch_leaves[persistent=true] keep
return 3
