# 구역 건설 (first4_2, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 0 -40 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 0 -21 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 0 -22 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 19 -22 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 1 -22 208 18 minecraft:air
execute if score #zs room matches 2 run fill -39 209 1 -22 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -34 200 14 -32 200 16 minecraft:moss_block
execute if score #zs room matches 2 run fill -34 200 2 -31 200 3 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -33 200 10 -30 200 12 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 201 1 -40 201 6 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 207 1 -40 209 5 minecraft:prismarine
execute if score #zs room matches 2 run fill -40 210 13 -40 210 17 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 209 2 -40 210 2 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 207 7 -40 210 9 minecraft:calcite
execute if score #zs room matches 2 run fill -21 209 14 -21 210 18 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 209 8 -21 210 10 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 202 9 -21 203 13 minecraft:calcite
execute if score #zs room matches 2 run fill -27 210 0 -24 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -26 209 0 -22 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -23 203 0 -21 205 0 minecraft:diorite
execute if score #zs room matches 2 run fill -40 202 0 -40 203 0 minecraft:diorite
execute if score #zs room matches 2 run fill -30 204 0 -30 206 0 minecraft:moss_block
execute if score #zs room matches 2 run fill -35 208 19 -35 210 19 minecraft:diorite
execute if score #zs room matches 2 run fill -25 207 19 -25 210 19 minecraft:calcite
execute if score #zs room matches 2 run fill -40 204 19 -39 204 19 minecraft:calcite
execute if score #zs room matches 2 run fill -40 209 19 -40 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -36 204 19 -33 204 19 minecraft:prismarine
execute if score #zs room matches 2 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 19 -22 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 1 -22 210 18 minecraft:air
execute if score #zs room matches 2 run fill -31 201 1 -30 201 1 minecraft:podzol
execute if score #zs room matches 2 run fill -24 201 1 -23 201 1 minecraft:podzol
execute if score #zs room matches 2 run fill -30 201 2 -30 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill -24 201 2 -24 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill -29 201 3 -29 201 4 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 3 -25 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill -28 201 4 -27 201 4 minecraft:podzol
execute if score #zs room matches 2 run fill -27 201 5 -27 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill -29 201 15 -27 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -29 201 16 -28 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 16 -22 201 16 minecraft:podzol
execute if score #zs room matches 2 run fill -29 201 1 -25 201 2 minecraft:dirt
execute if score #zs room matches 2 run fill -29 202 1 -25 202 2 minecraft:podzol
execute if score #zs room matches 2 run fill -28 201 3 -27 201 3 minecraft:dirt
execute if score #zs room matches 2 run fill -28 202 3 -27 202 3 minecraft:podzol
execute if score #zs room matches 2 run fill -27 201 16 -27 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -27 202 16 -27 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 17 -22 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -26 202 17 -22 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -34 199 15 -31 199 15 minecraft:clay
execute if score #zs room matches 2 run fill -34 200 15 -31 200 15 minecraft:water
execute if score #zs room matches 2 run fill -34 199 16 -32 199 16 minecraft:clay
execute if score #zs room matches 2 run fill -34 200 16 -32 200 16 minecraft:water
execute if score #zs room matches 2 run fill -30 200 15 -30 200 16 minecraft:sand
execute if score #zs room matches 2 run fill -31 200 16 -31 200 17 minecraft:sand
execute if score #zs room matches 2 run fill -32 200 17 -32 200 17 minecraft:sand
execute if score #zs room matches 2 run setblock -32 200 15 minecraft:seagrass
execute if score #zs room matches 2 run setblock -31 200 15 minecraft:seagrass
execute if score #zs room matches 2 positioned -33 201 4 run function rlk:room/prop/fo_rock
execute if score #zs room matches 2 positioned -29 201 5 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 2 positioned -26 202 3 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 2 positioned -35 201 2 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -38 201 8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -28 201 14 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -27 201 6 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -23 201 11 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -32 201 12 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -32 201 5 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -24 202 16 run function rlk:room/prop/fo_white
return 3
