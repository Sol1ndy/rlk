# 구역 건설 (normal4_2, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 0 -40 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -21 201 0 -21 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 0 -22 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 19 -22 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -39 201 1 -22 208 18 minecraft:air
execute if score #zs room matches 2 run fill -39 209 1 -22 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -33 200 3 -29 200 6 minecraft:moss_block
execute if score #zs room matches 2 run fill -26 200 14 -22 200 16 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 209 17 -40 210 18 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 209 8 -40 210 13 minecraft:cobblestone
execute if score #zs room matches 2 run fill -40 201 3 -40 210 3 minecraft:oak_log
execute if score #zs room matches 2 run fill -40 202 17 -40 203 17 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 203 1 -40 204 1 minecraft:stone
execute if score #zs room matches 2 run fill -40 205 7 -40 206 12 minecraft:moss_block
execute if score #zs room matches 2 run fill -21 209 14 -21 209 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -21 203 8 -21 205 8 minecraft:stone
execute if score #zs room matches 2 run fill -21 201 16 -21 210 16 minecraft:oak_log
execute if score #zs room matches 2 run fill -21 207 2 -21 209 6 minecraft:stone
execute if score #zs room matches 2 run fill -21 206 5 -21 208 8 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -21 205 5 -21 207 8 minecraft:moss_block
execute if score #zs room matches 2 run fill -37 204 0 -33 206 0 minecraft:moss_block
execute if score #zs room matches 2 run fill -35 207 0 -34 209 0 minecraft:moss_block
execute if score #zs room matches 2 run fill -35 210 0 -30 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -38 210 0 -38 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -38 204 0 -38 205 0 minecraft:stone
execute if score #zs room matches 2 run fill -35 209 19 -32 210 19 minecraft:stone
execute if score #zs room matches 2 run fill -23 208 19 -22 210 19 minecraft:stone
execute if score #zs room matches 2 run fill -40 208 19 -36 210 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill -30 201 19 -27 201 19 minecraft:stone
execute if score #zs room matches 2 run fill -38 201 19 -38 210 19 minecraft:oak_log
execute if score #zs room matches 2 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 19 -22 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 1 -22 210 18 minecraft:air
execute if score #zs room matches 2 run fill -27 201 1 -27 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 3 -22 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 1 -22 201 2 minecraft:dirt
execute if score #zs room matches 2 run fill -26 202 1 -22 202 2 minecraft:podzol
execute if score #zs room matches 2 positioned -32 201 16 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 2 positioned -31 201 4 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 2 positioned -37 201 2 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -39 201 3 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -25 201 9 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned -25 201 12 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -35 201 9 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -32 201 18 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -39 201 11 run function rlk:room/prop/f_flower
return 3
