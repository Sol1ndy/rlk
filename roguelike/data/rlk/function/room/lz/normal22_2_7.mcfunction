# 구역 건설 (normal22_2, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -20 -40 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -20 -22 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -1 -22 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -19 -22 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -19 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -37 200 -5 -36 200 -3 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -32 200 -13 -29 200 -12 minecraft:gravel
execute if score #zs room matches 2 run fill -40 210 -16 -40 210 -16 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 210 -9 -40 210 -6 minecraft:diorite
execute if score #zs room matches 2 run fill -40 205 -20 -40 205 -19 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 210 -4 -40 210 -2 minecraft:diorite
execute if score #zs room matches 2 run fill -40 207 -7 -40 208 -6 minecraft:calcite
execute if score #zs room matches 2 run fill -40 202 -6 -40 202 -4 minecraft:moss_block
execute if score #zs room matches 2 run fill -21 209 -14 -21 210 -10 minecraft:diorite
execute if score #zs room matches 2 run fill -21 206 -18 -21 206 -17 minecraft:calcite
execute if score #zs room matches 2 run fill -21 207 -14 -21 207 -13 minecraft:prismarine
execute if score #zs room matches 2 run fill -40 201 -20 -37 203 -20 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill -39 206 -20 -35 207 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -27 210 -20 -25 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -39 206 -20 -34 208 -20 minecraft:diorite
execute if score #zs room matches 2 run fill -27 209 -1 -27 210 -1 minecraft:diorite
execute if score #zs room matches 2 run fill -36 202 -1 -36 204 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -38 209 -1 -34 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -31 208 -1 -26 209 -1 minecraft:diorite
execute if score #zs room matches 2 run fill -37 209 -1 -35 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -32 207 -1 -27 208 -1 minecraft:prismarine
execute if score #zs room matches 2 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -20 -22 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -19 -22 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -35 201 -17 -35 201 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 -16 -36 201 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -34 201 -16 -32 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -15 -37 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -31 201 -15 -31 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -14 -38 201 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -35 201 -14 -35 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -13 -39 201 -9 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 -10 -38 201 -8 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 -9 -37 201 -8 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 -8 -36 201 -8 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 -15 -35 201 -15 minecraft:dirt
execute if score #zs room matches 2 run fill -36 202 -15 -35 202 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 -14 -36 201 -10 minecraft:dirt
execute if score #zs room matches 2 run fill -37 202 -14 -36 202 -10 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 -13 -38 201 -11 minecraft:dirt
execute if score #zs room matches 2 run fill -38 202 -13 -38 202 -11 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 -9 -36 201 -9 minecraft:dirt
execute if score #zs room matches 2 run fill -36 202 -9 -36 202 -9 minecraft:podzol
execute if score #zs room matches 2 positioned -33 202 -15 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 2 positioned -35 202 -7 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 2 positioned -35 201 -19 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 2 positioned -24 201 -2 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 2 positioned -31 201 -19 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -39 202 -10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -23 201 -19 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -22 201 -8 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -35 201 -18 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -36 201 -5 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -28 201 -10 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -24 201 -4 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -36 203 -12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -22 201 -12 run function rlk:room/prop/p_grass
return 3
