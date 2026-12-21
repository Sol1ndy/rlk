# 구역 건설 (normal12_3, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -40 -40 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -40 -22 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -39 -22 208 -21 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -39 -22 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 -20 -40 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -1 -22 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -20 -22 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -20 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -32 200 -5 -28 200 -2 minecraft:gravel
execute if score #zs room matches 3 run fill -35 200 -14 -34 200 -11 minecraft:gravel
execute if score #zs room matches 3 run fill -31 200 -28 -29 200 -26 minecraft:moss_block
execute if score #zs room matches 3 run fill -33 200 -8 -30 200 -7 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -35 200 -13 -32 200 -11 minecraft:moss_block
execute if score #zs room matches 3 run fill -27 200 -6 -26 200 -4 minecraft:gravel
execute if score #zs room matches 3 run fill -40 206 -32 -40 209 -28 minecraft:diorite
execute if score #zs room matches 3 run fill -40 209 -38 -40 210 -37 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -40 210 -35 -40 210 -33 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -21 205 -29 -21 208 -25 minecraft:moss_block
execute if score #zs room matches 3 run fill -21 202 -34 -21 204 -32 minecraft:diorite
execute if score #zs room matches 3 run fill -21 210 -21 -21 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -21 209 -38 -21 210 -35 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -34 201 -40 -29 203 -40 minecraft:calcite
execute if score #zs room matches 3 run fill -35 210 -40 -30 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -23 209 -40 -23 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -37 203 -40 -33 203 -40 minecraft:moss_block
execute if score #zs room matches 3 run fill -38 201 -40 -34 203 -40 minecraft:calcite
execute if score #zs room matches 3 run fill -40 206 -5 -40 209 -1 minecraft:dark_prismarine
execute if score #zs room matches 3 run fill -40 206 -18 -40 206 -18 minecraft:moss_block
execute if score #zs room matches 3 run fill -40 210 -14 -40 210 -10 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -40 210 -7 -40 210 -2 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -21 210 -18 -21 210 -15 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -21 210 -18 -21 210 -18 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -21 203 -9 -21 205 -4 minecraft:moss_block
execute if score #zs room matches 3 run fill -26 210 -1 -21 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -30 202 -1 -29 204 -1 minecraft:calcite
execute if score #zs room matches 3 run fill -34 210 -1 -31 210 -1 minecraft:diorite
execute if score #zs room matches 3 run fill -38 208 -1 -36 210 -1 minecraft:dark_prismarine
execute if score #zs room matches 3 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 -40 -22 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 -39 -22 210 -21 minecraft:air
execute if score #zs room matches 3 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 -20 -22 210 -2 minecraft:air
execute if score #zs room matches 3 run fill -38 201 -27 -34 201 -26 minecraft:podzol
execute if score #zs room matches 3 run fill -39 201 -26 -39 201 -26 minecraft:podzol
execute if score #zs room matches 3 run fill -33 201 -26 -32 201 -25 minecraft:podzol
execute if score #zs room matches 3 run fill -34 201 -25 -34 201 -25 minecraft:podzol
execute if score #zs room matches 3 run fill -35 201 -24 -35 201 -17 minecraft:podzol
execute if score #zs room matches 3 run fill -25 201 -24 -23 201 -17 minecraft:podzol
execute if score #zs room matches 3 run fill -22 201 -23 -22 201 -17 minecraft:podzol
execute if score #zs room matches 3 run fill -39 201 -19 -39 201 -18 minecraft:podzol
execute if score #zs room matches 3 run fill -38 201 -18 -36 201 -17 minecraft:podzol
execute if score #zs room matches 3 run fill -27 201 -15 -27 201 -15 minecraft:podzol
execute if score #zs room matches 3 run fill -36 201 -25 -35 201 -25 minecraft:dirt
execute if score #zs room matches 3 run fill -36 202 -25 -35 202 -25 minecraft:podzol
execute if score #zs room matches 3 run fill -36 201 -24 -36 201 -19 minecraft:dirt
execute if score #zs room matches 3 run fill -36 202 -24 -36 202 -19 minecraft:podzol
execute if score #zs room matches 3 run fill -39 201 -21 -37 201 -20 minecraft:dirt
execute if score #zs room matches 3 run fill -39 202 -21 -37 202 -20 minecraft:podzol
execute if score #zs room matches 3 run fill -38 201 -19 -37 201 -19 minecraft:dirt
execute if score #zs room matches 3 run fill -38 202 -19 -37 202 -19 minecraft:podzol
execute if score #zs room matches 3 run fill -26 201 -29 -25 205 -29 minecraft:calcite
execute if score #zs room matches 3 run fill -26 206 -29 -25 206 -29 minecraft:podzol
execute if score #zs room matches 3 run fill -26 201 -28 -25 205 -28 minecraft:diorite
execute if score #zs room matches 3 run fill -26 206 -28 -25 206 -28 minecraft:podzol
execute if score #zs room matches 3 run fill -39 201 -25 -37 207 -23 minecraft:calcite
execute if score #zs room matches 3 run fill -39 208 -25 -37 208 -23 minecraft:podzol
execute if score #zs room matches 3 run fill -39 201 -22 -37 207 -22 minecraft:diorite
execute if score #zs room matches 3 run fill -39 208 -22 -37 208 -22 minecraft:podzol
execute if score #zs room matches 3 run fill -30 186 -40 -21 199 -33 minecraft:stone
execute if score #zs room matches 3 run fill -29 186 -34 -21 199 -32 minecraft:stone
execute if score #zs room matches 3 run fill -29 186 -39 -22 186 -34 minecraft:clay
execute if score #zs room matches 3 run fill -29 187 -39 -22 188 -34 minecraft:water
execute if score #zs room matches 3 run fill -29 189 -39 -22 201 -34 minecraft:air
execute if score #zs room matches 3 run fill -28 186 -33 -22 186 -33 minecraft:clay
execute if score #zs room matches 3 run fill -28 187 -33 -22 188 -33 minecraft:water
execute if score #zs room matches 3 run fill -28 189 -33 -22 201 -33 minecraft:air
execute if score #zs room matches 3 run fill -37 199 -39 -36 199 -38 minecraft:clay
execute if score #zs room matches 3 run fill -37 200 -39 -36 200 -38 minecraft:water
execute if score #zs room matches 3 run fill -36 199 -37 -35 199 -32 minecraft:clay
execute if score #zs room matches 3 run fill -36 200 -37 -35 200 -32 minecraft:water
execute if score #zs room matches 3 run fill -34 199 -36 -32 199 -32 minecraft:clay
execute if score #zs room matches 3 run fill -34 200 -36 -32 200 -32 minecraft:water
execute if score #zs room matches 3 run fill -37 199 -35 -37 199 -28 minecraft:clay
execute if score #zs room matches 3 run fill -37 200 -35 -37 200 -28 minecraft:water
execute if score #zs room matches 3 run fill -36 199 -31 -36 199 -28 minecraft:clay
execute if score #zs room matches 3 run fill -36 200 -31 -36 200 -28 minecraft:water
execute if score #zs room matches 3 run fill -36 199 -16 -35 199 -15 minecraft:clay
execute if score #zs room matches 3 run fill -36 200 -16 -35 200 -15 minecraft:water
execute if score #zs room matches 3 run fill -34 199 -15 -28 199 -14 minecraft:clay
execute if score #zs room matches 3 run fill -34 200 -15 -28 200 -14 minecraft:water
execute if score #zs room matches 3 run fill -35 199 -14 -35 199 -14 minecraft:clay
execute if score #zs room matches 3 run fill -35 200 -14 -35 200 -14 minecraft:water
execute if score #zs room matches 3 run fill -37 200 -37 -37 200 -37 minecraft:sand
execute if score #zs room matches 3 run fill -38 200 -35 -38 200 -35 minecraft:sand
execute if score #zs room matches 3 run fill -38 200 -33 -38 200 -32 minecraft:sand
execute if score #zs room matches 3 run fill -33 200 -31 -33 200 -31 minecraft:sand
execute if score #zs room matches 3 run fill -37 200 -16 -37 200 -14 minecraft:sand
execute if score #zs room matches 3 run fill -36 200 -14 -36 200 -13 minecraft:sand
execute if score #zs room matches 3 run fill -27 200 -14 -27 200 -13 minecraft:sand
execute if score #zs room matches 3 run fill -35 200 -13 -28 200 -13 minecraft:sand
execute if score #zs room matches 3 run setblock -36 200 -35 minecraft:seagrass
execute if score #zs room matches 3 run setblock -35 200 -14 minecraft:seagrass
execute if score #zs room matches 3 run setblock -34 200 -33 minecraft:seagrass
execute if score #zs room matches 3 run setblock -33 200 -14 minecraft:seagrass
execute if score #zs room matches 3 run setblock -32 200 -35 minecraft:seagrass
execute if score #zs room matches 3 run setblock -32 200 -32 minecraft:seagrass
execute if score #zs room matches 3 run setblock -30 200 -14 minecraft:seagrass
execute if score #zs room matches 4 positioned -29 201 -27 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 5 positioned -37 201 -4 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 5 positioned -28 201 -11 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 5 positioned -37 201 -9 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 5 positioned -25 202 -21 run function rlk:room/prop/fo_ruin_z
execute if score #zs room matches 5 positioned -31 201 -10 run function rlk:room/prop/fo_ruin_z
execute if score #zs room matches 5 positioned -27 201 -37 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -31 201 -31 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -26 201 -34 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -29 201 -35 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -28 201 -37 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -31 201 -33 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -23 201 -2 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -29 201 -2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -31 201 -13 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned -37 201 -13 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -29 201 -35 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -29 201 -39 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -27 201 -6 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned -38 201 -31 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -31 201 -13 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned -28 201 -4 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -33 201 -8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned -30 201 -12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 run setblock -39 209 -24 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -39 209 -23 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -39 209 -22 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -38 209 -25 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -38 209 -22 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -37 209 -24 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -37 209 -23 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -26 207 -29 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -25 207 -28 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 positioned -34 201 -10 run function rlk:room/prop/fo_tree_b
return 6
