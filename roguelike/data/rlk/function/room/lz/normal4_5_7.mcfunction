# 구역 건설 (normal4_5, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 20 -41 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 20 -60 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 20 -41 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 20 -42 209 20 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 39 -42 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 21 -42 208 38 minecraft:air
execute if score #zs room matches 2 run fill -59 209 21 -42 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -51 200 21 -50 200 23 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -48 200 22 -45 200 25 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -60 209 21 -60 210 21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -60 204 33 -60 204 35 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill -60 202 32 -60 203 36 minecraft:calcite
execute if score #zs room matches 2 run fill -60 209 33 -60 210 37 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -60 203 32 -60 203 34 minecraft:calcite
execute if score #zs room matches 2 run fill -41 210 26 -41 210 26 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -41 207 23 -41 210 27 minecraft:moss_block
execute if score #zs room matches 2 run fill -56 202 20 -51 205 20 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill -49 204 20 -47 206 20 minecraft:prismarine
execute if score #zs room matches 2 run fill -47 209 39 -47 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -58 203 39 -57 206 39 minecraft:diorite
execute if score #zs room matches 2 run fill -53 201 39 -48 204 39 minecraft:calcite
execute if score #zs room matches 2 run fill -60 210 20 -60 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -41 210 20 -41 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 20 -42 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 39 -42 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 21 -42 210 38 minecraft:air
execute if score #zs room matches 2 run fill -44 201 24 -42 201 25 minecraft:podzol
execute if score #zs room matches 2 run fill -45 201 26 -45 201 36 minecraft:podzol
execute if score #zs room matches 2 run fill -42 201 26 -42 201 26 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 33 -57 201 33 minecraft:podzol
execute if score #zs room matches 2 run fill -57 201 34 -56 201 34 minecraft:podzol
execute if score #zs room matches 2 run fill -42 201 34 -42 201 36 minecraft:podzol
execute if score #zs room matches 2 run fill -56 201 35 -55 201 35 minecraft:podzol
execute if score #zs room matches 2 run fill -49 201 35 -46 201 35 minecraft:podzol
execute if score #zs room matches 2 run fill -44 201 35 -43 201 36 minecraft:podzol
execute if score #zs room matches 2 run fill -55 201 36 -55 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill -48 201 36 -46 201 36 minecraft:podzol
execute if score #zs room matches 2 run fill -44 201 26 -43 201 34 minecraft:dirt
execute if score #zs room matches 2 run fill -44 202 26 -43 202 34 minecraft:podzol
execute if score #zs room matches 2 run fill -42 201 27 -42 201 33 minecraft:dirt
execute if score #zs room matches 2 run fill -42 202 27 -42 202 33 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 34 -58 201 38 minecraft:dirt
execute if score #zs room matches 2 run fill -59 202 34 -58 202 38 minecraft:podzol
execute if score #zs room matches 2 run fill -57 201 35 -57 201 38 minecraft:dirt
execute if score #zs room matches 2 run fill -57 202 35 -57 202 38 minecraft:podzol
execute if score #zs room matches 2 run fill -56 201 36 -56 201 38 minecraft:dirt
execute if score #zs room matches 2 run fill -56 202 36 -56 202 38 minecraft:podzol
execute if score #zs room matches 2 run fill -53 199 35 -50 199 36 minecraft:clay
execute if score #zs room matches 2 run fill -53 200 35 -50 200 36 minecraft:water
execute if score #zs room matches 2 run fill -54 200 35 -54 200 35 minecraft:sand
execute if score #zs room matches 2 run fill -49 200 36 -49 200 37 minecraft:sand
execute if score #zs room matches 2 run fill -54 200 37 -54 200 37 minecraft:sand
execute if score #zs room matches 2 run setblock -53 200 35 minecraft:seagrass
execute if score #zs room matches 2 run setblock -52 200 35 minecraft:seagrass
execute if score #zs room matches 2 run setblock -51 200 35 minecraft:seagrass
execute if score #zs room matches 2 positioned -56 201 32 run function rlk:room/prop/fo_crates
execute if score #zs room matches 2 positioned -48 201 38 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 2 positioned -44 203 27 run function rlk:room/prop/fo_pipe_z
execute if score #zs room matches 2 positioned -42 203 32 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -59 201 31 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -47 202 35 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -44 202 24 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -52 201 29 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -48 202 36 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -53 201 34 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -57 202 34 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -57 201 23 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -51 201 22 run function rlk:room/prop/fo_white
return 3
