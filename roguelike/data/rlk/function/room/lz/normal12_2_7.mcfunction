# 구역 건설 (normal12_2, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -11 200 -9 -7 200 -7 minecraft:gravel
execute if score #zs room matches 2 run fill -15 200 -6 -12 200 -4 minecraft:gravel
execute if score #zs room matches 2 run fill -9 200 -8 -6 200 -7 minecraft:moss_block
execute if score #zs room matches 2 run fill -9 200 -14 -7 200 -12 minecraft:calcite
execute if score #zs room matches 2 run fill -20 201 -15 -20 204 -11 minecraft:calcite
execute if score #zs room matches 2 run fill -20 208 -12 -20 210 -10 minecraft:calcite
execute if score #zs room matches 2 run fill -20 206 -7 -20 207 -2 minecraft:calcite
execute if score #zs room matches 2 run fill -20 206 -13 -20 206 -13 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 205 -14 -20 206 -12 minecraft:prismarine
execute if score #zs room matches 2 run fill -1 206 -13 -1 208 -12 minecraft:calcite
execute if score #zs room matches 2 run fill -1 210 -17 -1 210 -13 minecraft:calcite
execute if score #zs room matches 2 run fill -1 209 -12 -1 210 -8 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 209 -17 -1 210 -15 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -6 206 -20 -1 207 -20 minecraft:diorite
execute if score #zs room matches 2 run fill -12 206 -20 -8 207 -20 minecraft:prismarine
execute if score #zs room matches 2 run fill -8 203 -20 -6 206 -20 minecraft:calcite
execute if score #zs room matches 2 run fill -9 202 -1 -9 202 -1 minecraft:diorite
execute if score #zs room matches 2 run fill -14 206 -1 -9 206 -1 minecraft:diorite
execute if score #zs room matches 2 run fill -18 210 -1 -14 210 -1 minecraft:diorite
execute if score #zs room matches 2 run fill -16 201 -1 -13 201 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -18 201 -19 -16 201 -19 minecraft:podzol
execute if score #zs room matches 2 run fill -10 201 -19 -10 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 -18 -15 201 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -17 -14 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 -15 -11 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 -19 -11 201 -19 minecraft:dirt
execute if score #zs room matches 2 run fill -15 202 -19 -11 202 -19 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -18 -11 201 -18 minecraft:dirt
execute if score #zs room matches 2 run fill -14 202 -18 -11 202 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 -17 -11 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill -13 202 -17 -11 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -8 186 -20 -1 199 -16 minecraft:stone
execute if score #zs room matches 3 run fill -7 186 -19 -2 186 -17 minecraft:clay
execute if score #zs room matches 3 run fill -7 187 -19 -2 188 -17 minecraft:water
execute if score #zs room matches 3 run fill -7 189 -19 -2 201 -17 minecraft:air
execute if score #zs room matches 3 positioned -4 201 -5 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 3 positioned -13 203 -17 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 3 positioned -16 201 -10 run function rlk:room/prop/fo_rock
execute if score #zs room matches 3 positioned -9 201 -14 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned -3 201 -10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 3 positioned -13 202 -15 run function rlk:room/prop/fo_flower
execute if score #zs room matches 3 positioned -12 201 -10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 3 positioned -10 201 -11 run function rlk:room/prop/fo_white
execute if score #zs room matches 3 positioned -12 201 -12 run function rlk:room/prop/fo_white
execute if score #zs room matches 3 positioned -5 201 -14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 3 positioned -6 201 -12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 3 positioned -12 201 -14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 3 positioned -11 201 -4 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -5 201 -10 run function rlk:room/prop/fo_tree_b
return 4
