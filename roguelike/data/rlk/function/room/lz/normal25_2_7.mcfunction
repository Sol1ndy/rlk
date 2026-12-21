# 구역 건설 (normal25_2, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 3 run fill -35 200 14 -33 200 16 minecraft:gravel
execute if score #zs room matches 3 run fill -29 200 10 -25 200 13 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -26 200 7 -25 200 9 minecraft:moss_block
execute if score #zs room matches 3 run fill -32 200 -5 -30 200 -3 minecraft:moss_block
execute if score #zs room matches 3 run fill -33 200 -8 -30 200 -6 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -32 200 2 -30 200 3 minecraft:gravel
execute if score #zs room matches 3 run fill -38 200 13 -37 200 15 minecraft:calcite
execute if score #zs room matches 3 run fill -40 209 -14 -40 210 -9 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -40 210 -13 -40 210 -9 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -40 201 -16 -40 201 -11 minecraft:calcite
execute if score #zs room matches 3 run fill -40 205 -20 -40 206 -18 minecraft:calcite
execute if score #zs room matches 3 run fill -40 210 -4 -40 210 -1 minecraft:prismarine
execute if score #zs room matches 3 run fill -40 203 -11 -40 206 -9 minecraft:prismarine
execute if score #zs room matches 3 run fill -21 201 -17 -21 202 -13 minecraft:diorite
execute if score #zs room matches 3 run fill -21 209 -4 -21 210 -2 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -21 201 -9 -21 202 -5 minecraft:prismarine
execute if score #zs room matches 3 run fill -27 209 -20 -25 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -40 201 -20 -37 201 -20 minecraft:calcite
execute if score #zs room matches 3 run fill -28 210 -20 -23 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -28 202 -20 -28 203 -20 minecraft:diorite
execute if score #zs room matches 3 run fill -39 210 -20 -38 210 -20 minecraft:calcite
execute if score #zs room matches 3 run fill -26 204 -20 -24 206 -20 minecraft:diorite
execute if score #zs room matches 3 run fill -40 210 7 -40 210 10 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -40 205 7 -40 208 10 minecraft:calcite
execute if score #zs room matches 3 run fill -40 210 10 -40 210 14 minecraft:calcite
execute if score #zs room matches 3 run fill -40 209 0 -40 209 5 minecraft:moss_block
execute if score #zs room matches 3 run fill -21 206 3 -21 209 6 minecraft:moss_block
execute if score #zs room matches 3 run fill -21 201 9 -21 204 9 minecraft:moss_block
execute if score #zs room matches 3 run fill -21 206 14 -21 209 17 minecraft:prismarine
execute if score #zs room matches 3 run fill -21 209 7 -21 210 8 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -21 210 1 -21 210 6 minecraft:calcite
execute if score #zs room matches 3 run fill -33 209 19 -33 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -31 210 19 -31 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -35 209 19 -30 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -36 210 19 -36 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -28 209 19 -26 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -37 203 19 -35 206 19 minecraft:calcite
execute if score #zs room matches 3 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 -20 -22 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 -19 -22 210 -1 minecraft:air
execute if score #zs room matches 3 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 19 -22 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 0 -22 210 18 minecraft:air
execute if score #zs room matches 3 run fill -39 201 -3 -35 201 -3 minecraft:podzol
execute if score #zs room matches 3 run fill -35 201 -2 -35 201 7 minecraft:podzol
execute if score #zs room matches 3 run fill -39 201 5 -38 201 7 minecraft:podzol
execute if score #zs room matches 3 run fill -34 201 5 -30 201 5 minecraft:podzol
execute if score #zs room matches 3 run fill -34 201 6 -33 201 7 minecraft:podzol
execute if score #zs room matches 3 run fill -37 201 7 -36 201 7 minecraft:podzol
execute if score #zs room matches 3 run fill -39 201 -2 -36 201 -2 minecraft:dirt
execute if score #zs room matches 3 run fill -39 202 -2 -36 202 -2 minecraft:podzol
execute if score #zs room matches 3 run fill -36 201 -1 -36 201 4 minecraft:dirt
execute if score #zs room matches 3 run fill -36 202 -1 -36 202 4 minecraft:podzol
execute if score #zs room matches 3 run fill -39 201 -1 -37 207 4 minecraft:calcite
execute if score #zs room matches 3 run fill -39 208 -1 -37 208 4 minecraft:podzol
execute if score #zs room matches 3 run fill -37 201 5 -36 207 5 minecraft:calcite
execute if score #zs room matches 3 run fill -37 208 5 -36 208 5 minecraft:podzol
execute if score #zs room matches 3 run fill -37 201 6 -37 207 6 minecraft:calcite
execute if score #zs room matches 3 run fill -37 208 6 -37 208 6 minecraft:podzol
execute if score #zs room matches 3 run fill -36 201 6 -36 207 6 minecraft:diorite
execute if score #zs room matches 3 run fill -36 208 6 -36 208 6 minecraft:podzol
execute if score #zs room matches 3 run fill -31 186 7 -27 199 19 minecraft:stone
execute if score #zs room matches 3 run fill -38 186 9 -33 199 17 minecraft:stone
execute if score #zs room matches 4 run fill -30 186 8 -28 186 18 minecraft:clay
execute if score #zs room matches 5 run fill -30 187 8 -28 188 18 minecraft:water
execute if score #zs room matches 5 run fill -30 189 8 -28 201 18 minecraft:air
execute if score #zs room matches 6 run fill -37 186 10 -34 186 16 minecraft:clay
execute if score #zs room matches 6 run fill -37 187 10 -34 188 16 minecraft:water
execute if score #zs room matches 6 run fill -37 189 10 -34 201 16 minecraft:air
execute if score #zs room matches 6 run fill -34 199 -19 -22 199 -17 minecraft:clay
execute if score #zs room matches 6 run fill -34 200 -19 -22 200 -17 minecraft:water
execute if score #zs room matches 6 run fill -34 199 -16 -27 199 -15 minecraft:clay
execute if score #zs room matches 6 run fill -34 200 -16 -27 200 -15 minecraft:water
execute if score #zs room matches 6 run fill -33 199 -14 -27 199 -14 minecraft:clay
execute if score #zs room matches 6 run fill -33 200 -14 -27 200 -14 minecraft:water
execute if score #zs room matches 6 run fill -35 200 -19 -35 200 -17 minecraft:sand
execute if score #zs room matches 6 run fill -34 200 -14 -34 200 -13 minecraft:sand
execute if score #zs room matches 6 run fill -33 200 -13 -27 200 -13 minecraft:sand
execute if score #zs room matches 6 run setblock -33 200 -19 minecraft:seagrass
execute if score #zs room matches 6 run setblock -33 200 -14 minecraft:seagrass
execute if score #zs room matches 6 run setblock -32 200 -16 minecraft:seagrass
execute if score #zs room matches 6 run setblock -31 200 -15 minecraft:seagrass
execute if score #zs room matches 6 run setblock -28 200 -18 minecraft:seagrass
execute if score #zs room matches 6 run setblock -27 200 -15 minecraft:seagrass
execute if score #zs room matches 6 run setblock -22 200 -18 minecraft:seagrass
execute if score #zs room matches 6 positioned -32 201 -9 run function rlk:room/prop/fo_rock
execute if score #zs room matches 6 positioned -28 201 -6 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 6 positioned -37 201 -4 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 6 positioned -39 201 14 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 6 positioned -34 201 -5 run function rlk:room/prop/fo_ruin_x
execute if score #zs room matches 6 positioned -22 201 -4 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 6 positioned -28 201 6 run function rlk:room/prop/fo_rock
execute if score #zs room matches 6 positioned -32 201 6 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 6 positioned -36 203 3 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -34 201 13 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -32 202 5 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -26 201 14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -36 201 -18 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -26 201 -1 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -37 201 -10 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -31 201 0 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -22 201 7 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -28 201 -3 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -26 201 -5 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -31 201 13 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -37 201 -13 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -31 201 16 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -22 201 -12 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -33 201 16 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -35 202 -2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -25 201 16 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 run setblock -39 209 -1 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -39 209 0 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -39 209 2 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -39 209 3 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -39 209 4 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -38 209 3 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -38 209 4 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -37 209 0 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -37 209 1 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -37 209 2 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -37 209 4 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -37 209 5 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -36 209 6 minecraft:short_grass keep
return 7
