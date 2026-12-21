# 구역 건설 (normal21_2, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -20 -40 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -21 201 -20 -21 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 -20 -22 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 -1 -22 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -39 201 -19 -22 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -19 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -35 200 -16 -33 200 -13 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -34 200 -9 -30 200 -7 minecraft:moss_block
execute if score #zs room matches 2 run fill -26 200 -18 -24 200 -16 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 205 -10 -40 205 -9 minecraft:cobblestone
execute if score #zs room matches 2 run fill -40 209 -9 -40 210 -9 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 210 -19 -40 210 -17 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -19 -40 210 -19 minecraft:oak_log
execute if score #zs room matches 2 run fill -40 201 -14 -40 210 -14 minecraft:oak_log
execute if score #zs room matches 2 run fill -21 201 -14 -21 202 -12 minecraft:moss_block
execute if score #zs room matches 2 run fill -21 207 -13 -21 208 -8 minecraft:stone
execute if score #zs room matches 2 run fill -21 203 -13 -21 204 -8 minecraft:moss_block
execute if score #zs room matches 2 run fill -21 210 -7 -21 210 -3 minecraft:moss_block
execute if score #zs room matches 2 run fill -22 201 -20 -22 210 -20 minecraft:oak_log
execute if score #zs room matches 2 run fill -34 208 -20 -33 209 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -38 210 -20 -33 210 -20 minecraft:stone
execute if score #zs room matches 2 run fill -35 208 -1 -30 210 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -31 201 -1 -31 203 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -32 209 -1 -28 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -20 -22 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -19 -22 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -39 201 -10 -37 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 -9 -36 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 -6 -37 201 -4 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -6 -39 207 -5 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -39 208 -6 -39 208 -5 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -4 -39 207 -4 minecraft:stone
execute if score #zs room matches 2 run fill -39 208 -4 -39 208 -4 minecraft:podzol
execute if score #zs room matches 2 run fill -40 186 -20 -31 199 -16 minecraft:stone
execute if score #zs room matches 3 run fill -39 186 -19 -32 186 -17 minecraft:moss_block
execute if score #zs room matches 3 run fill -39 187 -19 -32 188 -17 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -39 189 -19 -32 201 -17 minecraft:air
execute if score #zs room matches 3 positioned -26 201 -19 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 3 positioned -25 201 -6 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned -25 201 -10 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned -32 201 -13 run function rlk:room/prop/f_petal
execute if score #zs room matches 3 positioned -35 201 -6 run function rlk:room/prop/f_flower
execute if score #zs room matches 3 positioned -24 201 -19 run function rlk:room/prop/f_moss
execute if score #zs room matches 3 positioned -36 202 -8 run function rlk:room/prop/f_moss
execute if score #zs room matches 4 positioned -28 201 -15 run function rlk:room/prop/f_tree_b
execute if score #zs room matches 4 positioned -35 201 -14 run function rlk:room/prop/f_tree_a
return 4
