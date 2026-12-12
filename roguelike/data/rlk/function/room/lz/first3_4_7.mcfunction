# 구역 건설 (first3_4, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -20 -40 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -20 -22 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -1 -22 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -19 -22 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -19 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -30 200 -12 -28 200 -11 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -39 200 -16 -37 200 -15 minecraft:calcite
execute if score #zs room matches 2 run fill -40 204 -2 -40 204 -1 minecraft:prismarine
execute if score #zs room matches 2 run fill -40 206 -15 -40 207 -13 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill -40 206 -11 -40 208 -7 minecraft:prismarine
execute if score #zs room matches 2 run fill -40 210 -19 -40 210 -16 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 209 -13 -40 210 -9 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 205 -18 -21 206 -14 minecraft:calcite
execute if score #zs room matches 2 run fill -21 209 -6 -21 210 -2 minecraft:prismarine
execute if score #zs room matches 2 run fill -21 203 -8 -21 204 -7 minecraft:diorite
execute if score #zs room matches 2 run fill -21 201 -8 -21 201 -3 minecraft:moss_block
execute if score #zs room matches 2 run fill -26 210 -20 -25 210 -20 minecraft:calcite
execute if score #zs room matches 2 run fill -24 201 -20 -22 201 -20 minecraft:calcite
execute if score #zs room matches 2 run fill -40 205 -20 -35 208 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -30 201 -20 -29 203 -20 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill -29 209 -20 -24 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -36 209 -20 -36 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -35 201 -1 -33 202 -1 minecraft:prismarine
execute if score #zs room matches 2 run fill -33 202 -1 -33 203 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -31 201 -1 -30 202 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -34 202 -1 -33 202 -1 minecraft:prismarine
execute if score #zs room matches 2 run fill -40 210 -1 -36 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -26 210 -1 -23 210 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -20 -22 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -19 -22 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -28 201 -18 -27 201 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 -17 -22 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill -27 201 -15 -27 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 -18 -22 201 -18 minecraft:dirt
execute if score #zs room matches 2 run fill -26 202 -18 -22 202 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -30 201 -17 -29 206 -16 minecraft:calcite
execute if score #zs room matches 2 run fill -30 207 -17 -29 207 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -24 201 -19 -22 207 -19 minecraft:calcite
execute if score #zs room matches 2 run fill -24 208 -19 -22 208 -19 minecraft:podzol
execute if score #zs room matches 2 run fill -27 201 -19 -25 207 -19 minecraft:diorite
execute if score #zs room matches 2 run fill -27 208 -19 -25 208 -19 minecraft:podzol
execute if score #zs room matches 2 run fill -39 199 -5 -33 199 -4 minecraft:clay
execute if score #zs room matches 2 run fill -39 200 -5 -33 200 -4 minecraft:water
execute if score #zs room matches 2 run setblock -39 200 -4 minecraft:seagrass
execute if score #zs room matches 2 run setblock -38 200 -5 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 2 run setblock -37 200 -5 minecraft:seagrass
execute if score #zs room matches 2 positioned -36 201 -15 run function rlk:room/prop/fo_pipe_x
execute if score #zs room matches 2 positioned -33 201 -19 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -33 201 -14 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -24 201 -11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -35 201 -12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -36 201 -19 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -34 201 -8 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -23 201 -15 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -29 201 -10 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -34 201 -9 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 run setblock -30 208 -17 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -30 208 -16 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -27 209 -19 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -25 209 -19 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -24 209 -19 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -23 209 -19 minecraft:birch_leaves[persistent=true] keep
return 3
