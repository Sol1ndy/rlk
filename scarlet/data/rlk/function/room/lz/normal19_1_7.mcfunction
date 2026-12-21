# 구역 건설 (normal19_1, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -10 200 -17 -9 200 -14 minecraft:moss_block
execute if score #zs room matches 2 run fill -8 200 -14 -7 200 -11 minecraft:gravel
execute if score #zs room matches 2 run fill -12 200 -11 -10 200 -8 minecraft:gravel
execute if score #zs room matches 2 run fill -20 210 -9 -20 210 -5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 201 -10 -20 203 -10 minecraft:calcite
execute if score #zs room matches 2 run fill -20 210 -3 -20 210 -2 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 209 -12 -20 210 -11 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 205 -15 -1 206 -13 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 207 -5 -1 210 -2 minecraft:calcite
execute if score #zs room matches 2 run fill -1 210 -2 -1 210 -2 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 201 -5 -1 201 -5 minecraft:prismarine
execute if score #zs room matches 2 run fill -1 204 -14 -1 205 -9 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 210 -11 -1 210 -10 minecraft:calcite
execute if score #zs room matches 2 run fill -17 201 -20 -14 203 -20 minecraft:prismarine
execute if score #zs room matches 2 run fill -17 209 -20 -13 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -7 210 -20 -3 210 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -8 209 -20 -7 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -9 210 -20 -9 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -16 209 -1 -15 209 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -8 209 -1 -3 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -10 201 -1 -7 203 -1 minecraft:diorite
execute if score #zs room matches 2 run fill -17 210 -1 -14 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -7 207 -1 -5 207 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -18 208 -1 -14 209 -1 minecraft:calcite
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -8 201 -19 -2 201 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -7 201 -17 -2 201 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -15 -2 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 -14 -2 201 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 -13 -2 201 -13 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 -10 -2 201 -10 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 -9 -4 201 -9 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 -8 -5 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 -6 -4 201 -3 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 -2 -2 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 -9 -2 201 -9 minecraft:dirt
execute if score #zs room matches 2 run fill -3 202 -9 -2 202 -9 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 -8 -3 201 -8 minecraft:dirt
execute if score #zs room matches 2 run fill -4 202 -8 -3 202 -8 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 -7 -4 201 -7 minecraft:dirt
execute if score #zs room matches 2 run fill -4 202 -7 -4 202 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 -6 -3 201 -3 minecraft:dirt
execute if score #zs room matches 2 run fill -3 202 -6 -3 202 -3 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 -3 -2 201 -3 minecraft:dirt
execute if score #zs room matches 2 run fill -2 202 -3 -2 202 -3 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 -8 -2 202 -4 minecraft:dirt
execute if score #zs room matches 2 run fill -2 203 -8 -2 203 -4 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 -7 -3 202 -7 minecraft:dirt
execute if score #zs room matches 2 run fill -3 203 -7 -3 203 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -5 199 -13 -4 199 -10 minecraft:clay
execute if score #zs room matches 2 run fill -5 200 -13 -4 200 -10 minecraft:water
execute if score #zs room matches 2 run fill -3 199 -12 -2 199 -11 minecraft:clay
execute if score #zs room matches 2 run fill -3 200 -12 -2 200 -11 minecraft:water
execute if score #zs room matches 2 run setblock -5 200 -10 minecraft:seagrass
execute if score #zs room matches 2 positioned -11 201 -16 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 2 positioned -16 201 -17 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 2 positioned -2 202 -13 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -15 201 -18 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -13 201 -4 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -7 201 -5 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -17 201 -18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -17 201 -17 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -6 201 -14 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -2 202 -2 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -10 201 -4 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -4 202 -18 run function rlk:room/prop/p_grass
return 3
