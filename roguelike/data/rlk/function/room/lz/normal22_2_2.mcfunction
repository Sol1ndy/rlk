# 구역 건설 (normal22_2, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -20 -40 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -21 201 -20 -21 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 -20 -22 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 -1 -22 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -39 201 -19 -22 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -19 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 206 -15 -40 206 -13 minecraft:cobblestone
execute if score #zs room matches 2 run fill -40 209 -19 -40 210 -14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 202 -3 -40 205 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 203 -2 -40 204 -2 minecraft:moss_block
execute if score #zs room matches 2 run fill -21 207 -19 -21 209 -15 minecraft:cobblestone
execute if score #zs room matches 2 run fill -21 210 -19 -21 210 -17 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 206 -16 -21 206 -13 minecraft:stone
execute if score #zs room matches 2 run fill -21 201 -6 -21 202 -3 minecraft:stone
execute if score #zs room matches 2 run fill -21 209 -11 -21 210 -6 minecraft:stone
execute if score #zs room matches 2 run fill -21 205 -7 -21 206 -7 minecraft:stone
execute if score #zs room matches 2 run fill -33 203 -20 -28 206 -20 minecraft:stone
execute if score #zs room matches 2 run fill -39 210 -20 -37 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -29 210 -20 -26 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -27 201 -20 -27 210 -20 minecraft:oak_log
execute if score #zs room matches 2 run fill -35 201 -20 -35 210 -20 minecraft:oak_log
execute if score #zs room matches 2 run fill -40 204 -20 -40 207 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -22 203 -1 -22 204 -1 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -32 209 -1 -28 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -28 201 -1 -28 210 -1 minecraft:oak_log
execute if score #zs room matches 2 run fill -31 201 -1 -31 210 -1 minecraft:oak_log
execute if score #zs room matches 2 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -20 -22 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -19 -22 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -35 201 -17 -35 201 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 -16 -36 201 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -34 201 -16 -32 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -15 -37 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -31 201 -15 -31 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -14 -38 201 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -35 201 -14 -35 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -13 -39 201 -9 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 -10 -38 201 -8 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 -9 -37 201 -8 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 -8 -36 201 -8 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 -15 -35 201 -15 minecraft:dirt
execute if score #zs room matches 2 run fill -36 202 -15 -35 202 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 -14 -36 201 -10 minecraft:dirt
execute if score #zs room matches 2 run fill -37 202 -14 -36 202 -10 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 -13 -38 201 -11 minecraft:dirt
execute if score #zs room matches 2 run fill -38 202 -13 -38 202 -11 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 -9 -36 201 -9 minecraft:dirt
execute if score #zs room matches 2 run fill -36 202 -9 -36 202 -9 minecraft:podzol
execute if score #zs room matches 2 positioned -30 201 -19 run function rlk:room/prop/f_stump
execute if score #zs room matches 2 positioned -36 201 -19 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 2 positioned -29 201 -17 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 2 positioned -35 202 -11 run function rlk:room/prop/f_stump
execute if score #zs room matches 2 positioned -33 201 -10 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -23 201 -9 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned -23 201 -19 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -36 201 -6 run function rlk:room/prop/f_grass
return 3
