# 구역 건설 (normal8_1, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -12 200 -14 -11 200 -13 minecraft:gravel
execute if score #zs room matches 2 run fill -20 209 -12 -20 210 -9 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 209 -4 -20 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 -16 -20 210 -15 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 201 -4 -20 202 -2 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 203 -1 -1 204 -1 minecraft:prismarine
execute if score #zs room matches 2 run fill -1 201 -9 -1 203 -6 minecraft:calcite
execute if score #zs room matches 2 run fill -1 209 -10 -1 210 -8 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 204 -18 -1 207 -18 minecraft:calcite
execute if score #zs room matches 2 run fill -1 210 -4 -1 210 -3 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 201 -10 -1 202 -7 minecraft:prismarine
execute if score #zs room matches 2 run fill -13 203 -20 -13 206 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -16 210 -20 -11 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -9 207 -20 -4 208 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -16 210 -20 -15 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -12 202 -1 -7 202 -1 minecraft:prismarine
execute if score #zs room matches 2 run fill -17 210 -1 -12 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -17 208 -1 -14 209 -1 minecraft:diorite
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 201 -19 -18 201 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -18 -17 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -17 -16 201 -13 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -13 -17 201 -12 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -12 -18 201 -11 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -17 -18 201 -13 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -17 -18 202 -13 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -16 -17 201 -14 minecraft:dirt
execute if score #zs room matches 2 run fill -17 202 -16 -17 202 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 -3 -13 207 -2 minecraft:calcite
execute if score #zs room matches 2 run fill -15 208 -3 -13 208 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -7 -16 207 -6 minecraft:diorite
execute if score #zs room matches 2 run fill -17 208 -7 -16 208 -6 minecraft:podzol
execute if score #zs room matches 2 positioned -17 201 -19 run function rlk:room/prop/fo_crates
execute if score #zs room matches 2 positioned -6 201 -5 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -6 201 -2 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -7 201 -17 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -12 201 -3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -19 203 -13 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -12 201 -7 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -9 201 -18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -7 201 -16 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 run setblock -17 209 -7 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -17 209 -6 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -16 209 -6 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -14 209 -2 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -13 209 -3 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -13 209 -2 minecraft:short_grass keep
return 3
