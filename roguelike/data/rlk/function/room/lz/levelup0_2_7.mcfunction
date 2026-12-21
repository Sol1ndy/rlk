# 구역 건설 (levelup0_2, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 -20 39 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -20 38 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -1 38 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -19 38 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -19 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 21 200 -13 25 200 -12 minecraft:calcite
execute if score #zs room matches 2 run fill 27 200 -14 29 200 -12 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 20 209 -10 20 210 -10 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 209 -18 20 210 -14 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 202 -10 20 204 -9 minecraft:moss_block
execute if score #zs room matches 2 run fill 39 201 -14 39 203 -9 minecraft:calcite
execute if score #zs room matches 2 run fill 39 201 -5 39 202 -1 minecraft:prismarine
execute if score #zs room matches 2 run fill 39 209 -17 39 210 -13 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 27 207 -20 29 207 -20 minecraft:prismarine
execute if score #zs room matches 2 run fill 37 209 -20 37 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 35 209 -20 35 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 24 206 -1 26 209 -1 minecraft:calcite
execute if score #zs room matches 2 run fill 32 209 -1 35 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 35 209 -1 39 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 23 201 -1 23 203 -1 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill 21 205 -1 22 205 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -20 38 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -19 38 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 25 201 -19 33 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 26 201 -16 32 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 34 199 -19 36 199 -18 minecraft:clay
execute if score #zs room matches 2 run fill 34 200 -19 36 200 -18 minecraft:water
execute if score #zs room matches 2 run fill 34 199 -17 35 199 -17 minecraft:clay
execute if score #zs room matches 2 run fill 34 200 -17 35 200 -17 minecraft:water
execute if score #zs room matches 2 run fill 33 199 -16 34 199 -16 minecraft:clay
execute if score #zs room matches 2 run fill 33 200 -16 34 200 -16 minecraft:water
execute if score #zs room matches 2 run fill 37 200 -19 37 200 -18 minecraft:sand
execute if score #zs room matches 2 run fill 33 200 -15 33 200 -15 minecraft:sand
execute if score #zs room matches 2 run setblock 33 200 -16 minecraft:seagrass
execute if score #zs room matches 2 positioned 31 202 -15 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 2 positioned 25 202 -17 run function rlk:room/prop/fo_crates
execute if score #zs room matches 2 positioned 32 201 -14 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 26 201 -4 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 28 202 -18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 21 201 -17 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 38 201 -10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 38 201 -12 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 24 201 -13 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 28 201 -14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 26 201 -10 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 25 201 -11 run function rlk:room/prop/p_grass
return 3
