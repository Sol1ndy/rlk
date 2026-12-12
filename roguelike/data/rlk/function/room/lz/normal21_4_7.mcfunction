# 구역 건설 (normal21_4, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -40 -1 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -21 -1 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -39 -1 208 -22 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -39 -1 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill 19 201 -40 19 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 -40 18 209 -40 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 -21 18 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 -39 18 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 0 209 -39 18 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 6 200 -26 10 200 -25 minecraft:gravel
execute if score #zs room matches 3 run fill 11 200 -37 15 200 -35 minecraft:gravel
execute if score #zs room matches 3 run fill 14 200 -29 16 200 -26 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -8 200 -37 -6 200 -34 minecraft:calcite
execute if score #zs room matches 3 run fill -16 200 -24 -15 200 -23 minecraft:calcite
execute if score #zs room matches 3 run fill -3 200 -35 -1 200 -32 minecraft:calcite
execute if score #zs room matches 3 run fill 14 200 -30 16 200 -27 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -20 209 -37 -20 210 -35 minecraft:calcite
execute if score #zs room matches 3 run fill -20 206 -35 -20 208 -35 minecraft:diorite
execute if score #zs room matches 3 run fill -20 208 -26 -20 210 -23 minecraft:calcite
execute if score #zs room matches 3 run fill -20 208 -37 -20 209 -35 minecraft:calcite
execute if score #zs room matches 3 run fill -20 202 -37 -20 202 -33 minecraft:diorite
execute if score #zs room matches 3 run fill -7 210 -40 -4 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -4 209 -40 -1 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -14 205 -40 -12 207 -40 minecraft:prismarine
execute if score #zs room matches 3 run fill -5 202 -40 -3 202 -40 minecraft:calcite
execute if score #zs room matches 3 run fill -9 210 -40 -8 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -8 208 -40 -4 210 -40 minecraft:moss_block
execute if score #zs room matches 3 run fill -20 209 -21 -17 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -8 208 -21 -4 208 -21 minecraft:calcite
execute if score #zs room matches 3 run fill -18 210 -21 -15 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 209 -28 19 210 -23 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 210 -33 19 210 -30 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 201 -27 19 203 -24 minecraft:diorite
execute if score #zs room matches 3 run fill 19 201 -40 19 201 -40 minecraft:diorite
execute if score #zs room matches 3 run fill 11 205 -40 16 207 -40 minecraft:prismarine
execute if score #zs room matches 3 run fill 11 209 -40 11 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 12 201 -40 16 204 -40 minecraft:moss_block
execute if score #zs room matches 3 run fill 4 209 -40 5 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 10 209 -21 15 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 16 204 -21 16 207 -21 minecraft:calcite
execute if score #zs room matches 3 run fill 6 201 -21 8 202 -21 minecraft:dark_prismarine
execute if score #zs room matches 3 run fill 17 210 -21 19 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 12 205 -21 16 206 -21 minecraft:prismarine
execute if score #zs room matches 3 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -40 -1 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -21 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -39 -1 210 -22 minecraft:air
execute if score #zs room matches 3 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 0 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 0 210 -21 18 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 0 210 -39 18 210 -22 minecraft:air
execute if score #zs room matches 3 run fill 5 201 -33 7 201 -27 minecraft:podzol
execute if score #zs room matches 3 run fill 8 201 -32 8 201 -27 minecraft:podzol
execute if score #zs room matches 3 run fill 10 201 -32 10 201 -27 minecraft:podzol
execute if score #zs room matches 3 run fill 9 201 -31 9 201 -27 minecraft:podzol
execute if score #zs room matches 3 run fill 11 201 -31 11 201 -27 minecraft:podzol
execute if score #zs room matches 3 run fill -8 201 -30 -5 201 -30 minecraft:podzol
execute if score #zs room matches 3 run fill -6 201 -29 -5 201 -22 minecraft:podzol
execute if score #zs room matches 3 run fill -4 201 -25 -1 201 -24 minecraft:podzol
execute if score #zs room matches 3 run fill -4 201 -23 -3 201 -22 minecraft:podzol
execute if score #zs room matches 3 run fill -11 201 -34 -10 207 -33 minecraft:calcite
execute if score #zs room matches 3 run fill -11 208 -34 -10 208 -33 minecraft:podzol
execute if score #zs room matches 3 run fill 8 201 -33 8 207 -33 minecraft:calcite
execute if score #zs room matches 3 run fill 8 208 -33 8 208 -33 minecraft:podzol
execute if score #zs room matches 3 run fill -2 201 -23 1 207 -23 minecraft:calcite
execute if score #zs room matches 3 run fill -2 208 -23 1 208 -23 minecraft:podzol
execute if score #zs room matches 3 run fill -2 201 -22 -1 207 -22 minecraft:calcite
execute if score #zs room matches 3 run fill -2 208 -22 -1 208 -22 minecraft:podzol
execute if score #zs room matches 3 run fill 9 201 -34 9 207 -32 minecraft:diorite
execute if score #zs room matches 3 run fill 9 208 -34 9 208 -32 minecraft:podzol
execute if score #zs room matches 3 run fill 10 201 -33 10 207 -33 minecraft:diorite
execute if score #zs room matches 3 run fill 10 208 -33 10 208 -33 minecraft:podzol
execute if score #zs room matches 3 run fill 0 201 -22 1 207 -22 minecraft:diorite
execute if score #zs room matches 3 run fill 0 208 -22 1 208 -22 minecraft:podzol
execute if score #zs room matches 3 run fill -13 186 -28 -8 199 -21 minecraft:stone
execute if score #zs room matches 4 run fill -20 186 -27 -12 199 -21 minecraft:stone
execute if score #zs room matches 4 run fill -12 186 -27 -9 186 -22 minecraft:clay
execute if score #zs room matches 4 run fill -12 187 -27 -9 188 -22 minecraft:water
execute if score #zs room matches 4 run fill -12 189 -27 -9 201 -22 minecraft:air
execute if score #zs room matches 4 run fill -19 186 -26 -13 186 -22 minecraft:clay
execute if score #zs room matches 4 run fill -19 187 -26 -13 188 -22 minecraft:water
execute if score #zs room matches 5 run fill -19 189 -26 -13 201 -22 minecraft:air
execute if score #zs room matches 5 run fill -5 199 -36 -1 199 -35 minecraft:clay
execute if score #zs room matches 5 run fill -5 200 -36 -1 200 -35 minecraft:water
execute if score #zs room matches 5 run fill -5 199 -34 -5 199 -32 minecraft:clay
execute if score #zs room matches 5 run fill -5 200 -34 -5 200 -32 minecraft:water
execute if score #zs room matches 5 run fill 13 199 -32 14 199 -28 minecraft:clay
execute if score #zs room matches 5 run fill 13 200 -32 14 200 -28 minecraft:water
execute if score #zs room matches 5 run fill 12 199 -28 12 199 -27 minecraft:clay
execute if score #zs room matches 5 run fill 12 200 -28 12 200 -27 minecraft:water
execute if score #zs room matches 5 run fill 13 199 -27 13 199 -27 minecraft:clay
execute if score #zs room matches 5 run fill 13 200 -27 13 200 -27 minecraft:water
execute if score #zs room matches 5 run fill 0 200 -36 0 200 -35 minecraft:sand
execute if score #zs room matches 5 run fill -6 200 -35 -6 200 -31 minecraft:sand
execute if score #zs room matches 5 run fill -5 200 -31 -5 200 -31 minecraft:sand
execute if score #zs room matches 5 run fill 12 200 -31 12 200 -31 minecraft:sand
execute if score #zs room matches 5 run fill 12 200 -29 12 200 -29 minecraft:sand
execute if score #zs room matches 5 run fill 14 200 -27 14 200 -27 minecraft:sand
execute if score #zs room matches 5 run setblock -5 200 -35 minecraft:seagrass
execute if score #zs room matches 5 run setblock -4 200 -36 minecraft:seagrass
execute if score #zs room matches 5 run setblock -3 200 -36 minecraft:seagrass
execute if score #zs room matches 5 run setblock 13 200 -30 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 5 positioned -14 201 -27 run function rlk:room/prop/fo_crates
execute if score #zs room matches 5 positioned -15 201 -39 run function rlk:room/prop/fo_crates
execute if score #zs room matches 5 positioned -14 201 -32 run function rlk:room/prop/fo_rock
execute if score #zs room matches 5 positioned -8 201 -25 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 5 positioned -9 201 -37 run function rlk:room/prop/fo_rock
execute if score #zs room matches 5 positioned 14 201 -36 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 5 positioned -4 202 -25 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 5 positioned 12 201 -22 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -10 201 -30 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned -4 202 -23 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 18 201 -31 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -4 201 -30 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -19 201 -24 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -15 201 -24 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -19 201 -28 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 0 201 -29 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -4 201 -39 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 12 201 -34 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned -10 201 -27 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -13 201 -38 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 17 201 -24 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -2 201 -28 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 5 201 -22 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -11 201 -27 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 run setblock -10 209 -34 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -10 209 -33 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -1 209 -22 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 0 209 -23 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 0 209 -22 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 1 209 -23 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 9 209 -33 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 9 209 -32 minecraft:birch_leaves[persistent=true] keep
return 6
