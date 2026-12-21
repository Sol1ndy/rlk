# 구역 건설 (normal22_4, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -60 -21 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -60 -40 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 -60 -21 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -60 -22 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -59 -22 208 -41 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -59 -22 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 -40 -40 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -21 -21 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -40 -21 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -40 -21 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 -40 -2 209 -40 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 -21 -2 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 4 run fill -20 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -23 200 -40 -21 200 -39 minecraft:moss_block
execute if score #zs room matches 4 run fill -32 200 -38 -29 200 -37 minecraft:gravel
execute if score #zs room matches 4 run fill -24 200 -38 -20 200 -36 minecraft:moss_block
execute if score #zs room matches 4 run fill -10 200 -30 -7 200 -29 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -37 200 -35 -35 200 -33 minecraft:moss_block
execute if score #zs room matches 4 run fill -32 200 -34 -30 200 -33 minecraft:calcite
execute if score #zs room matches 4 run fill -27 200 -55 -25 200 -52 minecraft:calcite
execute if score #zs room matches 4 run fill -40 209 -57 -40 210 -55 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 205 -49 -40 208 -49 minecraft:calcite
execute if score #zs room matches 4 run fill -40 209 -55 -40 210 -50 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 206 -51 -40 209 -51 minecraft:prismarine
execute if score #zs room matches 4 run fill -21 205 -59 -21 207 -59 minecraft:diorite
execute if score #zs room matches 4 run fill -21 209 -58 -21 209 -57 minecraft:prismarine
execute if score #zs room matches 4 run fill -21 209 -57 -21 210 -52 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 205 -44 -21 205 -42 minecraft:calcite
execute if score #zs room matches 4 run fill -21 209 -44 -21 210 -42 minecraft:moss_block
execute if score #zs room matches 4 run fill -21 205 -49 -21 207 -45 minecraft:moss_block
execute if score #zs room matches 4 run fill -32 207 -60 -29 209 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill -22 209 -60 -21 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -36 210 -60 -36 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -30 204 -60 -25 207 -60 minecraft:prismarine
execute if score #zs room matches 4 run fill -40 209 -32 -40 210 -29 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 203 -32 -40 206 -27 minecraft:calcite
execute if score #zs room matches 4 run fill -40 201 -28 -40 202 -27 minecraft:diorite
execute if score #zs room matches 4 run fill -40 206 -28 -40 208 -28 minecraft:prismarine
execute if score #zs room matches 4 run fill -40 204 -25 -40 204 -23 minecraft:calcite
execute if score #zs room matches 4 run fill -28 202 -21 -25 202 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill -28 209 -21 -23 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -38 209 -21 -36 210 -21 minecraft:calcite
execute if score #zs room matches 4 run fill -34 201 -21 -31 201 -21 minecraft:diorite
execute if score #zs room matches 4 run fill -1 210 -26 -1 210 -22 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 210 -24 -1 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 210 -29 -1 210 -26 minecraft:moss_block
execute if score #zs room matches 4 run fill -11 205 -40 -9 205 -40 minecraft:diorite
execute if score #zs room matches 4 run fill -17 210 -40 -17 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -13 206 -40 -13 207 -40 minecraft:prismarine
execute if score #zs room matches 4 run fill -10 209 -40 -10 210 -40 minecraft:calcite
execute if score #zs room matches 4 run fill -18 205 -40 -16 208 -40 minecraft:diorite
execute if score #zs room matches 4 run fill -13 209 -21 -8 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -10 210 -21 -7 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -9 209 -21 -4 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -9 204 -21 -6 207 -21 minecraft:prismarine
execute if score #zs room matches 4 run fill -12 209 -21 -8 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 210 -60 -40 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -21 210 -60 -21 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -60 -22 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -59 -22 210 -41 minecraft:air
execute if score #zs room matches 4 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -21 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -40 -21 210 -22 minecraft:air
execute if score #zs room matches 4 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 -39 -2 210 -22 minecraft:air
execute if score #zs room matches 4 run fill -37 201 -52 -31 201 -52 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 -51 -37 201 -48 minecraft:podzol
execute if score #zs room matches 4 run fill -31 201 -51 -31 201 -48 minecraft:podzol
execute if score #zs room matches 4 run fill -38 201 -50 -38 201 -50 minecraft:podzol
execute if score #zs room matches 4 run fill -30 201 -50 -30 201 -50 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 -48 -36 201 -47 minecraft:podzol
execute if score #zs room matches 4 run fill -32 201 -48 -32 201 -47 minecraft:podzol
execute if score #zs room matches 4 run fill -35 201 -47 -33 201 -47 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 -46 -34 201 -46 minecraft:podzol
execute if score #zs room matches 4 run fill -23 201 -30 -23 201 -28 minecraft:podzol
execute if score #zs room matches 4 run fill -35 201 -29 -35 201 -26 minecraft:podzol
execute if score #zs room matches 4 run fill -24 201 -29 -24 201 -23 minecraft:podzol
execute if score #zs room matches 4 run fill -22 201 -29 -16 201 -29 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 -28 -36 201 -23 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -28 -16 201 -28 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 -27 -37 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill -25 201 -27 -25 201 -25 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -27 -15 201 -27 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -26 -17 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 -25 -27 201 -25 minecraft:podzol
execute if score #zs room matches 4 run fill -28 201 -24 -27 201 -23 minecraft:podzol
execute if score #zs room matches 4 run fill -23 201 -24 -23 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill -29 201 -23 -29 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill -22 201 -23 -22 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -23 -18 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill -28 201 -22 -28 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill -21 201 -22 -19 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 -51 -32 201 -49 minecraft:dirt
execute if score #zs room matches 4 run fill -36 202 -51 -32 202 -49 minecraft:podzol
execute if score #zs room matches 4 run fill -35 201 -48 -33 201 -48 minecraft:dirt
execute if score #zs room matches 4 run fill -35 202 -48 -33 202 -48 minecraft:podzol
execute if score #zs room matches 4 run fill -22 201 -28 -18 201 -24 minecraft:dirt
execute if score #zs room matches 4 run fill -22 202 -28 -18 202 -24 minecraft:podzol
execute if score #zs room matches 4 run fill -23 201 -27 -23 201 -25 minecraft:dirt
execute if score #zs room matches 4 run fill -23 202 -27 -23 202 -25 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -27 -17 201 -27 minecraft:dirt
execute if score #zs room matches 4 run fill -17 202 -27 -17 202 -27 minecraft:podzol
execute if score #zs room matches 4 run fill -35 201 -25 -35 201 -22 minecraft:dirt
execute if score #zs room matches 4 run fill -35 202 -25 -35 202 -22 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 -24 -29 201 -24 minecraft:dirt
execute if score #zs room matches 4 run fill -34 202 -24 -29 202 -24 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 -23 -30 201 -22 minecraft:dirt
execute if score #zs room matches 4 run fill -34 202 -23 -30 202 -22 minecraft:podzol
execute if score #zs room matches 4 run fill -21 201 -23 -19 201 -23 minecraft:dirt
execute if score #zs room matches 4 run fill -21 202 -23 -19 202 -23 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 -22 -36 201 -22 minecraft:dirt
execute if score #zs room matches 4 run fill -36 202 -22 -36 202 -22 minecraft:podzol
execute if score #zs room matches 4 run fill -39 201 -48 -39 205 -45 minecraft:calcite
execute if score #zs room matches 4 run fill -39 206 -48 -39 206 -45 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 -31 -36 205 -31 minecraft:calcite
execute if score #zs room matches 4 run fill -37 206 -31 -36 206 -31 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 -30 -36 205 -30 minecraft:calcite
execute if score #zs room matches 4 run fill -36 206 -30 -36 206 -30 minecraft:podzol
execute if score #zs room matches 4 run fill -39 201 -50 -39 205 -49 minecraft:diorite
execute if score #zs room matches 4 run fill -39 206 -50 -39 206 -49 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 -30 -37 205 -30 minecraft:diorite
execute if score #zs room matches 4 run fill -37 206 -30 -37 206 -30 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -37 -8 206 -36 minecraft:diorite
execute if score #zs room matches 4 run fill -9 207 -37 -8 207 -36 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 -45 -34 207 -45 minecraft:calcite
execute if score #zs room matches 4 run fill -34 208 -45 -34 208 -45 minecraft:podzol
execute if score #zs room matches 4 run fill -33 201 -46 -33 207 -44 minecraft:diorite
execute if score #zs room matches 4 run fill -33 208 -46 -33 208 -44 minecraft:podzol
execute if score #zs room matches 4 run fill -32 201 -45 -32 207 -45 minecraft:diorite
execute if score #zs room matches 4 run fill -32 208 -45 -32 208 -45 minecraft:podzol
execute if score #zs room matches 4 run fill -28 186 -60 -23 199 -55 minecraft:stone
execute if score #zs room matches 4 run fill -28 186 -53 -23 199 -46 minecraft:stone
execute if score #zs room matches 4 run fill -28 186 -44 -23 199 -40 minecraft:stone
execute if score #zs room matches 4 run fill -40 186 -41 -32 199 -35 minecraft:stone
execute if score #zs room matches 4 run fill -21 186 -40 -13 199 -31 minecraft:stone
execute if score #zs room matches 4 run fill -27 186 -59 -24 186 -56 minecraft:clay
execute if score #zs room matches 4 run fill -27 187 -59 -24 188 -56 minecraft:water
execute if score #zs room matches 4 run fill -27 189 -59 -24 201 -56 minecraft:air
execute if score #zs room matches 4 run fill -27 186 -52 -24 186 -47 minecraft:clay
execute if score #zs room matches 4 run fill -27 187 -52 -24 188 -47 minecraft:water
execute if score #zs room matches 4 run fill -27 189 -52 -24 201 -47 minecraft:air
execute if score #zs room matches 4 run fill -27 186 -43 -24 186 -41 minecraft:clay
execute if score #zs room matches 4 run fill -27 187 -43 -24 188 -41 minecraft:water
execute if score #zs room matches 4 run fill -27 189 -43 -24 201 -41 minecraft:air
execute if score #zs room matches 4 run fill -39 186 -40 -33 186 -36 minecraft:clay
execute if score #zs room matches 4 run fill -39 187 -40 -33 188 -36 minecraft:water
execute if score #zs room matches 4 run fill -39 189 -40 -33 201 -36 minecraft:air
execute if score #zs room matches 4 run fill -20 186 -39 -14 186 -32 minecraft:clay
execute if score #zs room matches 4 run fill -20 187 -39 -14 188 -32 minecraft:water
execute if score #zs room matches 4 run fill -20 189 -39 -14 201 -32 minecraft:air
execute if score #zs room matches 4 run fill -33 199 -59 -32 199 -57 minecraft:clay
execute if score #zs room matches 4 run fill -33 200 -59 -32 200 -57 minecraft:water
execute if score #zs room matches 4 run fill -35 199 -54 -34 199 -54 minecraft:clay
execute if score #zs room matches 4 run fill -35 200 -54 -34 200 -54 minecraft:water
execute if score #zs room matches 4 run fill -34 199 -53 -33 199 -53 minecraft:clay
execute if score #zs room matches 4 run fill -34 200 -53 -33 200 -53 minecraft:water
execute if score #zs room matches 4 run fill -30 199 -39 -30 199 -35 minecraft:clay
execute if score #zs room matches 4 run fill -30 200 -39 -30 200 -35 minecraft:water
execute if score #zs room matches 4 run fill -29 199 -38 -23 199 -35 minecraft:clay
execute if score #zs room matches 4 run fill -29 200 -38 -23 200 -35 minecraft:water
execute if score #zs room matches 4 run fill -25 199 -34 -23 199 -34 minecraft:clay
execute if score #zs room matches 4 run fill -25 200 -34 -23 200 -34 minecraft:water
execute if score #zs room matches 4 run fill -7 199 -30 -7 199 -27 minecraft:clay
execute if score #zs room matches 4 run fill -7 200 -30 -7 200 -27 minecraft:water
execute if score #zs room matches 4 run fill -15 199 -29 -8 199 -28 minecraft:clay
execute if score #zs room matches 4 run fill -15 200 -29 -8 200 -28 minecraft:water
execute if score #zs room matches 4 run fill -14 199 -27 -8 199 -27 minecraft:clay
execute if score #zs room matches 4 run fill -14 200 -27 -8 200 -27 minecraft:water
execute if score #zs room matches 4 run fill -34 200 -56 -33 200 -55 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -25 200 -33 -23 200 -33 minecraft:sand
execute if score #zs room matches 4 run fill -11 200 -30 -11 200 -30 minecraft:sand
execute if score #zs room matches 4 run setblock -32 200 -59 minecraft:seagrass
execute if score #zs room matches 4 run setblock -32 200 -57 minecraft:seagrass
execute if score #zs room matches 4 run setblock -30 200 -37 minecraft:seagrass
execute if score #zs room matches 4 run setblock -25 200 -37 minecraft:seagrass
execute if score #zs room matches 4 run setblock -13 200 -27 minecraft:seagrass
execute if score #zs room matches 4 run setblock -11 200 -29 minecraft:seagrass
execute if score #zs room matches 4 run setblock -9 200 -29 minecraft:seagrass
execute if score #zs room matches 5 positioned -17 202 -25 run function rlk:room/prop/fo_ruin_z
execute if score #zs room matches 6 positioned -34 203 -50 run function rlk:room/prop/fo_crates
execute if score #zs room matches 7 positioned -11 201 -33 run function rlk:room/prop/fo_rock
execute if score #zs room matches 8 positioned -39 201 -54 run function rlk:room/prop/fo_rock
execute if score #zs room matches 9 positioned -13 201 -37 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 10 positioned -28 201 -43 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned -23 201 -59 run function rlk:room/prop/fo_rock
execute if score #zs room matches 10 positioned -22 201 -53 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 10 positioned -39 201 -27 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned -30 201 -54 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 10 positioned -20 201 -31 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 10 positioned -6 201 -34 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -26 201 -44 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -33 201 -27 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -37 201 -56 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -36 202 -27 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -5 201 -26 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -12 201 -37 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -34 201 -59 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -24 201 -39 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -15 201 -22 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -17 203 -27 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -39 201 -36 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -36 201 -37 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -15 201 -31 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -25 201 -52 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -38 201 -58 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -32 203 -24 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -11 201 -35 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -36 201 -38 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -11 201 -31 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -36 201 -42 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -6 201 -23 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -39 201 -32 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -29 201 -29 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 run setblock -39 207 -50 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -39 207 -49 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -39 207 -47 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -34 209 -45 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -33 209 -46 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -33 209 -45 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -33 209 -44 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -32 209 -45 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -9 208 -37 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -8 208 -37 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -8 208 -36 minecraft:short_grass keep
return 11
