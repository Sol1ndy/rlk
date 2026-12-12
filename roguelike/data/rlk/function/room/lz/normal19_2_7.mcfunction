# 구역 건설 (normal19_2, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -20 -40 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -20 -22 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -1 -22 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -19 -22 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -19 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -37 200 -7 -36 200 -4 minecraft:moss_block
execute if score #zs room matches 2 run fill -30 200 -9 -28 200 -8 minecraft:calcite
execute if score #zs room matches 2 run fill -28 200 -12 -24 200 -9 minecraft:calcite
execute if score #zs room matches 2 run fill -40 207 -5 -40 209 -2 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 205 -4 -40 207 -2 minecraft:calcite
execute if score #zs room matches 2 run fill -40 202 -19 -40 205 -14 minecraft:prismarine
execute if score #zs room matches 2 run fill -40 210 -13 -40 210 -8 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 209 -13 -21 210 -12 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 209 -13 -21 209 -8 minecraft:calcite
execute if score #zs room matches 2 run fill -21 203 -18 -21 204 -18 minecraft:diorite
execute if score #zs room matches 2 run fill -21 210 -6 -21 210 -4 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -39 210 -20 -36 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -33 206 -20 -31 208 -20 minecraft:calcite
execute if score #zs room matches 2 run fill -24 208 -20 -24 210 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -26 202 -20 -25 202 -20 minecraft:calcite
execute if score #zs room matches 2 run fill -33 201 -20 -29 202 -20 minecraft:prismarine
execute if score #zs room matches 2 run fill -26 202 -1 -24 205 -1 minecraft:diorite
execute if score #zs room matches 2 run fill -39 210 -1 -36 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -25 209 -1 -25 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -39 203 -1 -34 203 -1 minecraft:diorite
execute if score #zs room matches 2 run fill -31 209 -1 -30 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -20 -22 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -19 -22 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -32 201 -5 -27 201 -5 minecraft:podzol
execute if score #zs room matches 2 run fill -32 201 -4 -31 201 -4 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 -4 -22 201 -4 minecraft:podzol
execute if score #zs room matches 2 run fill -31 201 -3 -31 201 -3 minecraft:podzol
execute if score #zs room matches 2 run fill -25 201 -3 -22 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -28 201 -2 -26 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -30 201 -4 -27 201 -3 minecraft:dirt
execute if score #zs room matches 2 run fill -30 202 -4 -27 202 -3 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 -3 -26 201 -3 minecraft:dirt
execute if score #zs room matches 2 run fill -26 202 -3 -26 202 -3 minecraft:podzol
execute if score #zs room matches 2 run fill -31 201 -2 -31 207 -2 minecraft:calcite
execute if score #zs room matches 2 run fill -31 208 -2 -31 208 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -30 201 -2 -29 207 -2 minecraft:diorite
execute if score #zs room matches 2 run fill -30 208 -2 -29 208 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -40 186 -11 -35 199 -1 minecraft:stone
execute if score #zs room matches 3 run fill -39 186 -10 -36 186 -2 minecraft:clay
execute if score #zs room matches 3 run fill -39 187 -10 -36 188 -2 minecraft:water
execute if score #zs room matches 3 run fill -39 189 -10 -36 201 -2 minecraft:air
execute if score #zs room matches 3 positioned -35 201 -12 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 3 positioned -33 201 -4 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 3 positioned -35 201 -7 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 3 positioned -38 201 -16 run function rlk:room/prop/fo_flower
execute if score #zs room matches 3 positioned -38 201 -6 run function rlk:room/prop/fo_white
execute if score #zs room matches 3 positioned -30 201 -7 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned -36 201 -15 run function rlk:room/prop/fo_white
execute if score #zs room matches 3 positioned -25 202 -3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 3 positioned -23 201 -13 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned -33 201 -2 run function rlk:room/prop/fo_white
execute if score #zs room matches 3 run setblock -31 209 -2 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 3 run setblock -29 209 -2 minecraft:short_grass keep
return 4
