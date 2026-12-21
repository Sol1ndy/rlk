# 구역 건설 (first4_1, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -4 200 7 -3 200 9 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -6 200 11 -5 200 12 minecraft:calcite
execute if score #zs room matches 2 run fill -20 210 1 -20 210 1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 202 18 -20 204 19 minecraft:diorite
execute if score #zs room matches 2 run fill -20 205 10 -20 207 12 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill -20 202 9 -20 204 13 minecraft:calcite
execute if score #zs room matches 2 run fill -20 209 15 -20 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 205 14 -1 208 19 minecraft:calcite
execute if score #zs room matches 2 run fill -1 201 13 -1 201 17 minecraft:diorite
execute if score #zs room matches 2 run fill -1 202 7 -1 205 9 minecraft:diorite
execute if score #zs room matches 2 run fill -1 203 5 -1 204 8 minecraft:prismarine
execute if score #zs room matches 2 run fill -2 209 0 -1 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 206 0 -17 209 0 minecraft:calcite
execute if score #zs room matches 2 run fill -12 209 0 -8 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -16 205 0 -15 206 0 minecraft:calcite
execute if score #zs room matches 2 run fill -18 210 0 -18 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -14 209 0 -11 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -18 209 19 -18 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -7 209 19 -4 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 205 19 -18 207 19 minecraft:diorite
execute if score #zs room matches 2 run fill -12 209 19 -7 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -15 201 19 -13 202 19 minecraft:diorite
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -12 201 1 -8 201 1 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 2 -7 201 2 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 3 -15 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill -8 201 3 -7 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 4 -14 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 5 -9 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 1 -13 201 2 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 1 -13 202 2 minecraft:podzol
execute if score #zs room matches 2 run fill -12 201 2 -10 201 4 minecraft:dirt
execute if score #zs room matches 2 run fill -12 202 2 -10 202 4 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 3 -13 201 3 minecraft:dirt
execute if score #zs room matches 2 run fill -14 202 3 -13 202 3 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 3 -9 201 4 minecraft:dirt
execute if score #zs room matches 2 run fill -9 202 3 -9 202 4 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 4 -13 201 4 minecraft:dirt
execute if score #zs room matches 2 run fill -13 202 4 -13 202 4 minecraft:podzol
execute if score #zs room matches 2 run fill -14 199 15 -12 199 16 minecraft:clay
execute if score #zs room matches 2 run fill -14 200 15 -12 200 16 minecraft:water
execute if score #zs room matches 2 run fill -15 199 16 -15 199 16 minecraft:clay
execute if score #zs room matches 2 run fill -15 200 16 -15 200 16 minecraft:water
execute if score #zs room matches 2 run fill -11 200 15 -11 200 17 minecraft:sand
execute if score #zs room matches 2 run fill -16 200 17 -12 200 17 minecraft:sand
execute if score #zs room matches 2 run setblock -14 200 15 minecraft:seagrass
execute if score #zs room matches 2 run setblock -13 200 16 minecraft:seagrass
execute if score #zs room matches 2 positioned -9 201 9 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -18 201 6 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -11 201 7 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -10 201 17 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -16 201 6 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -15 201 17 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -4 201 5 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -5 201 18 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -10 201 13 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -14 201 8 run function rlk:room/prop/fo_flower
return 3
