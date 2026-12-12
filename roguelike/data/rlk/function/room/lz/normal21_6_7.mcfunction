# 구역 건설 (normal21_6, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -60 -1 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -60 -20 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -60 -1 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -60 -2 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -41 -2 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -59 -2 208 -42 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -59 -2 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -10 200 -52 -6 200 -50 minecraft:moss_block
execute if score #zs room matches 2 run fill -4 200 -44 -2 200 -43 minecraft:calcite
execute if score #zs room matches 2 run fill -20 210 -46 -20 210 -41 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 209 -45 -20 210 -43 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 -52 -20 210 -52 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 209 -54 -20 210 -49 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 202 -42 -1 203 -42 minecraft:calcite
execute if score #zs room matches 2 run fill -1 201 -42 -1 201 -42 minecraft:calcite
execute if score #zs room matches 2 run fill -1 201 -57 -1 203 -52 minecraft:prismarine
execute if score #zs room matches 2 run fill -9 209 -60 -5 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -14 210 -60 -9 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -7 210 -60 -3 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -12 201 -41 -10 201 -41 minecraft:moss_block
execute if score #zs room matches 2 run fill -5 206 -41 -3 207 -41 minecraft:diorite
execute if score #zs room matches 2 run fill -11 209 -41 -11 209 -41 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 210 -60 -20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -41 -2 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -59 -2 210 -42 minecraft:air
execute if score #zs room matches 2 run fill -19 201 -44 -17 201 -44 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -43 -17 201 -42 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -43 -18 201 -42 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -43 -18 202 -42 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 -59 -13 205 -59 minecraft:calcite
execute if score #zs room matches 2 run fill -13 206 -59 -13 206 -59 minecraft:podzol
execute if score #zs room matches 2 run fill -12 201 -59 -8 205 -59 minecraft:diorite
execute if score #zs room matches 2 run fill -12 206 -59 -8 206 -59 minecraft:podzol
execute if score #zs room matches 2 run fill -14 199 -56 -9 199 -55 minecraft:clay
execute if score #zs room matches 2 run fill -14 200 -56 -9 200 -55 minecraft:water
execute if score #zs room matches 2 run setblock -11 200 -55 minecraft:seagrass
execute if score #zs room matches 2 positioned -5 201 -56 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 2 positioned -5 201 -48 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 2 positioned -2 201 -53 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 2 positioned -17 201 -47 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -19 201 -58 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -7 201 -44 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -13 201 -43 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -4 201 -56 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -16 201 -49 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -18 201 -46 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -3 201 -57 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -13 201 -44 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 run setblock -12 207 -59 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -11 207 -59 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -8 207 -59 minecraft:short_grass keep
return 3
