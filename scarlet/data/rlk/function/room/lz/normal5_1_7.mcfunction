# 구역 건설 (normal5_1, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -16 200 -9 -12 200 -7 minecraft:gravel
execute if score #zs room matches 2 run fill -10 200 -7 -9 200 -5 minecraft:gravel
execute if score #zs room matches 2 run fill -20 208 -18 -20 208 -13 minecraft:calcite
execute if score #zs room matches 2 run fill -20 210 -10 -20 210 -5 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 203 -20 -20 206 -19 minecraft:calcite
execute if score #zs room matches 2 run fill -1 201 -5 -1 204 -2 minecraft:prismarine
execute if score #zs room matches 2 run fill -1 204 -7 -1 205 -7 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill -1 209 -12 -1 210 -10 minecraft:calcite
execute if score #zs room matches 2 run fill -1 204 -5 -1 205 -4 minecraft:calcite
execute if score #zs room matches 2 run fill -14 210 -20 -14 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -8 210 -20 -5 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -14 210 -20 -10 210 -20 minecraft:calcite
execute if score #zs room matches 2 run fill -18 209 -20 -16 210 -20 minecraft:diorite
execute if score #zs room matches 2 run fill -15 208 -20 -10 210 -20 minecraft:diorite
execute if score #zs room matches 2 run fill -11 201 -1 -6 204 -1 minecraft:calcite
execute if score #zs room matches 2 run fill -18 203 -1 -13 204 -1 minecraft:calcite
execute if score #zs room matches 2 run fill -12 208 -1 -9 210 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -11 208 -1 -8 210 -1 minecraft:calcite
execute if score #zs room matches 2 run fill -15 201 -1 -14 201 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -8 203 -1 -3 205 -1 minecraft:prismarine
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -4 201 -19 -4 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 -17 -2 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -7 -17 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -6 -17 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 -19 -2 201 -18 minecraft:dirt
execute if score #zs room matches 2 run fill -3 202 -19 -2 202 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -6 -18 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill -18 202 -6 -18 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -5 -19 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -5 -19 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -9 -19 207 -9 minecraft:calcite
execute if score #zs room matches 2 run fill -19 208 -9 -19 208 -9 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -8 -19 207 -6 minecraft:diorite
execute if score #zs room matches 2 run fill -19 208 -8 -19 208 -6 minecraft:podzol
execute if score #zs room matches 2 run fill -17 199 -14 -16 199 -10 minecraft:clay
execute if score #zs room matches 2 run fill -17 200 -14 -16 200 -10 minecraft:water
execute if score #zs room matches 2 run fill -16 199 -7 -15 199 -7 minecraft:clay
execute if score #zs room matches 2 run fill -16 200 -7 -15 200 -7 minecraft:water
execute if score #zs room matches 2 run fill -17 200 -9 -16 200 -8 minecraft:spruce_planks
execute if score #zs room matches 2 run setblock -17 200 -11 minecraft:seagrass
execute if score #zs room matches 2 positioned -17 202 -5 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 2 positioned -4 201 -2 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 2 positioned -6 201 -4 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -7 201 -17 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -5 201 -9 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -12 201 -12 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -2 203 -19 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -18 201 -9 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -5 201 -9 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -7 201 -10 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 run setblock -19 209 -9 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -19 209 -8 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -19 209 -7 minecraft:short_grass keep
return 3
