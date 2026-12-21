# 구역 건설 (normal20_2, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -20 -40 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -21 201 -20 -21 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 -20 -22 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 -1 -22 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -39 201 -19 -22 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -19 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -26 200 -9 -24 200 -7 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 210 -12 -40 210 -12 minecraft:stone
execute if score #zs room matches 2 run fill -40 210 -13 -40 210 -10 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 202 -11 -40 205 -6 minecraft:stone
execute if score #zs room matches 2 run fill -40 204 -13 -40 207 -11 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -40 201 -12 -40 203 -7 minecraft:stone
execute if score #zs room matches 2 run fill -21 204 -8 -21 204 -7 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -21 209 -13 -21 210 -8 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 203 -19 -21 206 -14 minecraft:stone
execute if score #zs room matches 2 run fill -21 209 -12 -21 210 -7 minecraft:moss_block
execute if score #zs room matches 2 run fill -21 209 -8 -21 210 -4 minecraft:cobblestone
execute if score #zs room matches 2 run fill -30 205 -20 -25 205 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -27 208 -20 -24 210 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -33 201 -20 -29 203 -20 minecraft:stone
execute if score #zs room matches 2 run fill -37 204 -20 -35 205 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -32 209 -20 -27 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -38 201 -20 -38 210 -20 minecraft:oak_log
execute if score #zs room matches 2 run fill -40 205 -1 -37 206 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -37 209 -1 -33 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -35 201 -1 -34 202 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -20 -22 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -19 -22 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -31 201 -19 -30 201 -19 minecraft:podzol
execute if score #zs room matches 2 run fill -22 201 -19 -22 201 -19 minecraft:podzol
execute if score #zs room matches 2 run fill -31 201 -18 -31 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill -30 201 -17 -30 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 -17 -22 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill -27 201 -16 -27 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -29 201 -15 -28 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -29 201 -19 -29 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill -29 202 -19 -29 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -23 201 -19 -23 201 -18 minecraft:dirt
execute if score #zs room matches 2 run fill -23 202 -19 -23 202 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -30 201 -18 -30 201 -18 minecraft:dirt
execute if score #zs room matches 2 run fill -30 202 -18 -30 202 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 -18 -24 201 -18 minecraft:dirt
execute if score #zs room matches 2 run fill -26 202 -18 -24 202 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -22 201 -18 -22 201 -18 minecraft:dirt
execute if score #zs room matches 2 run fill -22 202 -18 -22 202 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -27 201 -17 -27 201 -17 minecraft:dirt
execute if score #zs room matches 2 run fill -27 202 -17 -27 202 -17 minecraft:podzol
execute if score #zs room matches 2 run fill -28 201 -16 -28 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill -28 202 -16 -28 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -28 201 -19 -24 202 -19 minecraft:dirt
execute if score #zs room matches 2 run fill -28 203 -19 -24 203 -19 minecraft:podzol
execute if score #zs room matches 2 run fill -28 201 -18 -27 202 -18 minecraft:dirt
execute if score #zs room matches 2 run fill -28 203 -18 -27 203 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -28 201 -17 -28 202 -17 minecraft:dirt
execute if score #zs room matches 2 run fill -28 203 -17 -28 203 -17 minecraft:podzol
execute if score #zs room matches 2 positioned -36 201 -9 run function rlk:room/prop/f_bush_b
execute if score #zs room matches 2 positioned -24 201 -15 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -24 201 -3 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned -32 201 -14 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -27 201 -14 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -31 201 -5 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -31 201 -9 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -24 202 -17 run function rlk:room/prop/f_flower
execute if score #zs room matches 3 positioned -37 201 -4 run function rlk:room/prop/f_tree_a
return 3
