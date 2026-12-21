# 구역 건설 (boss3_1, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -3 200 -6 -2 200 -5 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 209 -10 -20 210 -7 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 205 -7 -20 205 -6 minecraft:calcite
execute if score #zs room matches 2 run fill -20 209 -19 -20 210 -19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 210 -19 -1 210 -14 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 203 -14 -1 204 -13 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 209 -15 -1 210 -11 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 202 -18 -1 202 -14 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 209 -6 -1 210 -5 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -13 210 -20 -11 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -11 204 -20 -10 206 -20 minecraft:calcite
execute if score #zs room matches 2 run fill -11 201 -20 -8 204 -20 minecraft:diorite
execute if score #zs room matches 2 run fill -11 206 -20 -6 208 -20 minecraft:calcite
execute if score #zs room matches 2 run fill -12 205 -1 -8 207 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -16 206 -1 -15 207 -1 minecraft:calcite
execute if score #zs room matches 2 run fill -15 201 -1 -15 204 -1 minecraft:diorite
execute if score #zs room matches 2 run fill -20 204 -1 -20 204 -1 minecraft:prismarine
execute if score #zs room matches 2 run fill -4 209 -1 -2 210 -1 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill -19 203 -1 -18 205 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 201 -19 -17 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -18 -15 201 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -17 -14 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 -16 -13 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 -15 -15 201 -8 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -10 -16 201 -8 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -9 -17 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -16 -17 201 -10 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -16 -17 202 -10 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -15 -16 201 -11 minecraft:dirt
execute if score #zs room matches 2 run fill -16 202 -15 -16 202 -11 minecraft:podzol
execute if score #zs room matches 2 run fill -12 199 -17 -7 199 -16 minecraft:clay
execute if score #zs room matches 2 run fill -12 200 -17 -7 200 -16 minecraft:water
execute if score #zs room matches 2 run fill -12 199 -15 -9 199 -15 minecraft:clay
execute if score #zs room matches 2 run fill -12 200 -15 -9 200 -15 minecraft:water
execute if score #zs room matches 2 run fill -19 199 -6 -16 199 -5 minecraft:clay
execute if score #zs room matches 2 run fill -19 200 -6 -16 200 -5 minecraft:water
execute if score #zs room matches 2 run fill -19 199 -4 -17 199 -4 minecraft:clay
execute if score #zs room matches 2 run fill -19 200 -4 -17 200 -4 minecraft:water
execute if score #zs room matches 2 run fill -12 200 -18 -12 200 -18 minecraft:sand
execute if score #zs room matches 2 run fill -9 200 -18 -9 200 -18 minecraft:sand
execute if score #zs room matches 2 run fill -13 200 -17 -13 200 -17 minecraft:sand
execute if score #zs room matches 2 run fill -16 200 -7 -15 200 -7 minecraft:sand
execute if score #zs room matches 2 run fill -15 200 -6 -15 200 -4 minecraft:sand
execute if score #zs room matches 2 run fill -16 200 -4 -16 200 -3 minecraft:sand
execute if score #zs room matches 2 run fill -19 200 -3 -17 200 -3 minecraft:sand
execute if score #zs room matches 2 run setblock -19 200 -6 minecraft:seagrass
execute if score #zs room matches 2 run setblock -18 200 -4 minecraft:seagrass
execute if score #zs room matches 2 run setblock -12 200 -15 minecraft:seagrass
execute if score #zs room matches 2 positioned -19 203 -13 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 2 positioned -12 201 -2 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 2 positioned -4 201 -11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -8 201 -6 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -12 201 -8 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -16 201 -19 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -5 201 -12 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -11 201 -18 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -13 201 -9 run function rlk:room/prop/fo_white
return 3
