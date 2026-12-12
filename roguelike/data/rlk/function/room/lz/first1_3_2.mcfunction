# 구역 건설 (first1_3, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -60 -1 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -60 -20 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -1 201 -60 -1 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -60 -2 209 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -41 -2 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 201 -59 -2 208 -42 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -59 -2 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -12 200 -47 -9 200 -46 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -19 200 -48 -16 200 -47 minecraft:moss_block
execute if score #zs room matches 2 run fill -7 200 -44 -4 200 -43 minecraft:moss_block
execute if score #zs room matches 2 run fill -13 200 -55 -12 200 -53 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 209 -60 -20 210 -58 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 201 -52 -20 202 -50 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 205 -50 -20 208 -46 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -20 205 -52 -20 208 -52 minecraft:stone
execute if score #zs room matches 2 run fill -20 201 -49 -20 202 -47 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 209 -57 -1 210 -52 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 210 -56 -1 210 -54 minecraft:stone
execute if score #zs room matches 2 run fill -1 202 -60 -1 203 -57 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 210 -51 -1 210 -47 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -13 209 -60 -8 210 -60 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -19 201 -60 -19 210 -60 minecraft:oak_log
execute if score #zs room matches 2 run fill -19 209 -60 -17 209 -60 minecraft:cobblestone
execute if score #zs room matches 2 run fill -5 210 -60 -4 210 -60 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -16 209 -41 -16 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 204 -41 -20 206 -41 minecraft:moss_block
execute if score #zs room matches 2 run fill -14 208 -41 -13 209 -41 minecraft:moss_block
execute if score #zs room matches 2 run fill -19 203 -41 -15 204 -41 minecraft:stone
execute if score #zs room matches 2 run fill -16 210 -41 -14 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 -60 -20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -41 -2 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -59 -2 210 -42 minecraft:air
execute if score #zs room matches 2 run fill -9 201 -59 -9 201 -56 minecraft:podzol
execute if score #zs room matches 2 run fill -8 201 -56 -8 201 -55 minecraft:podzol
execute if score #zs room matches 2 run fill -7 201 -55 -6 201 -55 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 -54 -2 201 -54 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -45 -17 201 -42 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -44 -19 201 -42 minecraft:podzol
execute if score #zs room matches 2 run fill -8 201 -59 -8 201 -57 minecraft:dirt
execute if score #zs room matches 2 run fill -8 202 -59 -8 202 -57 minecraft:podzol
execute if score #zs room matches 2 run fill -7 201 -58 -7 201 -56 minecraft:dirt
execute if score #zs room matches 2 run fill -7 202 -58 -7 202 -56 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 -56 -2 201 -55 minecraft:dirt
execute if score #zs room matches 2 run fill -3 202 -56 -2 202 -55 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 -55 -4 201 -55 minecraft:dirt
execute if score #zs room matches 2 run fill -5 202 -55 -4 202 -55 minecraft:podzol
execute if score #zs room matches 2 run fill -7 201 -59 -2 202 -59 minecraft:dirt
execute if score #zs room matches 2 run fill -7 203 -59 -2 203 -59 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -58 -2 202 -58 minecraft:dirt
execute if score #zs room matches 2 run fill -6 203 -58 -2 203 -58 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 -57 -2 202 -57 minecraft:dirt
execute if score #zs room matches 2 run fill -4 203 -57 -2 203 -57 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 -56 -4 202 -56 minecraft:dirt
execute if score #zs room matches 2 run fill -4 203 -56 -4 203 -56 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -56 -5 207 -56 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -6 208 -56 -5 208 -56 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -57 -5 207 -57 minecraft:stone
execute if score #zs room matches 2 run fill -6 208 -57 -5 208 -57 minecraft:podzol
execute if score #zs room matches 2 positioned -19 201 -47 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 2 positioned -13 201 -50 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -2 203 -55 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -6 201 -48 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned -16 201 -46 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned -14 201 -56 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -10 201 -55 run function rlk:room/prop/f_moss
execute if score #zs room matches 3 positioned -16 201 -54 run function rlk:room/prop/f_tree_a
execute if score #zs room matches 3 positioned -17 201 -52 run function rlk:room/prop/f_grass
return 3
