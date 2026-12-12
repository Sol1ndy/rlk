# 구역 건설 (normal25_1, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -6 200 11 -2 200 13 minecraft:calcite
execute if score #zs room matches 2 run fill -15 200 7 -13 200 10 minecraft:calcite
execute if score #zs room matches 2 run fill -20 209 3 -20 210 6 minecraft:diorite
execute if score #zs room matches 2 run fill -20 207 10 -20 208 15 minecraft:diorite
execute if score #zs room matches 2 run fill -20 209 3 -20 210 5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 209 2 -1 210 4 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 204 7 -1 205 8 minecraft:diorite
execute if score #zs room matches 2 run fill -1 209 0 -1 210 4 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 205 16 -1 207 17 minecraft:moss_block
execute if score #zs room matches 2 run fill -5 202 0 -3 203 0 minecraft:prismarine
execute if score #zs room matches 2 run fill -9 201 0 -6 202 0 minecraft:diorite
execute if score #zs room matches 2 run fill -7 209 0 -6 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -6 208 19 -6 209 19 minecraft:prismarine
execute if score #zs room matches 2 run fill -2 209 19 -1 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -9 209 19 -8 209 19 minecraft:calcite
execute if score #zs room matches 2 run fill -12 209 19 -9 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -11 209 19 -7 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -13 205 19 -11 207 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -13 201 15 -7 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 16 -13 201 16 minecraft:podzol
execute if score #zs room matches 2 run fill -8 201 16 -7 201 16 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 17 -14 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 17 -8 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 18 -15 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -10 201 18 -10 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -12 201 16 -9 201 16 minecraft:dirt
execute if score #zs room matches 2 run fill -12 202 16 -9 202 16 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 17 -10 201 17 minecraft:dirt
execute if score #zs room matches 2 run fill -13 202 17 -10 202 17 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 18 -11 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -13 202 18 -11 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 3 -8 207 4 minecraft:calcite
execute if score #zs room matches 2 run fill -9 208 3 -8 208 4 minecraft:podzol
execute if score #zs room matches 2 run fill -5 199 14 -4 199 18 minecraft:clay
execute if score #zs room matches 2 run fill -5 200 14 -4 200 18 minecraft:water
execute if score #zs room matches 2 run fill -6 199 15 -6 199 18 minecraft:clay
execute if score #zs room matches 2 run fill -6 200 15 -6 200 18 minecraft:water
execute if score #zs room matches 2 run fill -7 199 17 -7 199 18 minecraft:clay
execute if score #zs room matches 2 run fill -7 200 17 -7 200 18 minecraft:water
execute if score #zs room matches 2 run fill -5 200 13 -3 200 13 minecraft:sand
execute if score #zs room matches 2 run fill -3 200 14 -3 200 18 minecraft:sand
execute if score #zs room matches 2 run setblock -7 200 18 minecraft:seagrass
execute if score #zs room matches 2 run setblock -6 200 17 minecraft:seagrass
execute if score #zs room matches 2 positioned -19 201 18 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 2 positioned -13 201 1 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 2 positioned -13 201 4 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -9 201 1 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -16 201 7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -3 201 14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -15 201 16 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -15 201 7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -4 201 1 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -18 201 3 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -17 201 4 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 run setblock -9 209 3 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -8 209 4 minecraft:short_grass keep
return 3
