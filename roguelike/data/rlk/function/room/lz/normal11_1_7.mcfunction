# 구역 건설 (normal11_1, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -8 200 -4 -5 200 -2 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 201 -9 -20 202 -6 minecraft:prismarine
execute if score #zs room matches 2 run fill -20 205 -18 -20 206 -15 minecraft:calcite
execute if score #zs room matches 2 run fill -20 206 -6 -20 208 -4 minecraft:calcite
execute if score #zs room matches 2 run fill -20 203 -19 -20 203 -16 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 204 -9 -20 206 -8 minecraft:calcite
execute if score #zs room matches 2 run fill -20 209 -10 -20 210 -8 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 210 -7 -1 210 -7 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 204 -7 -1 204 -6 minecraft:diorite
execute if score #zs room matches 2 run fill -1 208 -15 -1 208 -12 minecraft:prismarine
execute if score #zs room matches 2 run fill -1 209 -4 -1 210 -3 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 204 -20 -1 204 -20 minecraft:calcite
execute if score #zs room matches 2 run fill -1 207 -7 -1 210 -6 minecraft:calcite
execute if score #zs room matches 2 run fill -16 201 -20 -15 202 -20 minecraft:calcite
execute if score #zs room matches 2 run fill -9 210 -20 -8 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -11 209 -20 -10 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -15 210 -1 -10 210 -1 minecraft:prismarine
execute if score #zs room matches 2 run fill -10 206 -1 -7 208 -1 minecraft:calcite
execute if score #zs room matches 2 run fill -8 210 -1 -4 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -8 208 -1 -6 210 -1 minecraft:prismarine
execute if score #zs room matches 2 run fill -18 203 -1 -14 204 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -15 205 -1 -11 207 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 201 -15 -17 201 -11 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -14 -16 201 -10 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -10 -17 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -7 -15 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -6 -17 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -6 -18 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -6 -18 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -10 -19 207 -9 minecraft:calcite
execute if score #zs room matches 2 run fill -19 208 -10 -19 208 -9 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -8 -19 207 -7 minecraft:diorite
execute if score #zs room matches 2 run fill -19 208 -8 -19 208 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -19 199 -19 -17 199 -16 minecraft:clay
execute if score #zs room matches 2 run fill -19 200 -19 -17 200 -16 minecraft:water
execute if score #zs room matches 2 run setblock -17 200 -18 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 2 positioned -7 201 -18 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -10 201 -11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -5 201 -15 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -7 201 -19 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -19 203 -4 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -8 201 -3 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -12 201 -17 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -15 201 -18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -13 201 -8 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -9 201 -17 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 run setblock -19 209 -9 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -19 209 -8 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -19 209 -7 minecraft:birch_leaves[persistent=true] keep
return 3
