# 구역 건설 (normal15_1, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 206 -9 -20 206 -4 minecraft:diorite
execute if score #zs room matches 2 run fill -20 210 -9 -20 210 -4 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 205 -19 -20 205 -15 minecraft:calcite
execute if score #zs room matches 2 run fill -20 210 -14 -20 210 -9 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 207 -14 -20 210 -11 minecraft:prismarine
execute if score #zs room matches 2 run fill -1 210 -7 -1 210 -5 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 210 -16 -1 210 -14 minecraft:calcite
execute if score #zs room matches 2 run fill -1 203 -5 -1 205 -3 minecraft:calcite
execute if score #zs room matches 2 run fill -1 209 -20 -1 210 -19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -19 210 -20 -14 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 201 -20 -16 204 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -10 201 -20 -7 204 -20 minecraft:diorite
execute if score #zs room matches 2 run fill -6 209 -20 -6 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -16 210 -20 -13 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -16 210 -1 -13 210 -1 minecraft:dark_prismarine
execute if score #zs room matches 2 run fill -16 201 -1 -12 201 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -4 210 -1 -2 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 201 -3 -18 201 -2 minecraft:podzol
execute if score #zs room matches 2 positioned -19 201 -17 run function rlk:room/prop/fo_crates
execute if score #zs room matches 2 positioned -18 201 -6 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -19 201 -5 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -19 201 -6 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -13 201 -19 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -15 201 -14 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned -13 201 -12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -3 201 -11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -3 201 -5 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -19 201 -17 run function rlk:room/prop/fo_white
return 3
