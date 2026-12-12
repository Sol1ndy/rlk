# 구역 건설 (normal20_1, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -13 200 -13 -10 200 -12 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -20 201 -7 -20 203 -5 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill -20 209 -3 -20 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 209 -19 -20 210 -19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 204 -9 -1 205 -9 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 207 -17 -1 207 -14 minecraft:calcite
execute if score #zs room matches 2 run fill -1 209 -12 -1 210 -10 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 209 -9 -1 210 -8 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -18 206 -20 -15 209 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -8 207 -20 -5 210 -20 minecraft:diorite
execute if score #zs room matches 2 run fill -11 203 -20 -6 205 -20 minecraft:diorite
execute if score #zs room matches 2 run fill -15 202 -20 -11 204 -20 minecraft:calcite
execute if score #zs room matches 2 run fill -16 209 -1 -16 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -14 209 -1 -10 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 209 -1 -20 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -16 209 -1 -11 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 209 -1 -1 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -11 209 -1 -9 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -12 201 -19 -10 201 -19 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -19 -4 201 -19 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 -18 -11 201 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 -18 -3 201 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 -17 -12 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 -17 -3 201 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -11 201 -15 -6 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 -14 -5 201 -12 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 -13 -4 201 -13 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 -19 -7 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill -9 202 -19 -7 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -10 201 -18 -10 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill -10 202 -18 -10 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -18 -6 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill -6 202 -18 -6 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -11 201 -17 -11 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill -11 202 -17 -11 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 -17 -5 201 -15 minecraft:dirt
execute if score #zs room matches 2 run fill -5 202 -17 -5 202 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -15 199 -19 -14 199 -15 minecraft:clay
execute if score #zs room matches 2 run fill -15 200 -19 -14 200 -15 minecraft:water
execute if score #zs room matches 2 run fill -16 200 -19 -16 200 -17 minecraft:sand
execute if score #zs room matches 2 run fill -13 200 -19 -13 200 -19 minecraft:sand
execute if score #zs room matches 2 run fill -15 200 -14 -15 200 -14 minecraft:sand
execute if score #zs room matches 2 run setblock -15 200 -16 minecraft:seagrass
execute if score #zs room matches 2 run setblock -14 200 -16 minecraft:seagrass
execute if score #zs room matches 2 run setblock -14 200 -15 minecraft:seagrass
execute if score #zs room matches 2 positioned -19 201 -16 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 2 positioned -3 201 -5 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 2 positioned -16 201 -15 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -13 202 -18 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -9 202 -15 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -17 201 -5 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -3 201 -19 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -8 203 -18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -2 201 -7 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -7 202 -15 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -7 201 -10 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -5 201 -9 run function rlk:room/prop/p_grass
return 3
