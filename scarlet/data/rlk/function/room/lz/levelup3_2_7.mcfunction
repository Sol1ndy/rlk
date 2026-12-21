# 구역 건설 (levelup3_2, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -20 -40 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -20 -22 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -19 -22 208 -1 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -19 -22 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 0 -40 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -21 201 0 -21 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 19 -22 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -39 201 0 -22 208 18 minecraft:air
execute if score #zs room matches 3 run fill -39 209 0 -22 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -32 200 -1 -28 200 0 minecraft:calcite
execute if score #zs room matches 3 run fill -27 200 11 -25 200 13 minecraft:gravel
execute if score #zs room matches 3 run fill -35 200 4 -32 200 5 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -28 200 6 -24 200 9 minecraft:gravel
execute if score #zs room matches 3 run fill -40 210 -12 -40 210 -9 minecraft:calcite
execute if score #zs room matches 3 run fill -40 209 -10 -40 210 -10 minecraft:calcite
execute if score #zs room matches 3 run fill -40 209 -12 -40 210 -11 minecraft:moss_block
execute if score #zs room matches 3 run fill -21 209 -7 -21 210 -2 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -21 201 -9 -21 204 -9 minecraft:calcite
execute if score #zs room matches 3 run fill -21 209 -17 -21 210 -14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -21 209 -17 -21 210 -13 minecraft:calcite
execute if score #zs room matches 3 run fill -33 210 -20 -28 210 -20 minecraft:calcite
execute if score #zs room matches 3 run fill -32 204 -20 -30 205 -20 minecraft:diorite
execute if score #zs room matches 3 run fill -36 209 -20 -31 210 -20 minecraft:diorite
execute if score #zs room matches 3 run fill -27 209 -20 -26 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -34 210 -20 -31 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -39 205 -20 -37 206 -20 minecraft:dark_prismarine
execute if score #zs room matches 3 run fill -40 209 3 -40 210 8 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -40 209 11 -40 210 12 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -40 203 9 -40 204 14 minecraft:calcite
execute if score #zs room matches 3 run fill -21 209 7 -21 210 9 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -21 207 10 -21 208 10 minecraft:prismarine
execute if score #zs room matches 3 run fill -21 210 4 -21 210 9 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -33 201 19 -30 202 19 minecraft:prismarine
execute if score #zs room matches 3 run fill -28 209 19 -25 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -39 203 19 -39 206 19 minecraft:prismarine
execute if score #zs room matches 3 run fill -40 202 19 -39 205 19 minecraft:calcite
execute if score #zs room matches 3 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 -20 -22 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 -19 -22 210 -1 minecraft:air
execute if score #zs room matches 3 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 19 -22 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 0 -22 210 18 minecraft:air
execute if score #zs room matches 3 run fill -39 201 -16 -35 201 -16 minecraft:podzol
execute if score #zs room matches 3 run fill -39 201 -15 -38 201 -15 minecraft:podzol
execute if score #zs room matches 3 run fill -35 201 -15 -32 201 -15 minecraft:podzol
execute if score #zs room matches 3 run fill -39 201 -14 -39 201 -14 minecraft:podzol
execute if score #zs room matches 3 run fill -33 201 -14 -31 201 -14 minecraft:podzol
execute if score #zs room matches 3 run fill -32 201 -13 -31 201 -12 minecraft:podzol
execute if score #zs room matches 3 run fill -39 201 -8 -39 201 -6 minecraft:podzol
execute if score #zs room matches 3 run fill -33 201 -8 -33 201 -6 minecraft:podzol
execute if score #zs room matches 3 run fill -38 201 -7 -34 201 -6 minecraft:podzol
execute if score #zs room matches 3 run fill -38 201 -5 -38 201 -5 minecraft:podzol
execute if score #zs room matches 3 run fill -35 201 -5 -35 201 3 minecraft:podzol
execute if score #zs room matches 3 run fill -27 201 -5 -25 201 -5 minecraft:podzol
execute if score #zs room matches 3 run fill -36 201 2 -36 201 4 minecraft:podzol
execute if score #zs room matches 3 run fill -38 201 3 -37 201 4 minecraft:podzol
execute if score #zs room matches 3 run fill -39 201 4 -39 201 4 minecraft:podzol
execute if score #zs room matches 3 run fill -39 201 13 -29 201 13 minecraft:podzol
execute if score #zs room matches 3 run fill -39 201 14 -39 201 14 minecraft:podzol
execute if score #zs room matches 3 run fill -37 201 14 -37 201 17 minecraft:podzol
execute if score #zs room matches 3 run fill -38 201 15 -38 201 16 minecraft:podzol
execute if score #zs room matches 3 run fill -27 201 -6 -27 201 -6 minecraft:diorite
execute if score #zs room matches 3 run fill -27 202 -6 -27 202 -6 minecraft:podzol
execute if score #zs room matches 3 run fill -25 201 -6 -25 201 -6 minecraft:diorite
execute if score #zs room matches 3 run fill -25 202 -6 -25 202 -6 minecraft:podzol
execute if score #zs room matches 3 run fill -38 201 -14 -38 201 -8 minecraft:dirt
execute if score #zs room matches 3 run fill -38 202 -14 -38 202 -8 minecraft:podzol
execute if score #zs room matches 3 run fill -35 201 -14 -34 201 -8 minecraft:dirt
execute if score #zs room matches 3 run fill -35 202 -14 -34 202 -8 minecraft:podzol
execute if score #zs room matches 3 run fill -39 201 -13 -39 201 -9 minecraft:dirt
execute if score #zs room matches 3 run fill -39 202 -13 -39 202 -9 minecraft:podzol
execute if score #zs room matches 3 run fill -37 201 -13 -36 201 -8 minecraft:dirt
execute if score #zs room matches 3 run fill -37 202 -13 -36 202 -8 minecraft:podzol
execute if score #zs room matches 3 run fill -33 201 -13 -33 201 -9 minecraft:dirt
execute if score #zs room matches 3 run fill -33 202 -13 -33 202 -9 minecraft:podzol
execute if score #zs room matches 3 run fill -26 201 -6 -26 201 -6 minecraft:dirt
execute if score #zs room matches 3 run fill -26 202 -6 -26 202 -6 minecraft:podzol
execute if score #zs room matches 3 run fill -39 201 -5 -39 201 3 minecraft:dirt
execute if score #zs room matches 3 run fill -39 202 -5 -39 202 3 minecraft:podzol
execute if score #zs room matches 3 run fill -38 201 -4 -38 201 2 minecraft:dirt
execute if score #zs room matches 3 run fill -38 202 -4 -38 202 2 minecraft:podzol
execute if score #zs room matches 3 run fill -37 201 -3 -36 201 1 minecraft:dirt
execute if score #zs room matches 3 run fill -37 202 -3 -36 202 1 minecraft:podzol
execute if score #zs room matches 3 run fill -37 201 2 -37 201 2 minecraft:dirt
execute if score #zs room matches 3 run fill -37 202 2 -37 202 2 minecraft:podzol
execute if score #zs room matches 3 run fill -38 201 14 -38 201 14 minecraft:dirt
execute if score #zs room matches 3 run fill -38 202 14 -38 202 14 minecraft:podzol
execute if score #zs room matches 3 run fill -32 201 -11 -25 202 -7 minecraft:calcite
execute if score #zs room matches 3 run fill -32 203 -11 -25 203 -7 minecraft:podzol
execute if score #zs room matches 3 run fill -37 201 -15 -36 207 -15 minecraft:calcite
execute if score #zs room matches 3 run fill -37 208 -15 -36 208 -15 minecraft:podzol
execute if score #zs room matches 3 run fill -36 201 -14 -36 207 -14 minecraft:calcite
execute if score #zs room matches 3 run fill -36 208 -14 -36 208 -14 minecraft:podzol
execute if score #zs room matches 3 run fill -36 201 -5 -36 207 -4 minecraft:calcite
execute if score #zs room matches 3 run fill -36 208 -5 -36 208 -4 minecraft:podzol
execute if score #zs room matches 3 run fill -37 201 -4 -37 207 -4 minecraft:calcite
execute if score #zs room matches 3 run fill -37 208 -4 -37 208 -4 minecraft:podzol
execute if score #zs room matches 3 run fill -37 201 -14 -37 207 -14 minecraft:diorite
execute if score #zs room matches 3 run fill -37 208 -14 -37 208 -14 minecraft:podzol
execute if score #zs room matches 3 run fill -37 201 -5 -37 207 -5 minecraft:diorite
execute if score #zs room matches 3 run fill -37 208 -5 -37 208 -5 minecraft:podzol
execute if score #zs room matches 3 run fill -40 186 6 -30 199 11 minecraft:stone
execute if score #zs room matches 3 run fill -39 186 7 -31 186 10 minecraft:clay
execute if score #zs room matches 3 run fill -39 187 7 -31 188 10 minecraft:water
execute if score #zs room matches 3 run fill -39 189 7 -31 201 10 minecraft:air
execute if score #zs room matches 3 run fill -31 199 -6 -28 199 -5 minecraft:clay
execute if score #zs room matches 3 run fill -31 200 -6 -28 200 -5 minecraft:water
execute if score #zs room matches 3 run fill -25 199 1 -22 199 3 minecraft:clay
execute if score #zs room matches 3 run fill -25 200 1 -22 200 3 minecraft:water
execute if score #zs room matches 3 run fill -28 199 11 -27 199 13 minecraft:clay
execute if score #zs room matches 3 run fill -28 200 11 -27 200 13 minecraft:water
execute if score #zs room matches 3 run fill -32 200 -5 -32 200 -5 minecraft:sand
execute if score #zs room matches 3 run fill -25 200 0 -22 200 0 minecraft:sand
execute if score #zs room matches 3 run fill -27 200 10 -27 200 10 minecraft:sand
execute if score #zs room matches 3 run setblock -31 200 -5 minecraft:seagrass
execute if score #zs room matches 3 run setblock -25 200 1 minecraft:seagrass
execute if score #zs room matches 4 positioned -26 201 -14 run function rlk:room/prop/fo_crates
execute if score #zs room matches 5 positioned -35 202 13 run function rlk:room/prop/fo_crates
execute if score #zs room matches 5 positioned -29 201 5 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 5 positioned -34 202 -6 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 5 positioned -37 202 3 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 5 positioned -39 203 -2 run function rlk:room/prop/fo_crates
execute if score #zs room matches 5 positioned -39 202 4 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 5 positioned -30 201 -13 run function rlk:room/prop/fo_rock
execute if score #zs room matches 5 positioned -29 201 14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -26 201 17 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -37 202 -7 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -33 201 15 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -23 201 18 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -24 201 7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -37 201 18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -38 203 -3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -33 201 12 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned -29 201 -15 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -29 201 6 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -22 201 -12 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned -24 201 -17 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -31 202 -14 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -26 201 -12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -23 201 -2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -38 201 7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 run setblock -37 209 -5 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -37 209 -4 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -36 209 -15 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -36 209 -5 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -36 209 -4 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 positioned -27 201 6 run function rlk:room/prop/fo_tree
return 6
