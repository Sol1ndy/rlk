# 구역 건설 (normal27_2, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -40 19 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -40 18 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -21 18 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -39 18 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -39 18 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 1 200 -35 5 200 -32 minecraft:calcite
execute if score #zs room matches 2 run fill 0 205 -29 0 207 -28 minecraft:prismarine
execute if score #zs room matches 2 run fill 0 206 -33 0 208 -31 minecraft:prismarine
execute if score #zs room matches 2 run fill 0 209 -33 0 210 -29 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 209 -30 19 210 -26 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 208 -29 19 209 -29 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill 19 207 -30 19 207 -28 minecraft:calcite
execute if score #zs room matches 2 run fill 19 203 -35 19 206 -30 minecraft:calcite
execute if score #zs room matches 2 run fill 5 210 -40 8 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 4 210 -40 7 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 16 209 -40 19 210 -40 minecraft:calcite
execute if score #zs room matches 2 run fill 4 209 -40 6 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 6 208 -21 9 208 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill 5 210 -21 10 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 16 209 -21 19 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 10 210 -21 11 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 9 201 -21 9 201 -21 minecraft:diorite
execute if score #zs room matches 2 run fill 12 204 -21 12 205 -21 minecraft:calcite
execute if score #zs room matches 2 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -21 18 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -39 18 210 -22 minecraft:air
execute if score #zs room matches 2 run fill 2 201 -30 2 201 -29 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -29 1 201 -29 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 -29 4 201 -29 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 -28 5 201 -27 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 -26 3 201 -23 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 -23 2 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -28 3 201 -28 minecraft:dirt
execute if score #zs room matches 2 run fill 1 202 -28 3 202 -28 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 -27 3 201 -27 minecraft:dirt
execute if score #zs room matches 2 run fill 2 202 -27 3 202 -27 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 -26 2 201 -24 minecraft:dirt
execute if score #zs room matches 2 run fill 2 202 -26 2 202 -24 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 -31 4 206 -30 minecraft:calcite
execute if score #zs room matches 2 run fill 3 207 -31 4 207 -30 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -27 1 207 -23 minecraft:calcite
execute if score #zs room matches 2 run fill 1 208 -27 1 208 -23 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -22 1 207 -22 minecraft:diorite
execute if score #zs room matches 2 run fill 1 208 -22 1 208 -22 minecraft:podzol
execute if score #zs room matches 2 positioned 5 201 -33 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 2 positioned 16 201 -37 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 2 positioned 9 201 -26 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 16 201 -31 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 6 201 -35 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 11 201 -24 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 7 201 -33 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 15 201 -35 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 14 201 -32 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 18 201 -28 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 17 201 -22 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 run setblock 1 209 -23 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 3 208 -30 minecraft:short_grass keep
return 3
