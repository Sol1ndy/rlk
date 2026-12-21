# 구역 건설 (root2_2, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -1 201 -40 -1 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -40 -2 209 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -21 -2 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -8 200 -38 -6 200 -35 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -20 207 -36 -20 208 -36 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 203 -38 -20 205 -38 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 210 -27 -20 210 -24 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 210 -38 -20 210 -37 minecraft:stone
execute if score #zs room matches 2 run fill -1 209 -32 -1 210 -28 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 209 -26 -1 210 -26 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 203 -33 -1 204 -28 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 207 -29 -1 208 -25 minecraft:stone
execute if score #zs room matches 2 run fill -1 204 -31 -1 207 -31 minecraft:cobblestone
execute if score #zs room matches 2 run fill -14 202 -40 -14 203 -40 minecraft:stone
execute if score #zs room matches 2 run fill -6 206 -40 -6 207 -40 minecraft:moss_block
execute if score #zs room matches 2 run fill -19 209 -40 -19 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -14 209 -21 -13 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -19 205 -21 -15 206 -21 minecraft:cobblestone
execute if score #zs room matches 2 run fill -9 208 -21 -8 210 -21 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -39 -2 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -15 201 -38 -14 201 -38 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -37 -15 201 -37 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -36 -16 201 -36 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -35 -17 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -27 -18 201 -26 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -26 -17 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -39 -17 201 -37 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -39 -17 202 -37 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -38 -16 201 -38 minecraft:dirt
execute if score #zs room matches 2 run fill -16 202 -38 -16 202 -38 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -25 -18 201 -22 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -25 -18 202 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -39 -11 207 -39 minecraft:stone
execute if score #zs room matches 2 run fill -16 208 -39 -11 208 -39 minecraft:podzol
execute if score #zs room matches 2 positioned -11 201 -36 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 2 positioned -11 201 -22 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -13 201 -31 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -18 203 -24 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -4 201 -22 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -3 201 -22 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -16 202 -37 run function rlk:room/prop/f_flower
return 3
