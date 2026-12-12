# 구역 건설 (first8_3, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -60 39 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -60 20 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 39 201 -60 39 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 -60 38 209 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 -41 38 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 21 201 -59 38 208 -42 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -59 38 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 210 -55 20 210 -53 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 201 -47 20 203 -44 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 201 -58 20 201 -57 minecraft:stone
execute if score #zs room matches 2 run fill 20 210 -48 20 210 -47 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 201 -51 20 203 -46 minecraft:moss_block
execute if score #zs room matches 2 run fill 39 201 -55 39 201 -55 minecraft:cobblestone
execute if score #zs room matches 2 run fill 39 210 -41 39 210 -41 minecraft:moss_block
execute if score #zs room matches 2 run fill 39 202 -59 39 202 -55 minecraft:cobblestone
execute if score #zs room matches 2 run fill 39 209 -52 39 209 -49 minecraft:moss_block
execute if score #zs room matches 2 run fill 39 210 -60 39 210 -57 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 35 202 -60 37 204 -60 minecraft:cobblestone
execute if score #zs room matches 2 run fill 29 209 -60 30 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 29 205 -60 30 205 -60 minecraft:stone
execute if score #zs room matches 2 run fill 36 206 -60 39 207 -60 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 26 209 -41 30 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 21 209 -41 26 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 28 203 -41 28 204 -41 minecraft:moss_block
execute if score #zs room matches 2 run fill 26 210 -41 30 210 -41 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 210 -60 20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 -60 39 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -60 38 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -41 38 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -59 38 210 -42 minecraft:air
execute if score #zs room matches 2 run fill 26 201 -59 27 201 -57 minecraft:podzol
execute if score #zs room matches 2 run fill 27 201 -56 27 201 -55 minecraft:podzol
execute if score #zs room matches 2 run fill 28 201 -55 34 201 -55 minecraft:podzol
execute if score #zs room matches 2 run fill 38 201 -55 38 201 -52 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 -54 37 201 -54 minecraft:podzol
execute if score #zs room matches 2 run fill 28 201 -59 28 201 -56 minecraft:dirt
execute if score #zs room matches 2 run fill 28 202 -59 28 202 -56 minecraft:podzol
execute if score #zs room matches 2 run fill 37 201 -59 38 201 -56 minecraft:dirt
execute if score #zs room matches 2 run fill 37 202 -59 38 202 -56 minecraft:podzol
execute if score #zs room matches 2 run fill 29 201 -56 34 201 -56 minecraft:dirt
execute if score #zs room matches 2 run fill 29 202 -56 34 202 -56 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 -55 37 201 -55 minecraft:dirt
execute if score #zs room matches 2 run fill 35 202 -55 37 202 -55 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 -59 36 202 -56 minecraft:dirt
execute if score #zs room matches 2 run fill 35 203 -59 36 203 -56 minecraft:podzol
execute if score #zs room matches 2 run fill 30 201 -59 32 207 -57 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 30 208 -59 32 208 -57 minecraft:podzol
execute if score #zs room matches 2 run fill 29 201 -59 29 207 -57 minecraft:stone
execute if score #zs room matches 2 run fill 29 208 -59 29 208 -57 minecraft:podzol
execute if score #zs room matches 2 run fill 33 201 -59 34 207 -57 minecraft:stone
execute if score #zs room matches 2 run fill 33 208 -59 34 208 -57 minecraft:podzol
execute if score #zs room matches 2 positioned 29 201 -45 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 2 positioned 34 201 -47 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 26 201 -53 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned 32 201 -53 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 31 201 -43 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 26 201 -55 run function rlk:room/prop/f_grass
return 3
