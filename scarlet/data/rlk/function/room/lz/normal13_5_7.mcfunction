# 구역 건설 (normal13_5, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -5 200 -8 -3 200 -6 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 204 -13 -20 206 -10 minecraft:diorite
execute if score #zs room matches 2 run fill -20 201 -20 -20 204 -19 minecraft:calcite
execute if score #zs room matches 2 run fill -20 205 -19 -20 205 -19 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill -20 204 -8 -20 207 -5 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 205 -3 -20 206 -2 minecraft:prismarine
execute if score #zs room matches 2 run fill -1 206 -9 -1 207 -7 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 202 -18 -1 204 -14 minecraft:calcite
execute if score #zs room matches 2 run fill -1 202 -14 -1 203 -14 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 210 -1 -1 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 209 -5 -1 210 -4 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 210 -6 -1 210 -6 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -7 204 -20 -2 206 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -10 204 -20 -7 204 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -12 205 -20 -7 206 -20 minecraft:calcite
execute if score #zs room matches 2 run fill -5 205 -20 -3 205 -20 minecraft:diorite
execute if score #zs room matches 2 run fill -11 202 -20 -6 203 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -8 208 -20 -5 210 -20 minecraft:diorite
execute if score #zs room matches 2 run fill -12 205 -1 -11 206 -1 minecraft:calcite
execute if score #zs room matches 2 run fill -13 210 -1 -10 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -5 206 -1 -5 208 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -11 202 -1 -11 203 -1 minecraft:calcite
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 201 -10 -16 201 -10 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -9 -18 201 -9 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 -9 -15 201 -6 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -8 -19 201 -8 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -5 -13 201 -5 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -4 -19 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 -4 -14 201 -4 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -3 -15 201 -3 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -2 -16 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -8 -18 201 -4 minecraft:dirt
execute if score #zs room matches 2 run fill -18 202 -8 -18 202 -4 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -7 -19 201 -5 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -7 -19 202 -5 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -7 -16 201 -4 minecraft:dirt
execute if score #zs room matches 2 run fill -17 202 -7 -16 202 -4 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 -5 -15 201 -5 minecraft:dirt
execute if score #zs room matches 2 run fill -15 202 -5 -15 202 -5 minecraft:podzol
execute if score #zs room matches 2 run fill -11 201 -2 -8 206 -2 minecraft:calcite
execute if score #zs room matches 2 run fill -11 207 -2 -8 207 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -9 -16 207 -9 minecraft:calcite
execute if score #zs room matches 2 run fill -17 208 -9 -16 208 -9 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -8 -16 207 -8 minecraft:diorite
execute if score #zs room matches 2 run fill -17 208 -8 -16 208 -8 minecraft:podzol
execute if score #zs room matches 2 run fill -4 199 -17 -2 199 -8 minecraft:clay
execute if score #zs room matches 2 run fill -4 200 -17 -2 200 -8 minecraft:water
execute if score #zs room matches 2 run fill -5 199 -14 -5 199 -9 minecraft:clay
execute if score #zs room matches 2 run fill -5 200 -14 -5 200 -9 minecraft:water
execute if score #zs room matches 2 run fill -4 200 -18 -2 200 -18 minecraft:sand
execute if score #zs room matches 2 run fill -5 200 -8 -5 200 -7 minecraft:sand
execute if score #zs room matches 2 run fill -4 200 -7 -2 200 -7 minecraft:sand
execute if score #zs room matches 2 run setblock -4 200 -17 minecraft:seagrass
execute if score #zs room matches 2 run setblock -4 200 -14 minecraft:seagrass
execute if score #zs room matches 2 run setblock -4 200 -10 minecraft:seagrass
execute if score #zs room matches 2 run setblock -3 200 -11 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 2 run setblock -2 200 -16 minecraft:seagrass
execute if score #zs room matches 2 run setblock -2 200 -14 minecraft:seagrass
execute if score #zs room matches 2 run setblock -2 200 -9 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 2 positioned -17 201 -19 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 2 positioned -17 202 -2 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 2 positioned -6 201 -14 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -7 201 -9 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -7 201 -8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -6 201 -4 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -12 201 -17 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -3 201 -7 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -3 201 -4 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -18 202 -2 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -16 201 -11 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -11 201 -19 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 run setblock -17 209 -9 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -17 209 -8 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -16 209 -9 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -10 208 -2 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -9 208 -2 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -8 208 -2 minecraft:short_grass keep
return 3
