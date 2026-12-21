# 구역 건설 (normal4_2, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 0 -40 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 0 -21 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 0 -22 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 19 -22 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 1 -22 208 18 minecraft:air
execute if score #zs room matches 2 run fill -39 209 1 -22 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -25 200 10 -24 200 11 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -32 200 10 -30 200 11 minecraft:calcite
execute if score #zs room matches 2 run fill -40 205 9 -40 205 11 minecraft:calcite
execute if score #zs room matches 2 run fill -40 210 8 -40 210 12 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 210 4 -40 210 9 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 209 16 -40 210 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -21 207 2 -21 209 7 minecraft:calcite
execute if score #zs room matches 2 run fill -21 210 6 -21 210 7 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 210 10 -21 210 10 minecraft:moss_block
execute if score #zs room matches 2 run fill -21 205 5 -21 205 9 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill -29 210 0 -25 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -28 209 0 -28 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -23 208 0 -22 209 0 minecraft:diorite
execute if score #zs room matches 2 run fill -37 210 0 -35 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -24 201 0 -24 201 0 minecraft:moss_block
execute if score #zs room matches 2 run fill -38 207 19 -36 209 19 minecraft:diorite
execute if score #zs room matches 2 run fill -33 205 19 -32 205 19 minecraft:diorite
execute if score #zs room matches 2 run fill -27 201 19 -27 201 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -38 209 19 -36 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 19 -22 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 1 -22 210 18 minecraft:air
execute if score #zs room matches 2 run fill -27 201 1 -27 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 3 -22 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 1 -22 201 2 minecraft:dirt
execute if score #zs room matches 2 run fill -26 202 1 -22 202 2 minecraft:podzol
execute if score #zs room matches 2 run fill -34 199 15 -27 199 16 minecraft:clay
execute if score #zs room matches 2 run fill -34 200 15 -27 200 16 minecraft:water
execute if score #zs room matches 2 run setblock -30 200 16 minecraft:seagrass
execute if score #zs room matches 2 positioned -38 201 18 run function rlk:room/prop/fo_bench
execute if score #zs room matches 2 positioned -31 201 3 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 2 positioned -28 201 3 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 2 positioned -25 202 3 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 2 positioned -23 201 18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -24 201 4 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -24 201 4 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -25 201 16 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -25 201 11 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -22 201 18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -29 201 3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -39 201 7 run function rlk:room/prop/fo_white
return 3
