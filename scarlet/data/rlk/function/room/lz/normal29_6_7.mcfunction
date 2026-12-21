# 구역 건설 (normal29_6, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -60 -41 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -60 -60 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 -60 -41 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -60 -42 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -59 -42 208 -41 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -59 -42 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 -40 -41 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill -60 201 -40 -60 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -41 201 -40 -41 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -21 -42 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill -59 201 -40 -42 208 -22 minecraft:air
execute if score #zs room matches 3 run fill -59 209 -40 -42 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -45 200 -57 -42 200 -54 minecraft:gravel
execute if score #zs room matches 3 run fill -56 200 -58 -53 200 -56 minecraft:moss_block
execute if score #zs room matches 3 run fill -57 200 -58 -54 200 -57 minecraft:calcite
execute if score #zs room matches 3 run fill -60 202 -45 -60 204 -45 minecraft:diorite
execute if score #zs room matches 3 run fill -60 204 -45 -60 204 -41 minecraft:diorite
execute if score #zs room matches 3 run fill -60 209 -60 -60 210 -60 minecraft:calcite
execute if score #zs room matches 3 run fill -60 210 -46 -60 210 -43 minecraft:moss_block
execute if score #zs room matches 3 run fill -41 201 -56 -41 204 -51 minecraft:calcite
execute if score #zs room matches 3 run fill -41 205 -50 -41 206 -45 minecraft:dark_prismarine
execute if score #zs room matches 3 run fill -41 209 -52 -41 210 -48 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -41 210 -41 -41 210 -41 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -41 210 -53 -41 210 -52 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -53 201 -60 -49 204 -60 minecraft:diorite
execute if score #zs room matches 3 run fill -46 209 -60 -42 210 -60 minecraft:dark_prismarine
execute if score #zs room matches 3 run fill -49 206 -60 -47 208 -60 minecraft:moss_block
execute if score #zs room matches 3 run fill -59 207 -60 -57 207 -60 minecraft:calcite
execute if score #zs room matches 3 run fill -60 207 -35 -60 207 -31 minecraft:dark_prismarine
execute if score #zs room matches 3 run fill -60 210 -25 -60 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -60 205 -35 -60 206 -34 minecraft:moss_block
execute if score #zs room matches 3 run fill -41 204 -24 -41 206 -22 minecraft:moss_block
execute if score #zs room matches 3 run fill -41 210 -31 -41 210 -30 minecraft:diorite
execute if score #zs room matches 3 run fill -41 210 -29 -41 210 -28 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -41 210 -33 -41 210 -30 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -60 203 -21 -56 203 -21 minecraft:prismarine
execute if score #zs room matches 3 run fill -46 206 -21 -45 208 -21 minecraft:moss_block
execute if score #zs room matches 3 run fill -53 206 -21 -53 208 -21 minecraft:diorite
execute if score #zs room matches 3 run fill -58 202 -21 -54 202 -21 minecraft:dark_prismarine
execute if score #zs room matches 3 run fill -60 209 -21 -56 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -51 206 -21 -51 206 -21 minecraft:dark_prismarine
execute if score #zs room matches 3 run fill -60 210 -60 -60 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -41 210 -60 -41 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 -60 -42 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 -59 -42 210 -41 minecraft:air
execute if score #zs room matches 3 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -41 210 -40 -41 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 -21 -42 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 -40 -42 210 -22 minecraft:air
execute if score #zs room matches 3 run fill -54 201 -52 -50 201 -52 minecraft:podzol
execute if score #zs room matches 3 run fill -56 201 -51 -54 201 -51 minecraft:podzol
execute if score #zs room matches 3 run fill -49 201 -51 -48 201 -51 minecraft:podzol
execute if score #zs room matches 3 run fill -57 201 -50 -56 201 -50 minecraft:podzol
execute if score #zs room matches 3 run fill -48 201 -50 -47 201 -50 minecraft:podzol
execute if score #zs room matches 3 run fill -57 201 -49 -57 201 -48 minecraft:podzol
execute if score #zs room matches 3 run fill -47 201 -49 -47 201 -45 minecraft:podzol
execute if score #zs room matches 3 run fill -58 201 -48 -58 201 -44 minecraft:podzol
execute if score #zs room matches 3 run fill -54 201 -45 -48 201 -45 minecraft:podzol
execute if score #zs room matches 3 run fill -57 201 -44 -55 201 -44 minecraft:podzol
execute if score #zs room matches 3 run fill -45 201 -44 -42 201 -44 minecraft:podzol
execute if score #zs room matches 3 run fill -42 201 -43 -42 201 -40 minecraft:podzol
execute if score #zs room matches 3 run fill -59 201 -38 -58 201 -37 minecraft:podzol
execute if score #zs room matches 3 run fill -57 201 -36 -56 201 -36 minecraft:podzol
execute if score #zs room matches 3 run fill -45 201 -36 -44 201 -35 minecraft:podzol
execute if score #zs room matches 3 run fill -56 201 -35 -46 201 -35 minecraft:podzol
execute if score #zs room matches 3 run fill -43 201 -35 -43 201 -33 minecraft:podzol
execute if score #zs room matches 3 run fill -56 201 -34 -54 201 -33 minecraft:podzol
execute if score #zs room matches 3 run fill -44 201 -34 -44 201 -31 minecraft:podzol
execute if score #zs room matches 3 run fill -53 201 -33 -53 201 -31 minecraft:podzol
execute if score #zs room matches 3 run fill -45 201 -33 -45 201 -30 minecraft:podzol
execute if score #zs room matches 3 run fill -56 201 -32 -56 201 -31 minecraft:podzol
execute if score #zs room matches 3 run fill -54 201 -32 -54 201 -31 minecraft:podzol
execute if score #zs room matches 3 run fill -59 201 -31 -57 201 -31 minecraft:podzol
execute if score #zs room matches 3 run fill -46 201 -31 -46 201 -29 minecraft:podzol
execute if score #zs room matches 3 run fill -59 201 -30 -58 201 -30 minecraft:podzol
execute if score #zs room matches 3 run fill -55 201 -30 -55 201 -28 minecraft:podzol
execute if score #zs room matches 3 run fill -47 201 -30 -47 201 -29 minecraft:podzol
execute if score #zs room matches 3 run fill -54 201 -28 -54 201 -28 minecraft:calcite
execute if score #zs room matches 3 run fill -54 202 -28 -54 202 -28 minecraft:podzol
execute if score #zs room matches 3 run fill -53 201 -51 -52 201 -50 minecraft:dirt
execute if score #zs room matches 3 run fill -53 202 -51 -52 202 -50 minecraft:podzol
execute if score #zs room matches 3 run fill -55 201 -50 -54 201 -50 minecraft:dirt
execute if score #zs room matches 3 run fill -55 202 -50 -54 202 -50 minecraft:podzol
execute if score #zs room matches 3 run fill -49 201 -50 -49 201 -48 minecraft:dirt
execute if score #zs room matches 3 run fill -49 202 -50 -49 202 -48 minecraft:podzol
execute if score #zs room matches 3 run fill -56 201 -49 -56 201 -49 minecraft:dirt
execute if score #zs room matches 3 run fill -56 202 -49 -56 202 -49 minecraft:podzol
execute if score #zs room matches 3 run fill -54 201 -49 -54 201 -49 minecraft:dirt
execute if score #zs room matches 3 run fill -54 202 -49 -54 202 -49 minecraft:podzol
execute if score #zs room matches 3 run fill -50 201 -49 -50 201 -49 minecraft:dirt
execute if score #zs room matches 3 run fill -50 202 -49 -50 202 -49 minecraft:podzol
execute if score #zs room matches 3 run fill -48 201 -49 -48 201 -46 minecraft:dirt
execute if score #zs room matches 3 run fill -48 202 -49 -48 202 -46 minecraft:podzol
execute if score #zs room matches 3 run fill -57 201 -47 -56 201 -45 minecraft:dirt
execute if score #zs room matches 3 run fill -57 202 -47 -56 202 -45 minecraft:podzol
execute if score #zs room matches 3 run fill -54 201 -46 -49 201 -46 minecraft:dirt
execute if score #zs room matches 3 run fill -54 202 -46 -49 202 -46 minecraft:podzol
execute if score #zs room matches 3 run fill -55 201 -45 -55 201 -45 minecraft:dirt
execute if score #zs room matches 3 run fill -55 202 -45 -55 202 -45 minecraft:podzol
execute if score #zs room matches 3 run fill -59 201 -36 -58 201 -32 minecraft:dirt
execute if score #zs room matches 3 run fill -59 202 -36 -58 202 -32 minecraft:podzol
execute if score #zs room matches 3 run fill -57 201 -35 -57 201 -32 minecraft:dirt
execute if score #zs room matches 3 run fill -57 202 -35 -57 202 -32 minecraft:podzol
execute if score #zs room matches 3 run fill -53 201 -34 -45 201 -34 minecraft:dirt
execute if score #zs room matches 3 run fill -53 202 -34 -45 202 -34 minecraft:podzol
execute if score #zs room matches 3 run fill -47 201 -33 -46 201 -32 minecraft:dirt
execute if score #zs room matches 3 run fill -47 202 -33 -46 202 -32 minecraft:podzol
execute if score #zs room matches 3 run fill -47 201 -31 -47 201 -31 minecraft:dirt
execute if score #zs room matches 3 run fill -47 202 -31 -47 202 -31 minecraft:podzol
execute if score #zs room matches 3 run fill -54 201 -30 -54 201 -29 minecraft:dirt
execute if score #zs room matches 3 run fill -54 202 -30 -54 202 -29 minecraft:podzol
execute if score #zs room matches 3 run fill -53 201 -30 -53 202 -30 minecraft:calcite
execute if score #zs room matches 3 run fill -53 203 -30 -53 203 -30 minecraft:podzol
execute if score #zs room matches 3 run fill -53 201 -28 -53 202 -28 minecraft:calcite
execute if score #zs room matches 3 run fill -53 203 -28 -53 203 -28 minecraft:podzol
execute if score #zs room matches 3 run fill -53 201 -49 -51 202 -47 minecraft:dirt
execute if score #zs room matches 3 run fill -53 203 -49 -51 203 -47 minecraft:podzol
execute if score #zs room matches 3 run fill -50 201 -48 -50 202 -47 minecraft:dirt
execute if score #zs room matches 3 run fill -50 203 -48 -50 203 -47 minecraft:podzol
execute if score #zs room matches 3 run fill -54 201 -47 -54 202 -47 minecraft:dirt
execute if score #zs room matches 3 run fill -54 203 -47 -54 203 -47 minecraft:podzol
execute if score #zs room matches 3 run fill -49 201 -47 -49 202 -47 minecraft:dirt
execute if score #zs room matches 3 run fill -49 203 -47 -49 203 -47 minecraft:podzol
execute if score #zs room matches 3 run fill -55 201 -46 -55 202 -46 minecraft:dirt
execute if score #zs room matches 3 run fill -55 203 -46 -55 203 -46 minecraft:podzol
execute if score #zs room matches 3 run fill -53 201 -29 -53 202 -29 minecraft:dirt
execute if score #zs room matches 3 run fill -53 203 -29 -53 203 -29 minecraft:podzol
execute if score #zs room matches 3 run fill -52 201 -33 -48 203 -33 minecraft:calcite
execute if score #zs room matches 3 run fill -52 204 -33 -48 204 -33 minecraft:podzol
execute if score #zs room matches 3 run fill -52 201 -32 -52 203 -28 minecraft:calcite
execute if score #zs room matches 3 run fill -52 204 -32 -52 204 -28 minecraft:podzol
execute if score #zs room matches 3 run fill -48 201 -32 -48 203 -28 minecraft:calcite
execute if score #zs room matches 3 run fill -48 204 -32 -48 204 -28 minecraft:podzol
execute if score #zs room matches 3 run fill -51 201 -28 -49 203 -28 minecraft:calcite
execute if score #zs room matches 3 run fill -51 204 -28 -49 204 -28 minecraft:podzol
execute if score #zs room matches 3 run fill -51 201 -32 -49 203 -29 minecraft:diorite
execute if score #zs room matches 3 run fill -51 204 -32 -49 204 -29 minecraft:podzol
execute if score #zs room matches 3 run fill -59 201 -52 -59 206 -52 minecraft:calcite
execute if score #zs room matches 3 run fill -59 207 -52 -59 207 -52 minecraft:podzol
execute if score #zs room matches 3 run fill -59 201 -55 -59 206 -53 minecraft:diorite
execute if score #zs room matches 3 run fill -59 207 -55 -59 207 -53 minecraft:podzol
execute if score #zs room matches 3 run fill -51 201 -51 -50 207 -50 minecraft:calcite
execute if score #zs room matches 3 run fill -51 208 -51 -50 208 -50 minecraft:podzol
execute if score #zs room matches 3 run fill -55 201 -49 -55 207 -49 minecraft:calcite
execute if score #zs room matches 3 run fill -55 208 -49 -55 208 -49 minecraft:podzol
execute if score #zs room matches 3 run fill -54 201 -48 -54 207 -48 minecraft:calcite
execute if score #zs room matches 3 run fill -54 208 -48 -54 208 -48 minecraft:podzol
execute if score #zs room matches 3 run fill -56 201 -48 -55 207 -48 minecraft:diorite
execute if score #zs room matches 3 run fill -56 208 -48 -55 208 -48 minecraft:podzol
execute if score #zs room matches 3 run fill -55 201 -47 -55 207 -47 minecraft:diorite
execute if score #zs room matches 3 run fill -55 208 -47 -55 208 -47 minecraft:podzol
execute if score #zs room matches 3 run fill -56 199 -59 -45 199 -57 minecraft:clay
execute if score #zs room matches 4 run fill -56 200 -59 -45 200 -57 minecraft:water
execute if score #zs room matches 4 run fill -55 199 -56 -47 199 -56 minecraft:clay
execute if score #zs room matches 4 run fill -55 200 -56 -47 200 -56 minecraft:water
execute if score #zs room matches 4 run fill -55 199 -55 -54 199 -55 minecraft:clay
execute if score #zs room matches 4 run fill -55 200 -55 -54 200 -55 minecraft:water
execute if score #zs room matches 4 run fill -56 199 -54 -55 199 -52 minecraft:clay
execute if score #zs room matches 4 run fill -56 200 -54 -55 200 -52 minecraft:water
execute if score #zs room matches 4 run fill -42 199 -38 -42 199 -25 minecraft:clay
execute if score #zs room matches 4 run fill -42 200 -38 -42 200 -25 minecraft:water
execute if score #zs room matches 4 run fill -43 199 -32 -43 199 -25 minecraft:clay
execute if score #zs room matches 4 run fill -43 200 -32 -43 200 -25 minecraft:water
execute if score #zs room matches 4 run fill -44 199 -30 -44 199 -25 minecraft:clay
execute if score #zs room matches 4 run fill -44 200 -30 -44 200 -25 minecraft:water
execute if score #zs room matches 4 run fill -45 199 -29 -45 199 -25 minecraft:clay
execute if score #zs room matches 4 run fill -45 200 -29 -45 200 -25 minecraft:water
execute if score #zs room matches 4 run fill -47 199 -28 -46 199 -25 minecraft:clay
execute if score #zs room matches 4 run fill -47 200 -28 -46 200 -25 minecraft:water
execute if score #zs room matches 4 run fill -49 199 -27 -48 199 -26 minecraft:clay
execute if score #zs room matches 4 run fill -49 200 -27 -48 200 -26 minecraft:water
execute if score #zs room matches 4 run fill -48 199 -25 -48 199 -25 minecraft:clay
execute if score #zs room matches 4 run fill -48 200 -25 -48 200 -25 minecraft:water
execute if score #zs room matches 4 run fill -57 200 -59 -57 200 -56 minecraft:sand
execute if score #zs room matches 4 run fill -44 200 -59 -44 200 -57 minecraft:sand
execute if score #zs room matches 4 run fill -56 200 -56 -56 200 -55 minecraft:sand
execute if score #zs room matches 4 run fill -53 200 -55 -47 200 -55 minecraft:sand
execute if score #zs room matches 4 run fill -42 200 -39 -42 200 -39 minecraft:sand
execute if score #zs room matches 4 run fill -43 200 -36 -43 200 -36 minecraft:sand
execute if score #zs room matches 4 run fill -50 200 -27 -50 200 -27 minecraft:sand
execute if score #zs room matches 4 run fill -50 200 -25 -49 200 -25 minecraft:sand
execute if score #zs room matches 4 run fill -47 200 -24 -42 200 -24 minecraft:sand
execute if score #zs room matches 4 run setblock -52 200 -59 minecraft:seagrass
execute if score #zs room matches 4 run setblock -52 200 -58 minecraft:seagrass
execute if score #zs room matches 4 run setblock -52 200 -57 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 4 run setblock -52 200 -56 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 4 run setblock -48 200 -59 minecraft:seagrass
execute if score #zs room matches 4 run setblock -48 200 -25 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 4 run setblock -47 200 -25 minecraft:seagrass
execute if score #zs room matches 4 run setblock -45 200 -27 minecraft:seagrass
execute if score #zs room matches 4 run setblock -44 200 -29 minecraft:seagrass
execute if score #zs room matches 4 run setblock -43 200 -31 minecraft:seagrass
execute if score #zs room matches 4 positioned -56 201 -29 run function rlk:room/prop/fo_ruin_z
execute if score #zs room matches 4 positioned -55 201 -23 run function rlk:room/prop/fo_rock
execute if score #zs room matches 4 positioned -44 201 -24 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned -48 203 -49 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned -44 201 -41 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -54 201 -39 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -46 201 -44 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -48 202 -51 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned -54 201 -43 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -57 202 -31 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned -57 203 -33 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -51 201 -23 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned -52 205 -28 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned -49 203 -50 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -53 201 -44 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -46 201 -45 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned -59 203 -35 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -42 201 -53 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -42 201 -39 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -55 203 -45 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -52 201 -43 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -53 204 -28 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 run setblock -59 208 -54 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -59 208 -52 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -56 209 -48 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -55 209 -49 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -55 209 -48 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -55 209 -47 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -51 209 -50 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -50 209 -51 minecraft:birch_leaves[persistent=true] keep
return 5
