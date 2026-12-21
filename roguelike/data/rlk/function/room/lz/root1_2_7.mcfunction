# 구역 건설 (root1_2, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 0 -40 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 0 -21 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 0 -22 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 19 -22 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 1 -22 208 18 minecraft:air
execute if score #zs room matches 2 run fill -39 209 1 -22 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -23 200 2 -22 200 3 minecraft:calcite
execute if score #zs room matches 2 run fill -30 200 14 -28 200 17 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -40 202 0 -40 204 3 minecraft:calcite
execute if score #zs room matches 2 run fill -40 201 8 -40 203 12 minecraft:prismarine
execute if score #zs room matches 2 run fill -40 203 0 -40 204 0 minecraft:calcite
execute if score #zs room matches 2 run fill -40 203 15 -40 204 16 minecraft:prismarine
execute if score #zs room matches 2 run fill -40 204 0 -40 205 2 minecraft:prismarine
execute if score #zs room matches 2 run fill -40 206 17 -40 208 18 minecraft:calcite
execute if score #zs room matches 2 run fill -21 210 2 -21 210 2 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 209 9 -21 210 12 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 209 9 -21 210 10 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -34 204 0 -34 204 0 minecraft:diorite
execute if score #zs room matches 2 run fill -28 210 0 -25 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -39 210 0 -35 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -31 201 0 -30 201 0 minecraft:moss_block
execute if score #zs room matches 2 run fill -30 210 19 -29 210 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -37 210 19 -34 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -30 201 19 -28 202 19 minecraft:diorite
execute if score #zs room matches 2 run fill -29 201 19 -24 204 19 minecraft:diorite
execute if score #zs room matches 2 run fill -26 202 19 -26 202 19 minecraft:calcite
execute if score #zs room matches 2 run fill -32 207 19 -30 209 19 minecraft:diorite
execute if score #zs room matches 2 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 19 -22 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 1 -22 210 18 minecraft:air
execute if score #zs room matches 2 run fill -29 201 2 -29 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill -34 201 5 -30 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 6 -39 201 7 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 6 -35 201 6 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 7 -38 201 8 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 1 -39 201 5 minecraft:dirt
execute if score #zs room matches 2 run fill -39 202 1 -39 202 5 minecraft:podzol
execute if score #zs room matches 2 run fill -31 201 1 -30 201 4 minecraft:dirt
execute if score #zs room matches 2 run fill -31 202 1 -30 202 4 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 4 -38 201 6 minecraft:dirt
execute if score #zs room matches 2 run fill -38 202 4 -38 202 6 minecraft:podzol
execute if score #zs room matches 2 run fill -32 201 4 -32 201 4 minecraft:dirt
execute if score #zs room matches 2 run fill -32 202 4 -32 202 4 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 5 -35 201 5 minecraft:dirt
execute if score #zs room matches 2 run fill -37 202 5 -35 202 5 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 1 -32 202 2 minecraft:dirt
execute if score #zs room matches 2 run fill -38 203 1 -32 203 2 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 3 -35 202 3 minecraft:dirt
execute if score #zs room matches 2 run fill -38 203 3 -35 203 3 minecraft:podzol
execute if score #zs room matches 2 run fill -32 201 3 -32 202 3 minecraft:dirt
execute if score #zs room matches 2 run fill -32 203 3 -32 203 3 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 4 -35 202 4 minecraft:dirt
execute if score #zs room matches 2 run fill -37 203 4 -35 203 4 minecraft:podzol
execute if score #zs room matches 2 run fill -29 201 1 -27 207 1 minecraft:calcite
execute if score #zs room matches 2 run fill -29 208 1 -27 208 1 minecraft:podzol
execute if score #zs room matches 2 run fill -34 201 3 -33 207 4 minecraft:calcite
execute if score #zs room matches 2 run fill -34 208 3 -33 208 4 minecraft:podzol
execute if score #zs room matches 2 run fill -36 199 14 -35 199 15 minecraft:clay
execute if score #zs room matches 2 run fill -36 200 14 -35 200 15 minecraft:water
execute if score #zs room matches 2 run fill -34 199 15 -27 199 18 minecraft:clay
execute if score #zs room matches 2 run fill -34 200 15 -27 200 18 minecraft:water
execute if score #zs room matches 2 run fill -26 199 16 -26 199 18 minecraft:clay
execute if score #zs room matches 2 run fill -26 200 16 -26 200 18 minecraft:water
execute if score #zs room matches 2 run fill -35 200 16 -35 200 18 minecraft:sand
execute if score #zs room matches 2 run fill -25 200 16 -25 200 18 minecraft:sand
execute if score #zs room matches 2 run setblock -36 200 14 minecraft:seagrass
execute if score #zs room matches 2 run setblock -36 200 15 minecraft:seagrass
execute if score #zs room matches 2 run setblock -32 200 16 minecraft:seagrass
execute if score #zs room matches 2 run setblock -30 200 16 minecraft:seagrass
execute if score #zs room matches 2 run setblock -29 200 18 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 2 run setblock -28 200 18 minecraft:seagrass
execute if score #zs room matches 2 positioned -26 201 15 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -30 203 1 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -33 201 10 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -24 201 3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -28 201 6 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -33 204 2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -26 201 6 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -22 201 15 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -39 202 6 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 run setblock -34 209 3 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -34 209 4 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -33 209 3 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -29 209 1 minecraft:short_grass keep
return 3
