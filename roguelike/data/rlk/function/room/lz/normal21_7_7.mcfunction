# 구역 건설 (normal21_7, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -60 -41 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -60 -60 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -60 -41 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -41 -41 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -59 -41 208 -42 minecraft:air
execute if score #zs room matches 2 run fill -59 209 -59 -41 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -60 -21 200 -41 minecraft:podzol
execute if score #zs room matches 2 run fill -21 201 -60 -21 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -60 -22 209 -60 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 -41 -22 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 -59 -22 208 -42 minecraft:air
execute if score #zs room matches 3 run fill -40 209 -59 -22 209 -42 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -35 200 -51 -32 200 -50 minecraft:calcite
execute if score #zs room matches 3 run fill -53 200 -59 -51 200 -58 minecraft:gravel
execute if score #zs room matches 3 run fill -60 209 -60 -60 210 -57 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -60 207 -44 -60 210 -44 minecraft:dark_prismarine
execute if score #zs room matches 3 run fill -60 208 -47 -60 210 -47 minecraft:calcite
execute if score #zs room matches 3 run fill -60 207 -46 -60 209 -41 minecraft:moss_block
execute if score #zs room matches 3 run fill -45 205 -60 -42 208 -60 minecraft:diorite
execute if score #zs room matches 3 run fill -49 209 -60 -46 209 -60 minecraft:diorite
execute if score #zs room matches 3 run fill -47 205 -60 -43 206 -60 minecraft:calcite
execute if score #zs room matches 3 run fill -47 210 -41 -45 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -55 210 -41 -50 210 -41 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -58 208 -41 -58 210 -41 minecraft:diorite
execute if score #zs room matches 3 run fill -49 209 -41 -46 210 -41 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -59 206 -41 -57 206 -41 minecraft:calcite
execute if score #zs room matches 3 run fill -48 209 -41 -43 210 -41 minecraft:diorite
execute if score #zs room matches 3 run fill -21 209 -58 -21 210 -54 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -21 209 -47 -21 210 -43 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -21 209 -52 -21 210 -52 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -34 201 -60 -34 203 -60 minecraft:calcite
execute if score #zs room matches 3 run fill -38 201 -60 -34 201 -60 minecraft:calcite
execute if score #zs room matches 3 run fill -23 206 -60 -23 207 -60 minecraft:calcite
execute if score #zs room matches 3 run fill -30 205 -60 -25 207 -60 minecraft:diorite
execute if score #zs room matches 3 run fill -34 201 -60 -32 202 -60 minecraft:calcite
execute if score #zs room matches 3 run fill -33 205 -60 -33 206 -60 minecraft:moss_block
execute if score #zs room matches 3 run fill -25 209 -41 -22 210 -41 minecraft:diorite
execute if score #zs room matches 3 run fill -38 210 -41 -33 210 -41 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -34 208 -41 -33 208 -41 minecraft:diorite
execute if score #zs room matches 3 run fill -24 210 -41 -21 210 -41 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -27 210 -41 -25 210 -41 minecraft:diorite
execute if score #zs room matches 3 run fill -39 209 -41 -36 210 -41 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -60 210 -60 -60 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 -60 -41 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -41 -41 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -59 -41 210 -42 minecraft:air
execute if score #zs room matches 4 run fill -21 210 -60 -21 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 -60 -22 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 -41 -22 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 -59 -22 210 -42 minecraft:air
execute if score #zs room matches 4 run fill -46 201 -58 -44 201 -58 minecraft:podzol
execute if score #zs room matches 4 run fill -48 201 -57 -47 201 -57 minecraft:podzol
execute if score #zs room matches 4 run fill -43 201 -57 -42 201 -57 minecraft:podzol
execute if score #zs room matches 4 run fill -48 201 -56 -48 201 -56 minecraft:podzol
execute if score #zs room matches 4 run fill -42 201 -56 -42 201 -55 minecraft:podzol
execute if score #zs room matches 4 run fill -49 201 -55 -49 201 -53 minecraft:podzol
execute if score #zs room matches 4 run fill -44 201 -55 -43 201 -55 minecraft:podzol
execute if score #zs room matches 4 run fill -41 201 -55 -41 201 -55 minecraft:podzol
execute if score #zs room matches 4 run fill -47 201 -54 -45 201 -54 minecraft:podzol
execute if score #zs room matches 4 run fill -48 201 -53 -48 201 -51 minecraft:podzol
execute if score #zs room matches 4 run fill -32 201 -48 -31 201 -42 minecraft:podzol
execute if score #zs room matches 4 run fill -30 201 -47 -30 201 -42 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 -46 -59 201 -44 minecraft:podzol
execute if score #zs room matches 4 run fill -35 201 -46 -33 201 -42 minecraft:podzol
execute if score #zs room matches 4 run fill -41 201 -45 -36 201 -43 minecraft:podzol
execute if score #zs room matches 4 run fill -29 201 -44 -29 201 -42 minecraft:podzol
execute if score #zs room matches 4 run fill -40 201 -42 -36 201 -42 minecraft:podzol
execute if score #zs room matches 4 run fill -28 201 -42 -28 201 -42 minecraft:podzol
execute if score #zs room matches 4 run fill -58 201 -44 -58 201 -44 minecraft:calcite
execute if score #zs room matches 4 run fill -58 202 -44 -58 202 -44 minecraft:podzol
execute if score #zs room matches 4 run fill -58 201 -46 -58 201 -46 minecraft:diorite
execute if score #zs room matches 4 run fill -58 202 -46 -58 202 -46 minecraft:podzol
execute if score #zs room matches 4 run fill -46 201 -57 -44 201 -57 minecraft:dirt
execute if score #zs room matches 4 run fill -46 202 -57 -44 202 -57 minecraft:podzol
execute if score #zs room matches 4 run fill -47 201 -56 -47 201 -55 minecraft:dirt
execute if score #zs room matches 4 run fill -47 202 -56 -47 202 -55 minecraft:podzol
execute if score #zs room matches 4 run fill -44 201 -56 -43 201 -56 minecraft:dirt
execute if score #zs room matches 4 run fill -44 202 -56 -43 202 -56 minecraft:podzol
execute if score #zs room matches 4 run fill -48 201 -55 -48 201 -54 minecraft:dirt
execute if score #zs room matches 4 run fill -48 202 -55 -48 202 -54 minecraft:podzol
execute if score #zs room matches 4 run fill -46 201 -55 -45 201 -55 minecraft:dirt
execute if score #zs room matches 4 run fill -46 202 -55 -45 202 -55 minecraft:podzol
execute if score #zs room matches 4 run fill -58 201 -45 -58 201 -45 minecraft:dirt
execute if score #zs room matches 4 run fill -58 202 -45 -58 202 -45 minecraft:podzol
execute if score #zs room matches 4 run fill -57 201 -44 -57 202 -44 minecraft:calcite
execute if score #zs room matches 4 run fill -57 203 -44 -57 203 -44 minecraft:podzol
execute if score #zs room matches 4 run fill -57 201 -46 -57 202 -46 minecraft:diorite
execute if score #zs room matches 4 run fill -57 203 -46 -57 203 -46 minecraft:podzol
execute if score #zs room matches 4 run fill -46 201 -56 -45 202 -56 minecraft:dirt
execute if score #zs room matches 4 run fill -46 203 -56 -45 203 -56 minecraft:podzol
execute if score #zs room matches 4 run fill -57 201 -45 -57 202 -45 minecraft:dirt
execute if score #zs room matches 4 run fill -57 203 -45 -57 203 -45 minecraft:podzol
execute if score #zs room matches 4 run fill -54 201 -48 -52 203 -42 minecraft:calcite
execute if score #zs room matches 4 run fill -54 204 -48 -52 204 -42 minecraft:podzol
execute if score #zs room matches 4 run fill -56 201 -44 -55 203 -42 minecraft:calcite
execute if score #zs room matches 4 run fill -56 204 -44 -55 204 -42 minecraft:podzol
execute if score #zs room matches 4 run fill -56 201 -48 -55 203 -45 minecraft:diorite
execute if score #zs room matches 4 run fill -56 204 -48 -55 204 -45 minecraft:podzol
execute if score #zs room matches 4 run fill -30 199 -59 -28 199 -58 minecraft:clay
execute if score #zs room matches 4 run fill -30 200 -59 -28 200 -58 minecraft:water
execute if score #zs room matches 4 run fill -59 199 -57 -57 199 -56 minecraft:clay
execute if score #zs room matches 4 run fill -59 200 -57 -57 200 -56 minecraft:water
execute if score #zs room matches 4 run fill -31 199 -57 -29 199 -53 minecraft:clay
execute if score #zs room matches 4 run fill -31 200 -57 -29 200 -53 minecraft:water
execute if score #zs room matches 4 run fill -56 199 -56 -50 199 -55 minecraft:clay
execute if score #zs room matches 4 run fill -56 200 -56 -50 200 -55 minecraft:water
execute if score #zs room matches 4 run fill -40 199 -56 -35 199 -55 minecraft:clay
execute if score #zs room matches 4 run fill -40 200 -56 -35 200 -55 minecraft:water
execute if score #zs room matches 4 run fill -34 199 -55 -34 199 -54 minecraft:clay
execute if score #zs room matches 4 run fill -34 200 -55 -34 200 -54 minecraft:water
execute if score #zs room matches 4 run fill -35 199 -54 -35 199 -54 minecraft:clay
execute if score #zs room matches 4 run fill -35 200 -54 -35 200 -54 minecraft:water
execute if score #zs room matches 4 run fill -33 199 -54 -32 199 -54 minecraft:clay
execute if score #zs room matches 4 run fill -33 200 -54 -32 200 -54 minecraft:water
execute if score #zs room matches 4 run fill -32 199 -53 -32 199 -49 minecraft:clay
execute if score #zs room matches 4 run fill -32 200 -53 -32 200 -49 minecraft:water
execute if score #zs room matches 4 run fill -31 199 -52 -31 199 -49 minecraft:clay
execute if score #zs room matches 4 run fill -31 200 -52 -31 200 -49 minecraft:water
execute if score #zs room matches 4 run fill -51 199 -48 -48 199 -42 minecraft:clay
execute if score #zs room matches 4 run fill -51 200 -48 -48 200 -42 minecraft:water
execute if score #zs room matches 4 run fill -47 199 -46 -45 199 -42 minecraft:clay
execute if score #zs room matches 4 run fill -47 200 -46 -45 200 -42 minecraft:water
execute if score #zs room matches 4 run fill -44 199 -45 -44 199 -44 minecraft:clay
execute if score #zs room matches 4 run fill -44 200 -45 -44 200 -44 minecraft:water
execute if score #zs room matches 4 run fill -41 200 -57 -34 200 -57 minecraft:sand
execute if score #zs room matches 4 run fill -41 200 -56 -41 200 -56 minecraft:sand
execute if score #zs room matches 4 run fill -34 200 -56 -33 200 -56 minecraft:sand
execute if score #zs room matches 4 run fill -33 200 -55 -32 200 -55 minecraft:sand
execute if score #zs room matches 4 run fill -30 200 -52 -30 200 -52 minecraft:sand
execute if score #zs room matches 4 run fill -30 200 -50 -30 200 -48 minecraft:sand
execute if score #zs room matches 4 run fill -52 200 -49 -48 200 -49 minecraft:sand
execute if score #zs room matches 4 run fill -43 200 -45 -43 200 -45 minecraft:sand
execute if score #zs room matches 4 run fill -44 200 -43 -44 200 -42 minecraft:sand
execute if score #zs room matches 4 run setblock -59 200 -56 minecraft:seagrass
execute if score #zs room matches 4 run setblock -56 200 -56 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 4 run setblock -51 200 -56 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 4 run setblock -51 200 -44 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 4 run setblock -49 200 -48 minecraft:seagrass
execute if score #zs room matches 4 run setblock -48 200 -43 minecraft:seagrass
execute if score #zs room matches 4 run setblock -46 200 -42 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 4 run setblock -40 200 -56 minecraft:seagrass
execute if score #zs room matches 4 run setblock -31 200 -57 minecraft:seagrass
execute if score #zs room matches 4 run setblock -29 200 -56 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 4 run setblock -29 200 -54 minecraft:seagrass
execute if score #zs room matches 4 run setblock -28 200 -58 minecraft:seagrass
execute if score #zs room matches 4 positioned -43 203 -56 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 4 positioned -52 201 -51 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 4 positioned -57 201 -47 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 4 positioned -34 202 -44 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -53 201 -49 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned -43 201 -53 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -43 201 -46 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -42 202 -55 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -38 202 -42 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -23 201 -55 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -31 202 -42 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -50 201 -54 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -52 201 -50 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -25 201 -42 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned -51 201 -52 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -49 201 -56 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -29 201 -48 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -46 201 -53 run function rlk:room/prop/p_grass
return 5
