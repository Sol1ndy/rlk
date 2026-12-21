# 구역 건설 (normal29_4, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -60 -21 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -60 -40 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 -60 -21 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -60 -22 209 -60 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -41 -22 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -59 -22 208 -42 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -59 -22 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -25 200 -55 -24 200 -52 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -40 203 -46 -40 205 -43 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 207 -44 -40 209 -43 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill -40 207 -52 -40 209 -47 minecraft:diorite
execute if score #zs room matches 2 run fill -40 209 -54 -40 210 -49 minecraft:diorite
execute if score #zs room matches 2 run fill -40 209 -45 -40 209 -44 minecraft:prismarine
execute if score #zs room matches 2 run fill -40 210 -42 -40 210 -42 minecraft:diorite
execute if score #zs room matches 2 run fill -21 201 -52 -21 203 -52 minecraft:calcite
execute if score #zs room matches 2 run fill -21 206 -50 -21 208 -45 minecraft:calcite
execute if score #zs room matches 2 run fill -21 203 -45 -21 204 -42 minecraft:diorite
execute if score #zs room matches 2 run fill -21 209 -56 -21 210 -51 minecraft:calcite
execute if score #zs room matches 2 run fill -21 205 -58 -21 205 -58 minecraft:prismarine
execute if score #zs room matches 2 run fill -40 205 -60 -38 207 -60 minecraft:prismarine
execute if score #zs room matches 2 run fill -33 208 -60 -32 209 -60 minecraft:calcite
execute if score #zs room matches 2 run fill -26 210 -60 -25 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -25 209 -60 -21 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -29 208 -60 -25 209 -60 minecraft:moss_block
execute if score #zs room matches 2 run fill -31 209 -41 -27 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -27 203 -41 -25 204 -41 minecraft:moss_block
execute if score #zs room matches 2 run fill -31 210 -41 -26 210 -41 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -26 201 -41 -23 204 -41 minecraft:calcite
execute if score #zs room matches 2 run fill -27 209 -41 -23 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 210 -60 -40 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 -60 -21 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -60 -22 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -41 -22 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -59 -22 210 -42 minecraft:air
execute if score #zs room matches 2 run fill -27 201 -59 -27 201 -55 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 -57 -22 201 -57 minecraft:podzol
execute if score #zs room matches 2 run fill -24 201 -44 -22 201 -44 minecraft:podzol
execute if score #zs room matches 2 run fill -24 201 -43 -24 201 -42 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 -59 -22 201 -58 minecraft:dirt
execute if score #zs room matches 3 run fill -26 202 -59 -22 202 -58 minecraft:podzol
execute if score #zs room matches 3 run fill -23 201 -43 -22 201 -42 minecraft:dirt
execute if score #zs room matches 3 run fill -23 202 -43 -22 202 -42 minecraft:podzol
execute if score #zs room matches 3 run fill -34 186 -60 -29 199 -55 minecraft:stone
execute if score #zs room matches 3 run fill -33 186 -59 -30 186 -56 minecraft:clay
execute if score #zs room matches 3 run fill -33 187 -59 -30 188 -56 minecraft:water
execute if score #zs room matches 3 run fill -33 189 -59 -30 201 -56 minecraft:air
execute if score #zs room matches 3 run fill -39 199 -59 -36 199 -57 minecraft:clay
execute if score #zs room matches 3 run fill -39 200 -59 -36 200 -57 minecraft:water
execute if score #zs room matches 3 run setblock -39 200 -59 minecraft:seagrass
execute if score #zs room matches 3 run setblock -38 200 -58 minecraft:seagrass
execute if score #zs room matches 3 run setblock -36 200 -59 minecraft:seagrass
execute if score #zs room matches 3 positioned -24 202 -42 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 3 positioned -29 201 -56 run function rlk:room/prop/fo_rock
execute if score #zs room matches 3 positioned -26 203 -59 run function rlk:room/prop/fo_rock
execute if score #zs room matches 3 positioned -30 201 -53 run function rlk:room/prop/fo_flower
execute if score #zs room matches 3 positioned -32 201 -55 run function rlk:room/prop/fo_flower
execute if score #zs room matches 3 positioned -39 201 -45 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned -35 201 -56 run function rlk:room/prop/fo_flower
execute if score #zs room matches 3 positioned -34 201 -42 run function rlk:room/prop/fo_flower
execute if score #zs room matches 3 positioned -27 201 -48 run function rlk:room/prop/fo_white
execute if score #zs room matches 3 positioned -31 201 -42 run function rlk:room/prop/fo_flower
execute if score #zs room matches 3 positioned -29 201 -56 run function rlk:room/prop/fo_white
execute if score #zs room matches 3 positioned -30 201 -46 run function rlk:room/prop/fo_flower
return 4
