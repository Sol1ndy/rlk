# 구역 건설 (root6_1, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -19 -2 208 -1 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -19 201 0 -2 208 18 minecraft:air
execute if score #zs room matches 3 run fill -19 209 0 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -10 200 17 -9 200 18 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -14 200 -1 -13 200 0 minecraft:calcite
execute if score #zs room matches 3 run fill -9 200 -2 -8 200 -1 minecraft:calcite
execute if score #zs room matches 3 run fill -20 203 -11 -20 204 -9 minecraft:calcite
execute if score #zs room matches 3 run fill -20 209 -14 -20 210 -9 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 210 -20 -20 210 -15 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 202 -6 -20 203 -6 minecraft:calcite
execute if score #zs room matches 3 run fill -20 202 -13 -20 205 -13 minecraft:moss_block
execute if score #zs room matches 3 run fill -20 209 -16 -20 209 -13 minecraft:moss_block
execute if score #zs room matches 3 run fill -1 210 -14 -1 210 -14 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -1 206 -9 -1 209 -6 minecraft:calcite
execute if score #zs room matches 3 run fill -1 205 -19 -1 207 -14 minecraft:diorite
execute if score #zs room matches 3 run fill -1 207 -8 -1 210 -3 minecraft:moss_block
execute if score #zs room matches 3 run fill -1 210 -4 -1 210 -2 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -1 209 -2 -1 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -12 210 -20 -11 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 207 -20 -16 210 -20 minecraft:moss_block
execute if score #zs room matches 3 run fill -6 210 -20 -6 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -18 210 -20 -13 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 209 15 -20 210 19 minecraft:calcite
execute if score #zs room matches 3 run fill -20 210 2 -20 210 6 minecraft:moss_block
execute if score #zs room matches 3 run fill -20 204 6 -20 207 11 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 210 10 -20 210 11 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 206 9 -1 208 11 minecraft:calcite
execute if score #zs room matches 4 run fill -1 209 11 -1 210 14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 208 10 -1 210 15 minecraft:prismarine
execute if score #zs room matches 4 run fill -5 201 19 -5 203 19 minecraft:prismarine
execute if score #zs room matches 4 run fill -19 203 19 -16 204 19 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill -11 209 19 -9 210 19 minecraft:calcite
execute if score #zs room matches 4 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -19 -2 210 -1 minecraft:air
execute if score #zs room matches 4 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 0 -2 210 18 minecraft:air
execute if score #zs room matches 4 run fill -19 201 -8 -18 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -7 -16 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -6 -14 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -5 -13 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -4 -15 201 4 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 -1 -4 201 0 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 0 -5 201 4 minecraft:podzol
execute if score #zs room matches 4 run fill -3 201 0 -2 201 0 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 1 -2 201 1 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 4 -16 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 5 -17 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 5 -6 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 6 -6 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 7 -2 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 8 -3 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 9 -4 201 9 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -6 -17 201 -6 minecraft:dirt
execute if score #zs room matches 4 run fill -19 202 -6 -17 202 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -5 -15 201 -5 minecraft:dirt
execute if score #zs room matches 4 run fill -17 202 -5 -15 202 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -4 -16 201 3 minecraft:dirt
execute if score #zs room matches 4 run fill -16 202 -4 -16 202 3 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 1 -3 201 7 minecraft:dirt
execute if score #zs room matches 4 run fill -4 202 1 -3 202 7 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 2 -2 201 6 minecraft:dirt
execute if score #zs room matches 4 run fill -2 202 2 -2 202 6 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 3 -17 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill -17 202 3 -17 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 5 -5 201 7 minecraft:dirt
execute if score #zs room matches 4 run fill -5 202 5 -5 202 7 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -5 -18 202 -1 minecraft:dirt
execute if score #zs room matches 4 run fill -19 203 -5 -18 203 -1 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -4 -17 202 2 minecraft:dirt
execute if score #zs room matches 4 run fill -17 203 -4 -17 203 2 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 -4 -2 205 -3 minecraft:calcite
execute if score #zs room matches 4 run fill -2 206 -4 -2 206 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 -6 -2 205 -5 minecraft:diorite
execute if score #zs room matches 4 run fill -2 206 -6 -2 206 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 7 -16 205 8 minecraft:diorite
execute if score #zs room matches 4 run fill -17 206 7 -16 206 8 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 2 -18 207 5 minecraft:calcite
execute if score #zs room matches 4 run fill -19 208 2 -18 208 5 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 0 -18 207 1 minecraft:diorite
execute if score #zs room matches 4 run fill -19 208 0 -18 208 1 minecraft:podzol
execute if score #zs room matches 4 run fill -16 199 -15 -15 199 -12 minecraft:clay
execute if score #zs room matches 4 run fill -16 200 -15 -15 200 -12 minecraft:water
execute if score #zs room matches 4 run fill -17 199 -11 -16 199 -8 minecraft:clay
execute if score #zs room matches 4 run fill -17 200 -11 -16 200 -8 minecraft:water
execute if score #zs room matches 4 run fill -6 199 -10 -5 199 -8 minecraft:clay
execute if score #zs room matches 4 run fill -6 200 -10 -5 200 -8 minecraft:water
execute if score #zs room matches 4 run fill -16 199 11 -15 199 13 minecraft:clay
execute if score #zs room matches 4 run fill -16 200 11 -15 200 13 minecraft:water
execute if score #zs room matches 4 run fill -17 199 14 -16 199 18 minecraft:clay
execute if score #zs room matches 4 run fill -17 200 14 -16 200 18 minecraft:water
execute if score #zs room matches 4 run fill -10 199 14 -6 199 16 minecraft:clay
execute if score #zs room matches 4 run fill -10 200 14 -6 200 16 minecraft:water
execute if score #zs room matches 4 run fill -5 200 -11 -5 200 -11 minecraft:sand
execute if score #zs room matches 4 run fill -4 200 -10 -4 200 -7 minecraft:sand
execute if score #zs room matches 4 run fill -6 200 -7 -5 200 -7 minecraft:sand
execute if score #zs room matches 4 run fill -6 200 13 -6 200 13 minecraft:sand
execute if score #zs room matches 4 run fill -11 200 14 -11 200 16 minecraft:sand
execute if score #zs room matches 4 run fill -5 200 14 -5 200 15 minecraft:sand
execute if score #zs room matches 4 run fill -10 200 17 -10 200 17 minecraft:sand
execute if score #zs room matches 4 run fill -7 200 17 -5 200 17 minecraft:sand
execute if score #zs room matches 4 run setblock -17 200 -9 minecraft:seagrass
execute if score #zs room matches 4 run setblock -17 200 16 minecraft:seagrass
execute if score #zs room matches 4 run setblock -16 200 -11 minecraft:seagrass
execute if score #zs room matches 4 run setblock -16 200 -8 minecraft:seagrass
execute if score #zs room matches 4 run setblock -15 200 11 minecraft:seagrass
execute if score #zs room matches 4 run setblock -5 200 -8 minecraft:seagrass
execute if score #zs room matches 4 positioned -5 201 10 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 4 positioned -7 201 -3 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned -13 201 10 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned -13 201 0 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -19 201 12 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned -13 201 14 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned -12 201 8 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned -6 202 7 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -18 204 -3 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned -18 202 -8 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -9 201 7 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -12 201 9 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned -13 202 -5 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned -12 201 -2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -8 201 12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -9 201 -4 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 run setblock -19 209 2 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -19 209 4 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -19 209 5 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -18 209 2 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -18 209 3 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -18 209 4 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -17 207 7 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -17 207 8 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -16 207 7 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -2 207 -4 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -2 207 -3 minecraft:short_grass keep
return 5
