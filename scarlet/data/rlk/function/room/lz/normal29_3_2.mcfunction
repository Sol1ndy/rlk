# 구역 건설 (normal29_3, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -40 -40 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -21 201 -40 -21 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 -40 -22 209 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 -21 -22 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -39 201 -39 -22 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -39 -22 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -25 200 -38 -24 200 -37 minecraft:moss_block
execute if score #zs room matches 2 run fill -25 200 -28 -23 200 -27 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -40 203 -26 -40 204 -24 minecraft:stone
execute if score #zs room matches 2 run fill -40 210 -34 -40 210 -32 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -35 -40 210 -35 minecraft:oak_log
execute if score #zs room matches 2 run fill -21 209 -30 -21 210 -26 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 207 -33 -21 210 -32 minecraft:stone
execute if score #zs room matches 2 run fill -21 210 -28 -21 210 -26 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -21 201 -28 -21 210 -28 minecraft:oak_log
execute if score #zs room matches 2 run fill -34 206 -40 -29 209 -40 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -28 208 -40 -23 208 -40 minecraft:moss_block
execute if score #zs room matches 2 run fill -25 209 -40 -22 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -26 203 -40 -21 203 -40 minecraft:cobblestone
execute if score #zs room matches 2 run fill -33 208 -40 -31 209 -40 minecraft:moss_block
execute if score #zs room matches 2 run fill -32 203 -21 -29 204 -21 minecraft:cobblestone
execute if score #zs room matches 2 run fill -31 209 -21 -29 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -25 207 -21 -21 210 -21 minecraft:stone
execute if score #zs room matches 2 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -40 -22 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -21 -22 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -39 -22 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -36 201 -34 -35 201 -33 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 -33 -37 201 -33 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -32 -38 201 -32 minecraft:podzol
execute if score #zs room matches 2 run fill -35 201 -32 -35 201 -27 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -31 -39 201 -30 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 -27 -36 201 -27 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 -26 -37 201 -25 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 -32 -36 201 -31 minecraft:dirt
execute if score #zs room matches 2 run fill -37 202 -32 -36 202 -31 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 -31 -38 201 -27 minecraft:dirt
execute if score #zs room matches 2 run fill -38 202 -31 -38 202 -27 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 -30 -36 201 -28 minecraft:dirt
execute if score #zs room matches 2 run fill -36 202 -30 -36 202 -28 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -29 -39 201 -29 minecraft:dirt
execute if score #zs room matches 2 run fill -39 202 -29 -39 202 -29 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 -27 -37 201 -27 minecraft:dirt
execute if score #zs room matches 2 run fill -37 202 -27 -37 202 -27 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 -30 -37 202 -28 minecraft:dirt
execute if score #zs room matches 2 run fill -37 203 -30 -37 203 -28 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -28 -39 206 -27 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -39 207 -28 -39 207 -27 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -26 -39 206 -24 minecraft:stone
execute if score #zs room matches 2 run fill -39 207 -26 -39 207 -24 minecraft:podzol
execute if score #zs room matches 2 positioned -39 201 -39 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 2 positioned -25 201 -31 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 2 positioned -26 201 -29 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned -22 201 -28 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -29 201 -24 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -36 203 -28 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -36 202 -27 run function rlk:room/prop/f_grass
return 3
