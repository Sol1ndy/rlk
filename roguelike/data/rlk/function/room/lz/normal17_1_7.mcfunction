# 구역 건설 (normal17_1, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -18 200 8 -17 200 11 minecraft:gravel
execute if score #zs room matches 2 run fill -7 200 3 -4 200 4 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -4 200 3 -2 200 5 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 202 14 -20 205 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 209 10 -20 210 15 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 209 13 -20 210 13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 202 8 -20 203 13 minecraft:diorite
execute if score #zs room matches 2 run fill -1 209 16 -1 210 16 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 210 14 -1 210 18 minecraft:prismarine
execute if score #zs room matches 2 run fill -1 205 12 -1 205 12 minecraft:calcite
execute if score #zs room matches 2 run fill -20 209 0 -17 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -12 209 0 -11 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 209 0 -20 210 0 minecraft:calcite
execute if score #zs room matches 2 run fill -9 210 0 -5 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -5 209 19 -3 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -4 209 19 -1 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -19 210 19 -17 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -19 210 19 -15 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -19 201 1 -19 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill -11 201 1 -10 201 4 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 5 -18 201 6 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 5 -11 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 6 -15 201 7 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 16 -2 201 16 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 17 -5 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 1 -12 201 2 minecraft:dirt
execute if score #zs room matches 2 run fill -18 202 1 -12 202 2 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 3 -17 201 4 minecraft:dirt
execute if score #zs room matches 2 run fill -18 202 3 -17 202 4 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 3 -12 201 4 minecraft:dirt
execute if score #zs room matches 2 run fill -14 202 3 -12 202 4 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 5 -15 201 5 minecraft:dirt
execute if score #zs room matches 2 run fill -17 202 5 -15 202 5 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 17 -2 201 17 minecraft:dirt
execute if score #zs room matches 2 run fill -4 202 17 -2 202 17 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 18 -4 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -4 202 18 -4 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 18 -2 202 18 minecraft:dirt
execute if score #zs room matches 2 run fill -3 203 18 -2 203 18 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 3 -16 207 4 minecraft:calcite
execute if score #zs room matches 2 run fill -16 208 3 -16 208 4 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 4 -15 207 4 minecraft:calcite
execute if score #zs room matches 2 run fill -15 208 4 -15 208 4 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 3 -15 207 3 minecraft:diorite
execute if score #zs room matches 2 run fill -15 208 3 -15 208 3 minecraft:podzol
execute if score #zs room matches 2 run fill -9 199 4 -7 199 5 minecraft:clay
execute if score #zs room matches 2 run fill -9 200 4 -7 200 5 minecraft:water
execute if score #zs room matches 2 run fill -16 199 11 -15 199 13 minecraft:clay
execute if score #zs room matches 2 run fill -16 200 11 -15 200 13 minecraft:water
execute if score #zs room matches 2 run fill -17 199 14 -16 199 18 minecraft:clay
execute if score #zs room matches 2 run fill -17 200 14 -16 200 18 minecraft:water
execute if score #zs room matches 2 run fill -9 200 3 -6 200 3 minecraft:sand
execute if score #zs room matches 2 run setblock -17 200 14 minecraft:seagrass
execute if score #zs room matches 2 run setblock -17 200 16 minecraft:seagrass
execute if score #zs room matches 2 run setblock -8 200 4 minecraft:seagrass
execute if score #zs room matches 2 positioned -12 201 18 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 2 positioned -4 201 2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -12 203 2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -18 201 16 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -9 201 8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -18 202 6 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -17 201 8 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -9 201 3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -3 201 10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 run setblock -16 209 3 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -15 209 3 minecraft:birch_leaves[persistent=true] keep
return 3
