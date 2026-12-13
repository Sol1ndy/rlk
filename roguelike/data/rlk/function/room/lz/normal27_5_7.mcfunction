# 구역 건설 (normal27_5, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 -40 59 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 -40 40 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 -40 59 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 -40 58 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 -39 58 208 -21 minecraft:air
execute if score #zs room matches 1 run fill 41 209 -39 58 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 40 200 -20 59 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill 40 201 -20 40 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 59 201 -20 59 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 -1 58 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 41 201 -20 58 208 -2 minecraft:air
execute if score #zs room matches 3 run fill 41 209 -20 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 49 200 -35 52 200 -32 minecraft:gravel
execute if score #zs room matches 3 run fill 49 200 -37 53 200 -35 minecraft:moss_block
execute if score #zs room matches 3 run fill 50 200 -10 54 200 -8 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 42 200 -7 44 200 -4 minecraft:calcite
execute if score #zs room matches 3 run fill 54 200 -9 58 200 -8 minecraft:gravel
execute if score #zs room matches 3 run fill 40 209 -27 40 209 -22 minecraft:diorite
execute if score #zs room matches 3 run fill 40 210 -35 40 210 -30 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 40 201 -29 40 202 -26 minecraft:calcite
execute if score #zs room matches 3 run fill 40 203 -25 40 203 -23 minecraft:moss_block
execute if score #zs room matches 3 run fill 59 210 -25 59 210 -22 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 59 207 -35 59 210 -30 minecraft:diorite
execute if score #zs room matches 3 run fill 59 210 -32 59 210 -29 minecraft:calcite
execute if score #zs room matches 3 run fill 54 210 -40 57 210 -40 minecraft:calcite
execute if score #zs room matches 3 run fill 41 207 -40 46 210 -40 minecraft:calcite
execute if score #zs room matches 3 run fill 43 209 -40 43 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 44 209 -40 48 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 49 209 -40 53 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 40 209 -8 40 210 -8 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 40 209 -6 40 210 -3 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 40 209 -7 40 210 -3 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 40 206 -20 40 209 -18 minecraft:prismarine
execute if score #zs room matches 3 run fill 40 209 -7 40 210 -4 minecraft:diorite
execute if score #zs room matches 3 run fill 59 210 -15 59 210 -11 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill 59 201 -1 59 202 -1 minecraft:calcite
execute if score #zs room matches 3 run fill 59 206 -16 59 206 -16 minecraft:calcite
execute if score #zs room matches 3 run fill 41 204 -1 46 204 -1 minecraft:calcite
execute if score #zs room matches 3 run fill 49 208 -1 51 210 -1 minecraft:dark_prismarine
execute if score #zs room matches 3 run fill 45 210 -1 46 210 -1 minecraft:diorite
execute if score #zs room matches 3 run fill 40 210 -40 40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 59 210 -40 59 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 41 210 -40 58 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 41 210 -39 58 210 -21 minecraft:air
execute if score #zs room matches 3 run fill 40 210 -20 40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 41 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 41 210 -20 58 210 -2 minecraft:air
execute if score #zs room matches 3 run fill 45 201 -39 46 201 -37 minecraft:podzol
execute if score #zs room matches 3 run fill 41 201 -37 44 201 -37 minecraft:podzol
execute if score #zs room matches 3 run fill 46 201 -36 46 201 -35 minecraft:podzol
execute if score #zs room matches 3 run fill 46 201 -31 49 201 -31 minecraft:podzol
execute if score #zs room matches 3 run fill 46 201 -30 46 201 -25 minecraft:podzol
execute if score #zs room matches 3 run fill 49 201 -30 50 201 -25 minecraft:podzol
execute if score #zs room matches 3 run fill 47 201 -28 48 201 -25 minecraft:podzol
execute if score #zs room matches 3 run fill 42 201 -24 45 201 -22 minecraft:podzol
execute if score #zs room matches 3 run fill 41 201 -23 41 201 -22 minecraft:podzol
execute if score #zs room matches 3 run fill 45 201 -21 45 201 -16 minecraft:podzol
execute if score #zs room matches 3 run fill 46 201 -15 47 201 -15 minecraft:podzol
execute if score #zs room matches 3 run fill 47 201 -14 47 201 -12 minecraft:podzol
execute if score #zs room matches 3 run fill 41 201 -13 41 201 -11 minecraft:podzol
execute if score #zs room matches 3 run fill 45 201 -13 46 201 -12 minecraft:podzol
execute if score #zs room matches 3 run fill 42 201 -12 44 201 -11 minecraft:podzol
execute if score #zs room matches 3 run fill 45 201 -11 45 201 -11 minecraft:podzol
execute if score #zs room matches 3 run fill 41 201 -39 44 201 -38 minecraft:dirt
execute if score #zs room matches 3 run fill 41 202 -39 44 202 -38 minecraft:podzol
execute if score #zs room matches 3 run fill 44 201 -21 44 201 -13 minecraft:dirt
execute if score #zs room matches 3 run fill 44 202 -21 44 202 -13 minecraft:podzol
execute if score #zs room matches 3 run fill 41 201 -18 43 201 -14 minecraft:dirt
execute if score #zs room matches 3 run fill 41 202 -18 43 202 -14 minecraft:podzol
execute if score #zs room matches 3 run fill 45 201 -15 45 201 -14 minecraft:dirt
execute if score #zs room matches 3 run fill 45 202 -15 45 202 -14 minecraft:podzol
execute if score #zs room matches 3 run fill 46 201 -14 46 201 -14 minecraft:dirt
execute if score #zs room matches 3 run fill 46 202 -14 46 202 -14 minecraft:podzol
execute if score #zs room matches 3 run fill 42 201 -13 43 201 -13 minecraft:dirt
execute if score #zs room matches 3 run fill 42 202 -13 43 202 -13 minecraft:podzol
execute if score #zs room matches 3 run fill 48 201 -30 48 206 -29 minecraft:calcite
execute if score #zs room matches 3 run fill 48 207 -30 48 207 -29 minecraft:podzol
execute if score #zs room matches 3 run fill 47 201 -30 47 206 -29 minecraft:diorite
execute if score #zs room matches 3 run fill 47 207 -30 47 207 -29 minecraft:podzol
execute if score #zs room matches 3 run fill 42 201 -21 43 207 -19 minecraft:calcite
execute if score #zs room matches 3 run fill 42 208 -21 43 208 -19 minecraft:podzol
execute if score #zs room matches 3 run fill 41 201 -21 41 207 -19 minecraft:diorite
execute if score #zs room matches 3 run fill 41 208 -21 41 208 -19 minecraft:podzol
execute if score #zs room matches 3 run fill 52 186 -31 57 199 -26 minecraft:stone
execute if score #zs room matches 3 run fill 49 186 -15 54 199 -9 minecraft:stone
execute if score #zs room matches 4 run fill 53 186 -30 56 186 -27 minecraft:clay
execute if score #zs room matches 5 run fill 53 187 -30 56 188 -27 minecraft:water
execute if score #zs room matches 5 run fill 53 189 -30 56 201 -27 minecraft:air
execute if score #zs room matches 5 run fill 50 186 -14 53 186 -10 minecraft:clay
execute if score #zs room matches 5 run fill 50 187 -14 53 188 -10 minecraft:water
execute if score #zs room matches 5 run fill 50 189 -14 53 201 -10 minecraft:air
execute if score #zs room matches 5 run fill 47 199 -39 55 199 -37 minecraft:clay
execute if score #zs room matches 5 run fill 47 200 -39 55 200 -37 minecraft:water
execute if score #zs room matches 5 run fill 47 199 -36 54 199 -36 minecraft:clay
execute if score #zs room matches 5 run fill 47 200 -36 54 200 -36 minecraft:water
execute if score #zs room matches 5 run fill 41 199 -10 41 199 -9 minecraft:clay
execute if score #zs room matches 5 run fill 41 200 -10 41 200 -9 minecraft:water
execute if score #zs room matches 5 run fill 44 199 -9 47 199 -8 minecraft:clay
execute if score #zs room matches 5 run fill 44 200 -9 47 200 -8 minecraft:water
execute if score #zs room matches 5 run fill 43 200 -10 43 200 -9 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 42 200 -9 42 200 -8 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 56 200 -39 56 200 -36 minecraft:sand
execute if score #zs room matches 5 run fill 55 200 -36 55 200 -35 minecraft:sand
execute if score #zs room matches 5 run fill 47 200 -35 54 200 -35 minecraft:sand
execute if score #zs room matches 5 run setblock 45 200 -9 minecraft:seagrass
execute if score #zs room matches 5 run setblock 45 200 -8 minecraft:seagrass
execute if score #zs room matches 5 run setblock 46 200 -9 minecraft:seagrass
execute if score #zs room matches 5 run setblock 48 200 -39 minecraft:seagrass
execute if score #zs room matches 5 run setblock 49 200 -38 minecraft:seagrass
execute if score #zs room matches 5 run setblock 50 200 -39 minecraft:seagrass
execute if score #zs room matches 5 run setblock 50 200 -36 minecraft:seagrass
execute if score #zs room matches 5 run setblock 53 200 -39 minecraft:seagrass
execute if score #zs room matches 5 run setblock 54 200 -39 minecraft:seagrass
execute if score #zs room matches 5 positioned 47 202 -26 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 5 positioned 57 201 -5 run function rlk:room/prop/fo_rock
execute if score #zs room matches 5 positioned 58 201 -36 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 5 positioned 51 201 -32 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 5 positioned 49 202 -25 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 5 positioned 55 201 -16 run function rlk:room/prop/fo_rock
execute if score #zs room matches 5 positioned 48 201 -23 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 58 201 -31 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 43 201 -25 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 52 201 -22 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned 53 201 -6 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 41 201 -32 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 55 201 -16 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 51 201 -30 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 49 201 -33 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned 47 201 -21 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 51 201 -8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 48 201 -15 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 58 201 -28 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 48 201 -13 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 44 203 -21 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 run setblock 41 209 -20 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 41 209 -19 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 42 209 -21 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 42 209 -19 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 43 209 -19 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 47 208 -29 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 48 208 -29 minecraft:short_grass keep
return 6
