# 구역 건설 (first0_2, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 10 200 16 14 200 17 minecraft:calcite
execute if score #zs room matches 2 run fill 11 200 16 15 200 18 minecraft:calcite
execute if score #zs room matches 2 run fill 11 200 6 12 200 7 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 0 209 0 0 210 5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 202 12 0 204 16 minecraft:calcite
execute if score #zs room matches 2 run fill 0 209 12 0 210 13 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 204 9 0 204 14 minecraft:prismarine
execute if score #zs room matches 2 run fill 0 207 2 0 207 5 minecraft:prismarine
execute if score #zs room matches 2 run fill 0 203 9 0 205 14 minecraft:diorite
execute if score #zs room matches 2 run fill 19 208 18 19 209 18 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill 19 210 0 19 210 1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 204 14 19 204 18 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 204 1 19 207 1 minecraft:diorite
execute if score #zs room matches 2 run fill 19 208 1 19 208 1 minecraft:diorite
execute if score #zs room matches 2 run fill 3 203 0 8 206 0 minecraft:calcite
execute if score #zs room matches 2 run fill 14 203 0 18 204 0 minecraft:calcite
execute if score #zs room matches 2 run fill 8 203 0 8 206 0 minecraft:moss_block
execute if score #zs room matches 2 run fill 14 209 0 15 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 8 208 0 13 210 0 minecraft:calcite
execute if score #zs room matches 2 run fill 3 206 0 7 209 0 minecraft:moss_block
execute if score #zs room matches 2 run fill 13 201 19 16 203 19 minecraft:calcite
execute if score #zs room matches 2 run fill 13 210 19 18 210 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 7 209 19 7 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 15 205 19 15 207 19 minecraft:prismarine
execute if score #zs room matches 2 run fill 13 202 19 13 204 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 1 201 16 3 201 16 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 17 3 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 17 2 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill 1 202 17 2 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 1 18 206 1 minecraft:calcite
execute if score #zs room matches 2 run fill 16 207 1 18 207 1 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 2 17 206 3 minecraft:calcite
execute if score #zs room matches 2 run fill 16 207 2 17 207 3 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 2 18 206 3 minecraft:diorite
execute if score #zs room matches 2 run fill 18 207 2 18 207 3 minecraft:podzol
execute if score #zs room matches 2 run fill 11 201 3 11 207 4 minecraft:calcite
execute if score #zs room matches 2 run fill 11 208 3 11 208 4 minecraft:podzol
execute if score #zs room matches 2 run fill 12 201 4 12 207 4 minecraft:calcite
execute if score #zs room matches 2 run fill 12 208 4 12 208 4 minecraft:podzol
execute if score #zs room matches 2 run fill 12 201 3 12 207 3 minecraft:diorite
execute if score #zs room matches 2 run fill 12 208 3 12 208 3 minecraft:podzol
execute if score #zs room matches 2 positioned 1 203 18 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 2 positioned 15 201 7 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 2 positioned 9 201 5 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 5 201 13 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 14 201 18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 15 201 9 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 1 201 10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 5 201 15 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 6 201 8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 11 201 17 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 run setblock 11 209 4 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 12 209 4 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 16 208 1 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 16 208 2 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 16 208 3 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 17 208 1 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 17 208 3 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 18 208 1 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 18 208 2 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 18 208 3 minecraft:short_grass keep
execute if score #zs room matches 3 positioned 15 201 11 run function rlk:room/prop/fo_tree_b
return 3
