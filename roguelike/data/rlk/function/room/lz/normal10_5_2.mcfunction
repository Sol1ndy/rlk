# 구역 건설 (normal10_5, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -1 201 -40 -1 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -40 -2 209 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -21 -2 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -14 200 -31 -13 200 -29 minecraft:moss_block
execute if score #zs room matches 2 run fill -15 200 -33 -11 200 -31 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 210 -23 -20 210 -23 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 209 -33 -20 210 -29 minecraft:stone
execute if score #zs room matches 2 run fill -20 207 -31 -20 210 -26 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -20 208 -26 -20 209 -24 minecraft:stone
execute if score #zs room matches 2 run fill -20 201 -37 -20 210 -37 minecraft:oak_log
execute if score #zs room matches 2 run fill -1 201 -40 -1 201 -35 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -1 204 -35 -1 205 -30 minecraft:stone
execute if score #zs room matches 2 run fill -1 204 -36 -1 204 -34 minecraft:moss_block
execute if score #zs room matches 2 run fill -4 201 -40 -4 210 -40 minecraft:oak_log
execute if score #zs room matches 2 run fill -12 203 -40 -8 206 -40 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -12 201 -40 -12 210 -40 minecraft:oak_log
execute if score #zs room matches 2 run fill -11 210 -40 -7 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -15 201 -21 -15 210 -21 minecraft:oak_log
execute if score #zs room matches 2 run fill -6 207 -21 -6 208 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill -9 201 -21 -9 210 -21 minecraft:oak_log
execute if score #zs room matches 2 run fill -20 201 -21 -18 204 -21 minecraft:cobblestone
execute if score #zs room matches 2 run fill -11 209 -21 -9 210 -21 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -11 204 -21 -10 204 -21 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -39 -2 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -14 201 -25 -12 201 -25 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -24 -15 201 -24 minecraft:podzol
execute if score #zs room matches 2 run fill -12 201 -24 -12 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -24 -13 201 -22 minecraft:dirt
execute if score #zs room matches 2 run fill -14 202 -24 -13 202 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -23 -15 201 -23 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -23 -15 202 -23 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -22 -15 202 -22 minecraft:dirt
execute if score #zs room matches 2 run fill -19 203 -22 -15 203 -22 minecraft:podzol
execute if score #zs room matches 2 positioned -19 201 -39 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 2 positioned -16 201 -37 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -14 201 -38 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -10 201 -32 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned -5 201 -30 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -6 201 -30 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -4 201 -37 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -15 201 -30 run function rlk:room/prop/f_moss
execute if score #zs room matches 3 positioned -7 201 -24 run function rlk:room/prop/f_tree_b
execute if score #zs room matches 3 positioned -9 201 -25 run function rlk:room/prop/f_tree_a
return 3
