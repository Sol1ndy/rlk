# 구역 건설 (levelup5_1, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -19 -2 208 -1 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -19 201 0 -2 208 18 minecraft:air
execute if score #zs room matches 3 run fill -19 209 0 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -18 200 -3 -14 200 0 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -10 200 16 -8 200 18 minecraft:calcite
execute if score #zs room matches 3 run fill -15 200 -5 -12 200 -3 minecraft:gravel
execute if score #zs room matches 3 run fill -12 200 13 -11 200 14 minecraft:moss_block
execute if score #zs room matches 3 run fill -17 200 11 -15 200 14 minecraft:gravel
execute if score #zs room matches 3 run fill -20 209 -12 -20 210 -7 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 209 -7 -20 210 -5 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 209 -13 -20 210 -11 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 206 -10 -20 206 -7 minecraft:moss_block
execute if score #zs room matches 3 run fill -1 209 -16 -1 210 -12 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -1 210 -15 -1 210 -13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -1 201 -19 -1 201 -14 minecraft:moss_block
execute if score #zs room matches 3 run fill -1 208 -7 -1 208 -4 minecraft:moss_block
execute if score #zs room matches 3 run fill -1 210 -19 -1 210 -14 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -1 208 -7 -1 209 -4 minecraft:prismarine
execute if score #zs room matches 3 run fill -18 209 -20 -14 209 -20 minecraft:prismarine
execute if score #zs room matches 3 run fill -19 208 -20 -17 208 -20 minecraft:calcite
execute if score #zs room matches 3 run fill -9 203 -20 -9 203 -20 minecraft:diorite
execute if score #zs room matches 3 run fill -8 204 -20 -4 206 -20 minecraft:calcite
execute if score #zs room matches 4 run fill -13 202 -20 -8 202 -20 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill -12 210 -20 -10 210 -20 minecraft:calcite
execute if score #zs room matches 4 run fill -20 210 4 -20 210 4 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 210 12 -20 210 17 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 206 13 -20 207 17 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 210 11 -20 210 12 minecraft:calcite
execute if score #zs room matches 4 run fill -20 207 14 -20 209 15 minecraft:prismarine
execute if score #zs room matches 4 run fill -1 209 4 -1 210 9 minecraft:diorite
execute if score #zs room matches 4 run fill -1 210 4 -1 210 9 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 210 7 -1 210 8 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 209 0 -1 210 2 minecraft:calcite
execute if score #zs room matches 4 run fill -13 203 19 -12 203 19 minecraft:calcite
execute if score #zs room matches 4 run fill -18 209 19 -14 210 19 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill -18 209 19 -14 210 19 minecraft:diorite
execute if score #zs room matches 4 run fill -11 202 19 -6 204 19 minecraft:prismarine
execute if score #zs room matches 4 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -19 -2 210 -1 minecraft:air
execute if score #zs room matches 4 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 0 -2 210 18 minecraft:air
execute if score #zs room matches 4 run fill -7 201 -19 -2 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 -18 -7 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 -15 -8 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 -14 -6 201 -13 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -13 -2 201 -13 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -12 -3 201 -12 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 0 -2 201 0 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 1 -5 201 4 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 1 -2 201 1 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 5 -6 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 6 -6 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 9 -2 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 10 -3 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 14 -3 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 -18 -2 201 -15 minecraft:dirt
execute if score #zs room matches 4 run fill -6 202 -18 -2 202 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -14 -2 201 -14 minecraft:dirt
execute if score #zs room matches 4 run fill -5 202 -14 -2 202 -14 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 1 -3 201 2 minecraft:dirt
execute if score #zs room matches 4 run fill -4 202 1 -3 202 2 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 2 -2 201 2 minecraft:dirt
execute if score #zs room matches 4 run fill -2 202 2 -2 202 2 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 3 -4 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill -4 202 3 -4 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 5 -5 201 9 minecraft:dirt
execute if score #zs room matches 4 run fill -5 202 5 -5 202 9 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 8 -2 201 8 minecraft:dirt
execute if score #zs room matches 4 run fill -4 202 8 -2 202 8 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 9 -3 201 9 minecraft:dirt
execute if score #zs room matches 4 run fill -4 202 9 -3 202 9 minecraft:podzol
execute if score #zs room matches 4 run fill -3 201 3 -2 202 7 minecraft:dirt
execute if score #zs room matches 4 run fill -3 203 3 -2 203 7 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 5 -4 202 7 minecraft:dirt
execute if score #zs room matches 4 run fill -4 203 5 -4 203 7 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -3 -19 205 -1 minecraft:calcite
execute if score #zs room matches 4 run fill -19 206 -3 -19 206 -1 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 2 -16 205 3 minecraft:calcite
execute if score #zs room matches 4 run fill -17 206 2 -16 206 3 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -17 -8 207 -16 minecraft:calcite
execute if score #zs room matches 4 run fill -9 208 -17 -8 208 -16 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 9 -19 207 14 minecraft:calcite
execute if score #zs room matches 4 run fill -19 208 9 -19 208 14 minecraft:podzol
execute if score #zs room matches 4 run fill -6 199 -11 -2 199 -8 minecraft:clay
execute if score #zs room matches 4 run fill -6 200 -11 -2 200 -8 minecraft:water
execute if score #zs room matches 4 run fill -5 199 -7 -2 199 -7 minecraft:clay
execute if score #zs room matches 4 run fill -5 200 -7 -2 200 -7 minecraft:water
execute if score #zs room matches 4 run fill -4 199 -6 -2 199 -6 minecraft:clay
execute if score #zs room matches 4 run fill -4 200 -6 -2 200 -6 minecraft:water
execute if score #zs room matches 4 run fill -6 200 -12 -6 200 -12 minecraft:sand
execute if score #zs room matches 4 run fill -2 200 -12 -2 200 -12 minecraft:sand
execute if score #zs room matches 4 run fill -6 200 -7 -6 200 -6 minecraft:sand
execute if score #zs room matches 4 run fill -5 200 -6 -5 200 -5 minecraft:sand
execute if score #zs room matches 4 run fill -4 200 -5 -2 200 -5 minecraft:sand
execute if score #zs room matches 4 run setblock -3 200 -8 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 4 run setblock -2 200 -9 minecraft:seagrass
execute if score #zs room matches 4 run setblock -2 200 -8 minecraft:seagrass
execute if score #zs room matches 4 positioned -15 201 7 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 4 positioned -17 201 -19 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 4 positioned -8 201 -5 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 4 positioned -14 201 -13 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -19 201 1 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -16 201 -7 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned -11 201 -14 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned -18 201 -16 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -13 201 -16 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -13 201 6 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned -7 201 -11 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -14 201 -14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -17 201 5 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -18 201 10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -12 201 10 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -4 202 15 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -2 202 1 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -7 201 -7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 run setblock -19 207 -3 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -19 207 -2 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -19 207 -1 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -19 209 12 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -19 209 14 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -9 209 -17 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -9 209 -16 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -8 209 -17 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -8 209 -16 minecraft:short_grass keep
execute if score #zs room matches 5 positioned -16 201 -8 run function rlk:room/prop/fo_tree_b
return 5
