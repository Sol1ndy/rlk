# 구역 건설 (normal12_1, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -16 200 4 -14 200 6 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 210 7 -20 210 11 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 16 -20 210 16 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 208 1 -20 210 6 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 209 13 -1 210 13 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 209 5 -1 210 8 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 210 12 -1 210 12 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 207 2 -1 207 7 minecraft:calcite
execute if score #zs room matches 2 run fill -20 203 0 -16 205 0 minecraft:moss_block
execute if score #zs room matches 2 run fill -3 209 0 -3 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -19 202 0 -16 205 0 minecraft:calcite
execute if score #zs room matches 2 run fill -5 204 0 -5 207 0 minecraft:diorite
execute if score #zs room matches 2 run fill -2 209 0 -2 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -17 209 0 -15 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -8 203 19 -4 206 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -7 207 19 -4 210 19 minecraft:diorite
execute if score #zs room matches 2 run fill -5 202 19 -5 202 19 minecraft:calcite
execute if score #zs room matches 2 run fill -18 209 19 -14 210 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -14 210 19 -12 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -10 210 19 -6 210 19 minecraft:diorite
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -5 201 7 -2 201 7 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 8 -5 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 9 -18 201 10 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 10 -19 201 10 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 10 -15 201 10 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 11 -15 201 11 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 12 -15 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 14 -2 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 15 -14 201 17 minecraft:podzol
execute if score #zs room matches 2 run fill -7 201 15 -6 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 16 -15 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 17 -16 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 18 -17 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 8 -2 201 13 minecraft:dirt
execute if score #zs room matches 2 run fill -4 202 8 -2 202 13 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 11 -17 201 17 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 11 -17 202 17 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 12 -16 201 16 minecraft:dirt
execute if score #zs room matches 2 run fill -16 202 12 -16 202 16 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 15 -15 201 15 minecraft:dirt
execute if score #zs room matches 2 run fill -15 202 15 -15 202 15 minecraft:podzol
execute if score #zs room matches 2 run fill -16 199 5 -15 199 9 minecraft:clay
execute if score #zs room matches 2 run fill -16 200 5 -15 200 9 minecraft:water
execute if score #zs room matches 2 run fill -17 199 7 -17 199 9 minecraft:clay
execute if score #zs room matches 2 run fill -17 200 7 -17 200 9 minecraft:water
execute if score #zs room matches 2 run fill -17 200 5 -17 200 5 minecraft:sand
execute if score #zs room matches 2 run fill -18 200 8 -18 200 8 minecraft:sand
execute if score #zs room matches 2 run setblock -15 200 8 minecraft:seagrass
execute if score #zs room matches 2 positioned -16 203 14 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 2 positioned -11 201 15 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 2 positioned -5 201 4 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -6 201 1 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -3 201 1 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -7 201 4 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -8 201 17 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -2 203 10 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -13 201 14 run function rlk:room/prop/fo_white
return 3
