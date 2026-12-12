# 구역 건설 (levelup4_3, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 20 20 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 20 39 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 20 38 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 39 38 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 21 38 208 38 minecraft:air
execute if score #zs room matches 2 run fill 21 209 21 38 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 24 200 35 25 200 37 minecraft:calcite
execute if score #zs room matches 2 run fill 34 200 34 35 200 36 minecraft:gravel
execute if score #zs room matches 2 run fill 32 200 30 34 200 32 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 209 30 20 210 34 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 209 25 20 209 29 minecraft:calcite
execute if score #zs room matches 2 run fill 20 209 32 20 210 33 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 210 30 20 210 34 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 210 26 20 210 30 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 210 32 20 210 34 minecraft:prismarine
execute if score #zs room matches 2 run fill 39 210 30 39 210 35 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 205 24 39 208 25 minecraft:prismarine
execute if score #zs room matches 2 run fill 39 208 26 39 210 28 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill 39 205 34 39 205 34 minecraft:calcite
execute if score #zs room matches 2 run fill 39 210 26 39 210 31 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 209 33 39 210 34 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 30 208 20 30 210 20 minecraft:prismarine
execute if score #zs room matches 2 run fill 36 210 20 37 210 20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 209 20 20 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 28 210 20 31 210 20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 37 202 39 39 203 39 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill 22 205 39 27 206 39 minecraft:moss_block
execute if score #zs room matches 2 run fill 26 210 39 26 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 36 209 39 36 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 21 209 39 23 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 32 203 39 32 204 39 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 20 38 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 39 38 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 21 38 210 38 minecraft:air
execute if score #zs room matches 2 run fill 33 201 35 33 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 32 201 36 32 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 34 201 37 34 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 38 38 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 27 199 35 29 199 36 minecraft:clay
execute if score #zs room matches 2 run fill 27 200 35 29 200 36 minecraft:water
execute if score #zs room matches 2 run fill 26 200 35 26 200 35 minecraft:sand
execute if score #zs room matches 2 run fill 30 200 36 30 200 36 minecraft:sand
execute if score #zs room matches 2 run fill 26 200 37 28 200 37 minecraft:sand
execute if score #zs room matches 2 run setblock 29 200 36 minecraft:seagrass
execute if score #zs room matches 2 positioned 27 201 25 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 2 positioned 27 201 21 run function rlk:room/prop/fo_rock
execute if score #zs room matches 2 positioned 21 201 21 run function rlk:room/prop/fo_crates
execute if score #zs room matches 2 positioned 36 201 23 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 25 201 26 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 23 201 23 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 24 201 24 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 25 201 38 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 25 201 22 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 33 202 38 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 38 201 22 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 37 201 24 run function rlk:room/prop/p_grass
return 3
