# 구역 건설 (normal4_6, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -12 200 -6 -11 200 -3 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -14 200 -9 -12 200 -7 minecraft:calcite
execute if score #zs room matches 2 run fill -7 200 -14 -4 200 -11 minecraft:calcite
execute if score #zs room matches 2 run fill -20 201 -6 -20 203 -4 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill -20 201 -7 -20 201 -2 minecraft:calcite
execute if score #zs room matches 2 run fill -1 202 -7 -1 204 -3 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill -7 205 -20 -5 207 -20 minecraft:calcite
execute if score #zs room matches 2 run fill -15 207 -20 -10 210 -20 minecraft:prismarine
execute if score #zs room matches 2 run fill -9 210 -20 -4 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -8 209 -20 -5 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 207 -20 -15 208 -20 minecraft:diorite
execute if score #zs room matches 2 run fill -13 210 -20 -12 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -16 201 -1 -14 202 -1 minecraft:calcite
execute if score #zs room matches 2 run fill -20 204 -1 -18 206 -1 minecraft:calcite
execute if score #zs room matches 2 run fill -5 209 -1 -3 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -9 201 -5 -7 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -4 -2 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -14 199 -5 -10 199 -4 minecraft:clay
execute if score #zs room matches 2 run fill -14 200 -5 -10 200 -4 minecraft:water
execute if score #zs room matches 2 run fill -15 199 -3 -11 199 -2 minecraft:clay
execute if score #zs room matches 2 run fill -15 200 -3 -11 200 -2 minecraft:water
execute if score #zs room matches 2 run fill -10 200 -2 -10 200 -2 minecraft:sand
execute if score #zs room matches 2 run setblock -12 200 -4 minecraft:seagrass
execute if score #zs room matches 2 run setblock -10 200 -4 minecraft:seagrass
execute if score #zs room matches 2 positioned -12 201 -16 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 2 positioned -9 201 -19 run function rlk:room/prop/fo_ruin_z
execute if score #zs room matches 2 positioned -14 201 -15 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 2 positioned -6 201 -12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -19 201 -17 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -9 202 -4 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -13 201 -10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -13 201 -18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -17 201 -7 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -18 201 -3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -14 201 -9 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -9 202 -2 run function rlk:room/prop/p_grass
return 3
