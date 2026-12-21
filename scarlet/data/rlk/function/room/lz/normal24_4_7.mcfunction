# 구역 건설 (normal24_4, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -40 -2 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -21 -2 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -11 200 -34 -9 200 -32 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -19 200 -38 -15 200 -37 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 210 -32 -20 210 -29 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 209 -22 -20 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 206 -29 -20 206 -26 minecraft:calcite
execute if score #zs room matches 2 run fill -20 209 -25 -20 210 -24 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 210 -26 -1 210 -23 minecraft:diorite
execute if score #zs room matches 2 run fill -1 209 -40 -1 210 -35 minecraft:calcite
execute if score #zs room matches 2 run fill -1 207 -40 -1 208 -35 minecraft:prismarine
execute if score #zs room matches 2 run fill -14 209 -40 -13 209 -40 minecraft:calcite
execute if score #zs room matches 2 run fill -18 205 -40 -16 206 -40 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill -19 210 -40 -18 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -5 209 -21 -2 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -16 205 -21 -15 205 -21 minecraft:calcite
execute if score #zs room matches 2 run fill -10 209 -21 -9 210 -21 minecraft:diorite
execute if score #zs room matches 2 run fill -16 204 -21 -16 205 -21 minecraft:prismarine
execute if score #zs room matches 2 run fill -6 210 -21 -5 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -39 -2 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -7 201 -39 -7 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -35 -6 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 -34 -5 201 -33 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 -33 -2 201 -33 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -39 -5 201 -39 minecraft:dirt
execute if score #zs room matches 2 run fill -6 202 -39 -5 202 -39 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -38 -6 201 -36 minecraft:dirt
execute if score #zs room matches 2 run fill -6 202 -38 -6 202 -36 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 -35 -5 201 -35 minecraft:dirt
execute if score #zs room matches 2 run fill -5 202 -35 -5 202 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 -34 -2 201 -34 minecraft:dirt
execute if score #zs room matches 2 run fill -4 202 -34 -2 202 -34 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 -39 -2 202 -35 minecraft:dirt
execute if score #zs room matches 2 run fill -4 203 -39 -2 203 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 -38 -5 202 -36 minecraft:dirt
execute if score #zs room matches 2 run fill -5 203 -38 -5 203 -36 minecraft:podzol
execute if score #zs room matches 2 run fill -11 201 -36 -10 207 -36 minecraft:calcite
execute if score #zs room matches 2 run fill -11 208 -36 -10 208 -36 minecraft:podzol
execute if score #zs room matches 2 run fill -7 201 -23 -2 207 -23 minecraft:calcite
execute if score #zs room matches 2 run fill -7 208 -23 -2 208 -23 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -22 -2 207 -22 minecraft:calcite
execute if score #zs room matches 2 run fill -6 208 -22 -2 208 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -11 201 -37 -10 207 -37 minecraft:diorite
execute if score #zs room matches 2 run fill -11 208 -37 -10 208 -37 minecraft:podzol
execute if score #zs room matches 2 run fill -7 201 -22 -7 207 -22 minecraft:diorite
execute if score #zs room matches 2 run fill -7 208 -22 -7 208 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -5 199 -32 -2 199 -29 minecraft:clay
execute if score #zs room matches 2 run fill -5 200 -32 -2 200 -29 minecraft:water
execute if score #zs room matches 2 run fill -5 199 -28 -4 199 -27 minecraft:clay
execute if score #zs room matches 2 run fill -5 200 -28 -4 200 -27 minecraft:water
execute if score #zs room matches 2 run fill -3 200 -28 -2 200 -28 minecraft:sand
execute if score #zs room matches 2 run fill -3 200 -27 -3 200 -26 minecraft:sand
execute if score #zs room matches 2 run fill -5 200 -26 -5 200 -26 minecraft:sand
execute if score #zs room matches 2 run setblock -5 200 -31 minecraft:seagrass
execute if score #zs room matches 2 run setblock -4 200 -30 minecraft:seagrass
execute if score #zs room matches 2 run setblock -4 200 -28 minecraft:seagrass
execute if score #zs room matches 2 run setblock -3 200 -30 minecraft:seagrass
execute if score #zs room matches 2 run setblock -2 200 -32 minecraft:seagrass
execute if score #zs room matches 2 positioned -11 201 -25 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 2 positioned -12 201 -22 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 2 positioned -19 201 -24 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -17 201 -39 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -5 201 -25 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -14 201 -23 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -8 201 -22 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -15 201 -25 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -17 201 -30 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 run setblock -11 209 -37 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -10 209 -36 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -7 209 -23 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -6 209 -22 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -5 209 -22 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -4 209 -23 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -4 209 -22 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -3 209 -23 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -3 209 -22 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -2 209 -23 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 3 positioned -15 201 -37 run function rlk:room/prop/fo_tree_b
return 3
