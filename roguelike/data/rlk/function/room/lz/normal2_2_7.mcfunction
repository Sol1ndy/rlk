# 구역 건설 (normal2_2, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 0 -40 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 0 -21 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 19 -21 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 1 -21 208 18 minecraft:air
execute if score #zs room matches 1 run fill -39 209 1 -21 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -20 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 2 run fill -20 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 3 run fill -20 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -28 200 10 -27 200 11 minecraft:gravel
execute if score #zs room matches 3 run fill -15 200 1 -14 200 4 minecraft:moss_block
execute if score #zs room matches 3 run fill -40 201 2 -40 202 7 minecraft:diorite
execute if score #zs room matches 3 run fill -40 208 1 -40 209 4 minecraft:moss_block
execute if score #zs room matches 3 run fill -40 201 7 -40 202 7 minecraft:diorite
execute if score #zs room matches 3 run fill -40 209 9 -40 210 11 minecraft:calcite
execute if score #zs room matches 3 run fill -40 209 4 -40 210 9 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -33 202 0 -32 204 0 minecraft:prismarine
execute if score #zs room matches 3 run fill -33 202 0 -28 205 0 minecraft:moss_block
execute if score #zs room matches 3 run fill -31 210 0 -27 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -38 210 0 -38 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -40 204 0 -35 207 0 minecraft:diorite
execute if score #zs room matches 3 run fill -38 208 0 -38 210 0 minecraft:dark_prismarine
execute if score #zs room matches 3 run fill -27 209 19 -22 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -38 201 19 -33 204 19 minecraft:moss_block
execute if score #zs room matches 3 run fill -25 203 19 -22 205 19 minecraft:calcite
execute if score #zs room matches 3 run fill -33 207 19 -33 208 19 minecraft:calcite
execute if score #zs room matches 3 run fill -30 206 19 -30 208 19 minecraft:diorite
execute if score #zs room matches 3 run fill -27 201 19 -24 203 19 minecraft:diorite
execute if score #zs room matches 3 run fill -1 202 10 -1 204 12 minecraft:diorite
execute if score #zs room matches 3 run fill -1 207 13 -1 209 16 minecraft:prismarine
execute if score #zs room matches 3 run fill -1 209 7 -1 210 7 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -5 206 0 -4 207 0 minecraft:calcite
execute if score #zs room matches 3 run fill -14 210 0 -14 210 0 minecraft:dark_prismarine
execute if score #zs room matches 3 run fill -18 203 0 -14 206 0 minecraft:dark_prismarine
execute if score #zs room matches 3 run fill -5 210 0 -3 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -15 206 19 -10 206 19 minecraft:diorite
execute if score #zs room matches 3 run fill -13 209 19 -9 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -15 206 19 -12 209 19 minecraft:diorite
execute if score #zs room matches 3 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 0 -21 210 0 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 19 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 1 -21 210 18 minecraft:air
execute if score #zs room matches 3 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -20 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -20 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -20 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 3 run fill -25 201 1 -21 201 1 minecraft:podzol
execute if score #zs room matches 3 run fill -26 201 2 -25 201 2 minecraft:podzol
execute if score #zs room matches 3 run fill -21 201 2 -20 201 2 minecraft:podzol
execute if score #zs room matches 3 run fill -26 201 3 -26 201 6 minecraft:podzol
execute if score #zs room matches 3 run fill -20 201 3 -20 201 5 minecraft:podzol
execute if score #zs room matches 3 run fill -24 201 5 -21 201 5 minecraft:podzol
execute if score #zs room matches 3 run fill -25 201 6 -25 201 7 minecraft:podzol
execute if score #zs room matches 3 run fill -14 201 8 -12 201 9 minecraft:podzol
execute if score #zs room matches 3 run fill -15 201 9 -15 201 14 minecraft:podzol
execute if score #zs room matches 3 run fill -11 201 9 -10 201 10 minecraft:podzol
execute if score #zs room matches 3 run fill -9 201 10 -9 201 16 minecraft:podzol
execute if score #zs room matches 3 run fill -10 201 11 -10 201 11 minecraft:podzol
execute if score #zs room matches 3 run fill -8 201 12 -8 201 14 minecraft:podzol
execute if score #zs room matches 3 run fill -30 201 13 -29 201 18 minecraft:podzol
execute if score #zs room matches 3 run fill -28 201 15 -28 201 18 minecraft:podzol
execute if score #zs room matches 3 run fill -17 201 15 -16 201 16 minecraft:podzol
execute if score #zs room matches 3 run fill -10 201 15 -10 201 17 minecraft:podzol
execute if score #zs room matches 3 run fill -27 201 16 -26 201 18 minecraft:podzol
execute if score #zs room matches 3 run fill -15 201 16 -15 201 17 minecraft:podzol
execute if score #zs room matches 3 run fill -11 201 16 -11 201 17 minecraft:podzol
execute if score #zs room matches 3 run fill -16 201 17 -16 201 17 minecraft:podzol
execute if score #zs room matches 3 run fill -14 201 17 -12 201 18 minecraft:podzol
execute if score #zs room matches 3 run fill -24 201 2 -22 201 4 minecraft:dirt
execute if score #zs room matches 3 run fill -24 202 2 -22 202 4 minecraft:podzol
execute if score #zs room matches 3 run fill -25 201 3 -25 201 5 minecraft:dirt
execute if score #zs room matches 3 run fill -25 202 3 -25 202 5 minecraft:podzol
execute if score #zs room matches 3 run fill -21 201 3 -21 201 4 minecraft:dirt
execute if score #zs room matches 3 run fill -21 202 3 -21 202 4 minecraft:podzol
execute if score #zs room matches 3 run fill -14 201 10 -12 201 16 minecraft:dirt
execute if score #zs room matches 3 run fill -14 202 10 -12 202 16 minecraft:podzol
execute if score #zs room matches 3 run fill -11 201 11 -11 201 15 minecraft:dirt
execute if score #zs room matches 3 run fill -11 202 11 -11 202 15 minecraft:podzol
execute if score #zs room matches 3 run fill -10 201 12 -10 201 14 minecraft:dirt
execute if score #zs room matches 3 run fill -10 202 12 -10 202 14 minecraft:podzol
execute if score #zs room matches 3 run fill -15 201 15 -15 201 15 minecraft:dirt
execute if score #zs room matches 3 run fill -15 202 15 -15 202 15 minecraft:podzol
execute if score #zs room matches 3 run fill -24 201 18 -19 205 18 minecraft:calcite
execute if score #zs room matches 3 run fill -24 206 18 -19 206 18 minecraft:podzol
execute if score #zs room matches 3 run fill -27 201 13 -27 207 15 minecraft:calcite
execute if score #zs room matches 3 run fill -27 208 13 -27 208 15 minecraft:podzol
execute if score #zs room matches 3 run fill -26 201 14 -26 207 14 minecraft:calcite
execute if score #zs room matches 3 run fill -26 208 14 -26 208 14 minecraft:podzol
execute if score #zs room matches 3 run fill -28 201 14 -28 207 14 minecraft:diorite
execute if score #zs room matches 3 run fill -28 208 14 -28 208 14 minecraft:podzol
execute if score #zs room matches 3 run fill -38 186 0 -32 199 4 minecraft:stone
execute if score #zs room matches 3 run fill -38 186 6 -32 199 12 minecraft:stone
execute if score #zs room matches 3 run fill -37 186 11 -33 199 13 minecraft:stone
execute if score #zs room matches 3 run fill -38 186 14 -32 199 19 minecraft:stone
execute if score #zs room matches 3 run fill -37 186 1 -33 186 3 minecraft:clay
execute if score #zs room matches 3 run fill -37 187 1 -33 188 3 minecraft:water
execute if score #zs room matches 3 run fill -37 189 1 -33 201 3 minecraft:air
execute if score #zs room matches 3 run fill -37 186 7 -33 186 11 minecraft:clay
execute if score #zs room matches 3 run fill -37 187 7 -33 188 11 minecraft:water
execute if score #zs room matches 3 run fill -37 189 7 -33 201 11 minecraft:air
execute if score #zs room matches 3 run fill -36 186 12 -34 186 12 minecraft:clay
execute if score #zs room matches 3 run fill -36 187 12 -34 188 12 minecraft:water
execute if score #zs room matches 3 run fill -36 189 12 -34 201 12 minecraft:air
execute if score #zs room matches 3 run fill -37 186 15 -33 186 18 minecraft:clay
execute if score #zs room matches 3 run fill -37 187 15 -33 188 18 minecraft:water
execute if score #zs room matches 3 run fill -37 189 15 -33 201 18 minecraft:air
execute if score #zs room matches 3 run fill -14 199 1 -13 199 2 minecraft:clay
execute if score #zs room matches 3 run fill -14 200 1 -13 200 2 minecraft:water
execute if score #zs room matches 3 run fill -15 199 3 -14 199 6 minecraft:clay
execute if score #zs room matches 3 run fill -15 200 3 -14 200 6 minecraft:water
execute if score #zs room matches 3 run fill -9 199 3 -6 199 3 minecraft:clay
execute if score #zs room matches 3 run fill -9 200 3 -6 200 3 minecraft:water
execute if score #zs room matches 3 run fill -10 199 4 -7 199 6 minecraft:clay
execute if score #zs room matches 3 run fill -10 200 4 -7 200 6 minecraft:water
execute if score #zs room matches 3 run fill -29 199 7 -26 199 10 minecraft:clay
execute if score #zs room matches 3 run fill -29 200 7 -26 200 10 minecraft:water
execute if score #zs room matches 3 run fill -9 199 7 -7 199 7 minecraft:clay
execute if score #zs room matches 3 run fill -9 200 7 -7 200 7 minecraft:water
execute if score #zs room matches 3 run fill -25 199 8 -25 199 10 minecraft:clay
execute if score #zs room matches 3 run fill -25 200 8 -25 200 10 minecraft:water
execute if score #zs room matches 3 run fill -30 199 11 -29 199 11 minecraft:clay
execute if score #zs room matches 3 run fill -30 200 11 -29 200 11 minecraft:water
execute if score #zs room matches 3 run fill -30 199 12 -30 199 12 minecraft:clay
execute if score #zs room matches 3 run fill -30 200 12 -30 200 12 minecraft:water
execute if score #zs room matches 3 run fill -10 200 2 -9 200 2 minecraft:sand
execute if score #zs room matches 3 run fill -5 200 2 -5 200 2 minecraft:sand
execute if score #zs room matches 3 run fill -10 200 3 -10 200 3 minecraft:sand
execute if score #zs room matches 3 run fill -11 200 5 -11 200 7 minecraft:sand
execute if score #zs room matches 3 run fill -30 200 6 -28 200 6 minecraft:sand
execute if score #zs room matches 3 run fill -30 200 8 -30 200 8 minecraft:sand
execute if score #zs room matches 3 run fill -10 200 8 -8 200 8 minecraft:sand
execute if score #zs room matches 3 run fill -30 200 10 -30 200 10 minecraft:sand
execute if score #zs room matches 3 run setblock -30 200 12 minecraft:seagrass
execute if score #zs room matches 3 run setblock -29 200 7 minecraft:seagrass
execute if score #zs room matches 3 run setblock -29 200 11 minecraft:seagrass
execute if score #zs room matches 3 run setblock -28 200 9 minecraft:seagrass
execute if score #zs room matches 3 run setblock -26 200 7 minecraft:seagrass
execute if score #zs room matches 3 run setblock -25 200 9 minecraft:seagrass
execute if score #zs room matches 3 run setblock -15 200 3 minecraft:seagrass
execute if score #zs room matches 3 run setblock -14 200 4 minecraft:seagrass
execute if score #zs room matches 3 run setblock -13 200 2 minecraft:seagrass
execute if score #zs room matches 3 run setblock -8 200 6 minecraft:seagrass
execute if score #zs room matches 4 positioned -11 202 9 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 5 positioned -24 202 1 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 6 positioned -7 201 16 run function rlk:room/prop/fo_crates
execute if score #zs room matches 6 positioned -22 203 3 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 6 positioned -13 202 18 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 6 positioned -8 201 10 run function rlk:room/prop/fo_crates
execute if score #zs room matches 6 positioned -18 201 5 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 6 positioned -5 201 1 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 6 positioned -36 201 10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -32 201 2 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -19 201 3 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -4 201 4 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -10 202 17 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -23 201 8 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -34 201 6 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -2 201 3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -20 202 4 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -37 201 2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -19 201 10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -36 201 7 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -20 201 7 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -4 201 5 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -3 201 11 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -10 202 15 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -39 201 17 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 run setblock -28 209 14 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -27 209 15 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -26 209 14 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -24 207 18 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -23 207 18 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -22 207 18 minecraft:short_grass keep
return 7
