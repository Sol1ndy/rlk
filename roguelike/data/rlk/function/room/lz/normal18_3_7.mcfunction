# 구역 건설 (normal18_3, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -12 200 3 -11 200 5 minecraft:moss_block
execute if score #zs room matches 2 run fill -10 200 14 -6 200 17 minecraft:calcite
execute if score #zs room matches 2 run fill -20 209 2 -20 210 6 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 209 6 -20 210 11 minecraft:diorite
execute if score #zs room matches 2 run fill -20 208 9 -20 210 11 minecraft:prismarine
execute if score #zs room matches 2 run fill -20 204 0 -20 204 4 minecraft:diorite
execute if score #zs room matches 2 run fill -1 209 7 -1 210 12 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 205 1 -1 206 6 minecraft:calcite
execute if score #zs room matches 2 run fill -1 202 9 -1 205 11 minecraft:prismarine
execute if score #zs room matches 2 run fill -1 209 1 -1 209 3 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 210 6 -1 210 11 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -13 207 0 -8 208 0 minecraft:calcite
execute if score #zs room matches 2 run fill -15 209 0 -14 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -9 210 0 -5 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -14 210 0 -12 210 0 minecraft:prismarine
execute if score #zs room matches 2 run fill -5 202 19 -1 204 19 minecraft:diorite
execute if score #zs room matches 2 run fill -15 205 19 -10 205 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -6 201 19 -6 204 19 minecraft:calcite
execute if score #zs room matches 2 run fill -13 208 19 -8 208 19 minecraft:calcite
execute if score #zs room matches 2 run fill -13 209 19 -12 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -16 201 13 -16 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 14 -17 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 14 -15 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 15 -18 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 15 -12 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 16 -19 201 16 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 16 -12 201 16 minecraft:podzol
execute if score #zs room matches 2 run fill -12 201 17 -12 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -11 201 18 -11 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 15 -15 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -17 202 15 -15 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 16 -18 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -18 202 16 -18 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 16 -14 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -14 202 16 -14 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 17 -19 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 17 -19 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 17 -13 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -13 202 17 -13 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -17 199 6 -15 199 12 minecraft:clay
execute if score #zs room matches 2 run fill -17 200 6 -15 200 12 minecraft:water
execute if score #zs room matches 2 run fill -19 199 7 -18 199 13 minecraft:clay
execute if score #zs room matches 2 run fill -19 200 7 -18 200 13 minecraft:water
execute if score #zs room matches 2 run fill -17 199 13 -17 199 13 minecraft:clay
execute if score #zs room matches 2 run fill -17 200 13 -17 200 13 minecraft:water
execute if score #zs room matches 2 run fill -19 200 6 -18 200 6 minecraft:sand
execute if score #zs room matches 2 run fill -15 200 13 -15 200 13 minecraft:sand
execute if score #zs room matches 2 run setblock -19 200 12 minecraft:seagrass
execute if score #zs room matches 2 run setblock -17 200 9 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 2 run setblock -17 200 11 minecraft:seagrass
execute if score #zs room matches 2 run setblock -15 200 9 minecraft:seagrass
execute if score #zs room matches 2 positioned -9 201 16 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 2 positioned -17 203 18 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 2 positioned -10 201 18 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 2 positioned -13 201 12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -4 201 1 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -2 201 14 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -7 201 3 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -18 201 5 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -13 201 4 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -4 201 8 run function rlk:room/prop/p_grass
return 3
