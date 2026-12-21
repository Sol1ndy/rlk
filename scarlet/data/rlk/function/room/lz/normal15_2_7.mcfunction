# 구역 건설 (normal15_2, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -20 -60 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -20 -41 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -1 -41 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -19 -41 208 -2 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -19 -41 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 -40 -40 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -40 -22 209 -40 minecraft:stone
execute if score #zs room matches 3 run fill -39 201 -39 -22 208 -21 minecraft:air
execute if score #zs room matches 3 run fill -39 209 -39 -22 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 -1 -22 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 -20 -22 208 -2 minecraft:air
execute if score #zs room matches 4 run fill -40 209 -20 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -32 200 -9 -31 200 -8 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -47 200 -16 -43 200 -14 minecraft:moss_block
execute if score #zs room matches 4 run fill -38 200 -35 -34 200 -32 minecraft:calcite
execute if score #zs room matches 4 run fill -41 200 -16 -39 200 -13 minecraft:gravel
execute if score #zs room matches 4 run fill -39 200 -30 -35 200 -28 minecraft:moss_block
execute if score #zs room matches 4 run fill -34 200 -16 -30 200 -14 minecraft:moss_block
execute if score #zs room matches 4 run fill -37 200 -34 -33 200 -33 minecraft:calcite
execute if score #zs room matches 4 run fill -46 200 -9 -44 200 -6 minecraft:moss_block
execute if score #zs room matches 4 run fill -34 200 -16 -31 200 -13 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 209 -6 -60 210 -4 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 207 -17 -60 209 -16 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 209 -13 -60 210 -9 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 210 -5 -60 210 -2 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 204 -10 -60 207 -8 minecraft:calcite
execute if score #zs room matches 4 run fill -50 201 -20 -48 204 -20 minecraft:diorite
execute if score #zs room matches 4 run fill -53 209 -20 -52 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -45 210 -20 -42 210 -20 minecraft:calcite
execute if score #zs room matches 4 run fill -45 210 -1 -45 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -50 209 -1 -49 210 -1 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill -51 206 -1 -51 206 -1 minecraft:diorite
execute if score #zs room matches 4 run fill -60 210 -1 -58 210 -1 minecraft:prismarine
execute if score #zs room matches 4 run fill -40 209 -35 -40 210 -32 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 210 -35 -40 210 -32 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 207 -29 -40 207 -27 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill -21 209 -39 -21 210 -36 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 208 -33 -21 210 -33 minecraft:calcite
execute if score #zs room matches 4 run fill -21 209 -30 -21 210 -27 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 207 -29 -21 209 -24 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill -21 207 -28 -21 210 -23 minecraft:calcite
execute if score #zs room matches 4 run fill -36 205 -40 -36 208 -40 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill -34 210 -40 -29 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -28 203 -40 -28 206 -40 minecraft:calcite
execute if score #zs room matches 4 run fill -39 201 -40 -36 203 -40 minecraft:calcite
execute if score #zs room matches 4 run fill -34 208 -40 -31 210 -40 minecraft:diorite
execute if score #zs room matches 4 run fill -23 209 -40 -23 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 201 -13 -21 204 -9 minecraft:calcite
execute if score #zs room matches 4 run fill -21 202 -12 -21 202 -10 minecraft:prismarine
execute if score #zs room matches 4 run fill -21 203 -15 -21 203 -11 minecraft:calcite
execute if score #zs room matches 4 run fill -30 204 -1 -30 206 -1 minecraft:diorite
execute if score #zs room matches 4 run fill -24 209 -1 -24 210 -1 minecraft:calcite
execute if score #zs room matches 4 run fill -25 210 -1 -25 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -24 210 -1 -21 210 -1 minecraft:diorite
execute if score #zs room matches 4 run fill -35 207 -1 -33 207 -1 minecraft:calcite
execute if score #zs room matches 4 run fill -31 206 -1 -27 208 -1 minecraft:diorite
execute if score #zs room matches 4 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -20 -41 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -1 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -19 -41 210 -2 minecraft:air
execute if score #zs room matches 4 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -40 -22 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -39 -22 210 -21 minecraft:air
execute if score #zs room matches 4 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 -20 -22 210 -2 minecraft:air
execute if score #zs room matches 4 run fill -39 201 -39 -34 201 -37 minecraft:podzol
execute if score #zs room matches 4 run fill -28 201 -30 -22 201 -30 minecraft:podzol
execute if score #zs room matches 4 run fill -28 201 -29 -28 201 -26 minecraft:podzol
execute if score #zs room matches 4 run fill -22 201 -29 -22 201 -26 minecraft:podzol
execute if score #zs room matches 4 run fill -29 201 -28 -29 201 -28 minecraft:podzol
execute if score #zs room matches 4 run fill -27 201 -26 -27 201 -23 minecraft:podzol
execute if score #zs room matches 4 run fill -23 201 -26 -23 201 -25 minecraft:podzol
execute if score #zs room matches 4 run fill -26 201 -25 -24 201 -25 minecraft:podzol
execute if score #zs room matches 4 run fill -25 201 -24 -25 201 -24 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 -19 -55 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill -56 201 -18 -54 201 -18 minecraft:podzol
execute if score #zs room matches 4 run fill -55 201 -17 -54 201 -12 minecraft:podzol
execute if score #zs room matches 4 run fill -56 201 -12 -56 201 -10 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 -12 -35 201 -11 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 -11 -57 201 -10 minecraft:podzol
execute if score #zs room matches 4 run fill -55 201 -11 -55 201 -11 minecraft:podzol
execute if score #zs room matches 4 run fill -38 201 -11 -37 201 -10 minecraft:podzol
execute if score #zs room matches 4 run fill -51 201 -10 -49 201 -10 minecraft:podzol
execute if score #zs room matches 4 run fill -35 201 -10 -35 201 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -39 201 -9 -38 201 -9 minecraft:podzol
execute if score #zs room matches 4 run fill -38 201 -8 -38 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 -6 -37 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 -5 -36 201 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 -5 -32 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 -4 -34 201 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -28 201 -23 -28 201 -23 minecraft:calcite
execute if score #zs room matches 4 run fill -28 202 -23 -28 202 -23 minecraft:podzol
execute if score #zs room matches 4 run fill -51 201 -11 -51 201 -11 minecraft:calcite
execute if score #zs room matches 4 run fill -51 202 -11 -51 202 -11 minecraft:podzol
execute if score #zs room matches 4 run fill -49 201 -11 -49 201 -11 minecraft:calcite
execute if score #zs room matches 4 run fill -49 202 -11 -49 202 -11 minecraft:podzol
execute if score #zs room matches 4 run fill -27 201 -29 -23 201 -27 minecraft:dirt
execute if score #zs room matches 4 run fill -27 202 -29 -23 202 -27 minecraft:podzol
execute if score #zs room matches 4 run fill -26 201 -26 -24 201 -26 minecraft:dirt
execute if score #zs room matches 4 run fill -26 202 -26 -24 202 -26 minecraft:podzol
execute if score #zs room matches 4 run fill -28 201 -25 -28 201 -24 minecraft:dirt
execute if score #zs room matches 4 run fill -28 202 -25 -28 202 -24 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 -18 -57 201 -12 minecraft:dirt
execute if score #zs room matches 4 run fill -59 202 -18 -57 202 -12 minecraft:podzol
execute if score #zs room matches 4 run fill -56 201 -17 -56 201 -13 minecraft:dirt
execute if score #zs room matches 4 run fill -56 202 -17 -56 202 -13 minecraft:podzol
execute if score #zs room matches 4 run fill -50 201 -11 -50 201 -11 minecraft:dirt
execute if score #zs room matches 4 run fill -50 202 -11 -50 202 -11 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 -10 -36 201 -6 minecraft:dirt
execute if score #zs room matches 4 run fill -36 202 -10 -36 202 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 -9 -37 201 -7 minecraft:dirt
execute if score #zs room matches 4 run fill -37 202 -9 -37 202 -7 minecraft:podzol
execute if score #zs room matches 4 run fill -29 201 -25 -29 202 -25 minecraft:calcite
execute if score #zs room matches 4 run fill -29 203 -25 -29 203 -25 minecraft:podzol
execute if score #zs room matches 4 run fill -29 201 -23 -29 202 -23 minecraft:calcite
execute if score #zs room matches 4 run fill -29 203 -23 -29 203 -23 minecraft:podzol
execute if score #zs room matches 4 run fill -52 201 -16 -52 202 -13 minecraft:calcite
execute if score #zs room matches 4 run fill -52 203 -16 -52 203 -13 minecraft:podzol
execute if score #zs room matches 4 run fill -48 201 -16 -48 202 -13 minecraft:calcite
execute if score #zs room matches 4 run fill -48 203 -16 -48 203 -13 minecraft:podzol
execute if score #zs room matches 4 run fill -51 201 -12 -49 202 -12 minecraft:calcite
execute if score #zs room matches 4 run fill -51 203 -12 -49 203 -12 minecraft:podzol
execute if score #zs room matches 4 run fill -51 201 -16 -49 202 -13 minecraft:diorite
execute if score #zs room matches 4 run fill -51 203 -16 -49 203 -13 minecraft:podzol
execute if score #zs room matches 4 run fill -52 201 -12 -52 202 -12 minecraft:diorite
execute if score #zs room matches 4 run fill -52 203 -12 -52 203 -12 minecraft:podzol
execute if score #zs room matches 4 run fill -48 201 -12 -48 202 -12 minecraft:diorite
execute if score #zs room matches 4 run fill -48 203 -12 -48 203 -12 minecraft:podzol
execute if score #zs room matches 4 run fill -29 201 -24 -29 202 -24 minecraft:dirt
execute if score #zs room matches 4 run fill -29 203 -24 -29 203 -24 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 -26 -30 203 -25 minecraft:calcite
execute if score #zs room matches 4 run fill -36 204 -26 -30 204 -25 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 -24 -34 203 -23 minecraft:calcite
execute if score #zs room matches 4 run fill -36 204 -24 -34 204 -23 minecraft:podzol
execute if score #zs room matches 4 run fill -30 201 -24 -30 203 -23 minecraft:calcite
execute if score #zs room matches 4 run fill -30 204 -24 -30 204 -23 minecraft:podzol
execute if score #zs room matches 4 run fill -33 201 -24 -31 203 -23 minecraft:diorite
execute if score #zs room matches 4 run fill -33 204 -24 -31 204 -23 minecraft:podzol
execute if score #zs room matches 4 run fill -23 201 -24 -22 207 -20 minecraft:calcite
execute if score #zs room matches 4 run fill -23 208 -24 -22 208 -20 minecraft:podzol
execute if score #zs room matches 4 run fill -31 201 -18 -30 207 -17 minecraft:calcite
execute if score #zs room matches 4 run fill -31 208 -18 -30 208 -17 minecraft:podzol
execute if score #zs room matches 4 run fill -29 186 -40 -21 199 -32 minecraft:stone
execute if score #zs room matches 4 run fill -46 186 -7 -40 199 -1 minecraft:stone
execute if score #zs room matches 4 run fill -28 186 -39 -22 186 -33 minecraft:clay
execute if score #zs room matches 4 run fill -28 187 -39 -22 188 -33 minecraft:water
execute if score #zs room matches 4 run fill -28 189 -39 -22 201 -33 minecraft:air
execute if score #zs room matches 4 run fill -45 186 -6 -41 186 -2 minecraft:clay
execute if score #zs room matches 4 run fill -45 187 -6 -41 188 -2 minecraft:water
execute if score #zs room matches 4 run fill -45 189 -6 -41 201 -2 minecraft:air
execute if score #zs room matches 4 run fill -39 199 -33 -38 199 -32 minecraft:clay
execute if score #zs room matches 4 run fill -39 200 -33 -38 200 -32 minecraft:water
execute if score #zs room matches 4 run fill -37 199 -32 -37 199 -31 minecraft:clay
execute if score #zs room matches 4 run fill -37 200 -32 -37 200 -31 minecraft:water
execute if score #zs room matches 4 run fill -36 199 -31 -35 199 -30 minecraft:clay
execute if score #zs room matches 4 run fill -36 200 -31 -35 200 -30 minecraft:water
execute if score #zs room matches 4 run fill -31 199 -31 -31 199 -30 minecraft:clay
execute if score #zs room matches 4 run fill -31 200 -31 -31 200 -30 minecraft:water
execute if score #zs room matches 4 run fill -34 199 -30 -34 199 -29 minecraft:clay
execute if score #zs room matches 4 run fill -34 200 -30 -34 200 -29 minecraft:water
execute if score #zs room matches 4 run fill -35 199 -22 -31 199 -22 minecraft:clay
execute if score #zs room matches 4 run fill -35 200 -22 -31 200 -22 minecraft:water
execute if score #zs room matches 4 run fill -34 199 -21 -32 199 -21 minecraft:clay
execute if score #zs room matches 4 run fill -34 200 -21 -32 200 -21 minecraft:water
execute if score #zs room matches 4 run fill -53 199 -19 -43 199 -17 minecraft:clay
execute if score #zs room matches 4 run fill -53 200 -19 -43 200 -17 minecraft:water
execute if score #zs room matches 4 run fill -40 199 -18 -35 199 -13 minecraft:clay
execute if score #zs room matches 4 run fill -40 200 -18 -35 200 -13 minecraft:water
execute if score #zs room matches 4 run fill -34 199 -17 -34 199 -15 minecraft:clay
execute if score #zs room matches 4 run fill -34 200 -17 -34 200 -15 minecraft:water
execute if score #zs room matches 4 run fill -53 199 -16 -53 199 -16 minecraft:clay
execute if score #zs room matches 4 run fill -53 200 -16 -53 200 -16 minecraft:water
execute if score #zs room matches 4 run fill -47 199 -16 -43 199 -16 minecraft:clay
execute if score #zs room matches 4 run fill -47 200 -16 -43 200 -16 minecraft:water
execute if score #zs room matches 4 run fill -47 199 -15 -44 199 -15 minecraft:clay
execute if score #zs room matches 4 run fill -47 200 -15 -44 200 -15 minecraft:water
execute if score #zs room matches 4 run fill -40 199 -12 -37 199 -12 minecraft:clay
execute if score #zs room matches 4 run fill -40 200 -12 -37 200 -12 minecraft:water
execute if score #zs room matches 4 run fill -40 199 -11 -39 199 -10 minecraft:clay
execute if score #zs room matches 4 run fill -40 200 -11 -39 200 -10 minecraft:water
execute if score #zs room matches 4 run fill -33 200 -31 -32 200 -30 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -36 200 -22 -36 200 -21 minecraft:sand
execute if score #zs room matches 4 run fill -30 200 -22 -30 200 -21 minecraft:sand
execute if score #zs room matches 4 run fill -35 200 -21 -35 200 -19 minecraft:sand
execute if score #zs room matches 4 run fill -34 200 -20 -33 200 -20 minecraft:sand
execute if score #zs room matches 4 run fill -31 200 -20 -31 200 -20 minecraft:sand
execute if score #zs room matches 4 run fill -54 200 -19 -54 200 -19 minecraft:sand
execute if score #zs room matches 4 run fill -42 200 -19 -36 200 -19 minecraft:sand
execute if score #zs room matches 4 run fill -34 200 -19 -34 200 -18 minecraft:sand
execute if score #zs room matches 4 run fill -42 200 -18 -41 200 -15 minecraft:sand
execute if score #zs room matches 4 run fill -33 200 -18 -33 200 -15 minecraft:sand
execute if score #zs room matches 4 run fill -53 200 -15 -53 200 -15 minecraft:sand
execute if score #zs room matches 4 run fill -43 200 -15 -43 200 -14 minecraft:sand
execute if score #zs room matches 4 run fill -47 200 -14 -44 200 -14 minecraft:sand
execute if score #zs room matches 4 run fill -41 200 -14 -41 200 -9 minecraft:sand
execute if score #zs room matches 4 run fill -40 200 -9 -40 200 -9 minecraft:sand
execute if score #zs room matches 4 run setblock -51 200 -19 minecraft:seagrass
execute if score #zs room matches 4 run setblock -51 200 -18 minecraft:seagrass
execute if score #zs room matches 4 run setblock -46 200 -18 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 4 run setblock -46 200 -17 minecraft:seagrass
execute if score #zs room matches 4 run setblock -44 200 -19 minecraft:seagrass
execute if score #zs room matches 4 run setblock -43 200 -18 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 4 run setblock -39 200 -16 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 4 run setblock -39 200 -10 minecraft:seagrass
execute if score #zs room matches 4 run setblock -37 200 -17 minecraft:seagrass
execute if score #zs room matches 4 run setblock -35 200 -14 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 4 run setblock -33 200 -21 minecraft:seagrass
execute if score #zs room matches 5 positioned -35 202 -5 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 6 positioned -59 201 -7 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 7 positioned -27 203 -29 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 8 positioned -32 201 -36 run function rlk:room/prop/fo_crates
execute if score #zs room matches 8 positioned -30 201 -3 run function rlk:room/prop/fo_rock
execute if score #zs room matches 8 positioned -26 201 -19 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 8 positioned -27 201 -4 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 8 positioned -35 202 -9 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 8 positioned -53 201 -2 run function rlk:room/prop/fo_crates
execute if score #zs room matches 8 positioned -27 202 -25 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 8 positioned -36 203 -9 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -45 201 -9 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -33 201 -14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned -46 201 -9 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned -38 202 -10 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -30 201 -33 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned -31 201 -11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned -44 201 -4 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -52 204 -16 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -42 201 -19 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned -23 201 -17 run function rlk:room/prop/fo_white
execute if score #zs room matches 8 positioned -56 201 -7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned -39 201 -22 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -35 201 -29 run function rlk:room/prop/fo_white
execute if score #zs room matches 8 positioned -27 201 -10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned -35 202 -38 run function rlk:room/prop/fo_white
execute if score #zs room matches 8 positioned -24 201 -23 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -30 201 -34 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -54 201 -5 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned -29 201 -13 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -29 202 -28 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 run setblock -31 209 -18 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -31 209 -17 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -30 209 -18 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -30 209 -17 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -23 209 -24 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -23 209 -22 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -23 209 -20 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -22 209 -22 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -22 209 -21 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 9 positioned -56 201 -5 run function rlk:room/prop/fo_tree_b
return 9
