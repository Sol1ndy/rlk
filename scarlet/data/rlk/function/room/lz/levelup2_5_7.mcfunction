# 구역 건설 (levelup2_5, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -40 -41 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -40 -60 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 -40 -41 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -40 -42 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -21 -42 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -39 -42 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -59 209 -39 -42 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -48 200 -36 -46 200 -34 minecraft:calcite
execute if score #zs room matches 2 run fill -49 200 -39 -47 200 -38 minecraft:calcite
execute if score #zs room matches 2 run fill -60 210 -30 -60 210 -25 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -60 204 -34 -60 207 -34 minecraft:moss_block
execute if score #zs room matches 2 run fill -60 209 -29 -60 210 -26 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -60 201 -35 -60 202 -33 minecraft:diorite
execute if score #zs room matches 2 run fill -41 210 -25 -41 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -41 210 -28 -41 210 -24 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -41 207 -28 -41 210 -25 minecraft:moss_block
execute if score #zs room matches 2 run fill -41 201 -34 -41 201 -29 minecraft:calcite
execute if score #zs room matches 2 run fill -41 210 -38 -41 210 -37 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -53 209 -40 -50 209 -40 minecraft:prismarine
execute if score #zs room matches 2 run fill -46 210 -21 -42 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -51 201 -21 -46 201 -21 minecraft:prismarine
execute if score #zs room matches 2 run fill -53 210 -21 -49 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -52 201 -21 -50 202 -21 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill -52 201 -21 -52 201 -21 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -41 210 -40 -41 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -40 -42 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -21 -42 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -39 -42 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -59 201 -35 -56 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -56 201 -34 -55 201 -34 minecraft:podzol
execute if score #zs room matches 2 run fill -55 201 -33 -55 201 -27 minecraft:podzol
execute if score #zs room matches 2 run fill -56 201 -27 -56 201 -27 minecraft:podzol
execute if score #zs room matches 2 run fill -57 201 -26 -57 201 -23 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 -23 -58 201 -23 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 -34 -57 201 -33 minecraft:dirt
execute if score #zs room matches 2 run fill -59 202 -34 -57 202 -33 minecraft:podzol
execute if score #zs room matches 2 run fill -56 201 -33 -56 201 -28 minecraft:dirt
execute if score #zs room matches 2 run fill -56 202 -33 -56 202 -28 minecraft:podzol
execute if score #zs room matches 2 run fill -57 201 -27 -57 201 -27 minecraft:dirt
execute if score #zs room matches 2 run fill -57 202 -27 -57 202 -27 minecraft:podzol
execute if score #zs room matches 2 run fill -58 201 -26 -58 201 -24 minecraft:dirt
execute if score #zs room matches 2 run fill -58 202 -26 -58 202 -24 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 -25 -59 201 -24 minecraft:dirt
execute if score #zs room matches 2 run fill -59 202 -25 -59 202 -24 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 -32 -57 202 -28 minecraft:dirt
execute if score #zs room matches 2 run fill -59 203 -32 -57 203 -28 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 -27 -58 202 -27 minecraft:dirt
execute if score #zs room matches 2 run fill -59 203 -27 -58 203 -27 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 -26 -59 202 -26 minecraft:dirt
execute if score #zs room matches 2 run fill -59 203 -26 -59 203 -26 minecraft:podzol
execute if score #zs room matches 2 run fill -54 201 -39 -52 205 -38 minecraft:calcite
execute if score #zs room matches 2 run fill -54 206 -39 -52 206 -38 minecraft:podzol
execute if score #zs room matches 2 run fill -51 201 -39 -50 205 -38 minecraft:diorite
execute if score #zs room matches 2 run fill -51 206 -39 -50 206 -38 minecraft:podzol
execute if score #zs room matches 2 run fill -56 201 -36 -55 207 -36 minecraft:calcite
execute if score #zs room matches 2 run fill -56 208 -36 -55 208 -36 minecraft:podzol
execute if score #zs room matches 2 run fill -56 201 -37 -55 207 -37 minecraft:diorite
execute if score #zs room matches 2 run fill -56 208 -37 -55 208 -37 minecraft:podzol
execute if score #zs room matches 2 positioned -56 203 -28 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 2 positioned -54 201 -37 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -49 201 -39 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -50 201 -34 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -42 201 -27 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -47 201 -25 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -47 201 -33 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -45 201 -31 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 run setblock -56 209 -37 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -53 207 -39 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -53 207 -38 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -51 207 -39 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -50 207 -39 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -50 207 -38 minecraft:short_grass keep
return 3
