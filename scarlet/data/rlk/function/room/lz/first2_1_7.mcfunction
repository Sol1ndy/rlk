# 구역 건설 (first2_1, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -13 200 14 -11 200 16 minecraft:gravel
execute if score #zs room matches 2 run fill -19 200 12 -18 200 14 minecraft:calcite
execute if score #zs room matches 2 run fill -14 200 10 -11 200 13 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 210 12 -20 210 17 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 207 15 -20 207 19 minecraft:diorite
execute if score #zs room matches 2 run fill -20 209 1 -20 210 3 minecraft:calcite
execute if score #zs room matches 2 run fill -1 202 5 -1 203 5 minecraft:calcite
execute if score #zs room matches 2 run fill -1 204 2 -1 206 4 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 209 8 -1 210 11 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 210 3 -1 210 6 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -16 209 0 -16 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -10 209 0 -8 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 209 0 -17 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -14 202 19 -10 203 19 minecraft:calcite
execute if score #zs room matches 2 run fill -4 203 19 -1 205 19 minecraft:prismarine
execute if score #zs room matches 2 run fill -19 204 19 -16 206 19 minecraft:calcite
execute if score #zs room matches 2 run fill -9 209 19 -9 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -5 201 12 -3 201 13 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 13 -2 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 14 -5 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 15 -14 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 15 -6 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 16 -15 201 16 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 16 -9 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 17 -15 201 17 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 17 -13 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -8 201 17 -8 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 17 -2 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 14 -3 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -4 202 14 -3 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 15 -5 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -5 202 15 -5 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -8 201 16 -6 201 16 minecraft:dirt
execute if score #zs room matches 2 run fill -8 202 16 -6 202 16 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 16 -2 201 16 minecraft:dirt
execute if score #zs room matches 2 run fill -2 202 16 -2 202 16 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 17 -16 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 17 -16 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -7 201 17 -6 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -7 202 17 -6 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 18 -15 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -15 202 18 -15 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 3 -8 207 4 minecraft:calcite
execute if score #zs room matches 2 run fill -9 208 3 -8 208 4 minecraft:podzol
execute if score #zs room matches 2 run fill -15 199 3 -14 199 3 minecraft:clay
execute if score #zs room matches 2 run fill -15 200 3 -14 200 3 minecraft:water
execute if score #zs room matches 2 run fill -14 199 4 -12 199 5 minecraft:clay
execute if score #zs room matches 2 run fill -14 200 4 -12 200 5 minecraft:water
execute if score #zs room matches 2 run fill -16 200 2 -15 200 2 minecraft:sand
execute if score #zs room matches 2 run fill -13 200 2 -13 200 3 minecraft:sand
execute if score #zs room matches 2 run fill -16 200 3 -16 200 3 minecraft:sand
execute if score #zs room matches 2 run fill -12 200 3 -12 200 3 minecraft:sand
execute if score #zs room matches 2 run fill -11 200 4 -11 200 5 minecraft:sand
execute if score #zs room matches 2 run setblock -14 200 4 minecraft:seagrass
execute if score #zs room matches 2 run setblock -14 200 5 minecraft:seagrass
execute if score #zs room matches 2 positioned -19 201 3 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 2 positioned -4 201 4 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 2 positioned -16 203 17 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -11 201 13 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -13 202 17 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -19 201 11 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -19 203 17 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -10 201 16 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -15 201 11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -8 201 11 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -3 201 4 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -2 203 16 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 run setblock -9 209 3 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -9 209 4 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -8 209 4 minecraft:short_grass keep
return 3
