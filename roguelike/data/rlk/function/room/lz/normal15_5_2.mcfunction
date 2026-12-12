# 구역 건설 (normal15_5, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -60 19 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -60 0 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -60 19 209 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -41 19 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -59 19 208 -42 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -59 19 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -60 39 200 -41 minecraft:podzol
execute if score #zs room matches 2 run fill 39 201 -60 39 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 20 201 -60 38 209 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 20 201 -41 38 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 20 201 -59 38 208 -42 minecraft:air
execute if score #zs room matches 3 run fill 20 209 -59 38 209 -42 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 28 200 -56 29 200 -55 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 17 200 -51 18 200 -50 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill 31 200 -59 33 200 -56 minecraft:moss_block
execute if score #zs room matches 3 run fill 7 200 -46 8 200 -45 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 22 200 -50 23 200 -47 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 20 200 -48 24 200 -45 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 0 207 -60 0 207 -57 minecraft:stone
execute if score #zs room matches 3 run fill 0 209 -54 0 210 -52 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 210 -51 0 210 -50 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 209 -54 0 209 -49 minecraft:moss_block
execute if score #zs room matches 3 run fill 3 207 -60 7 210 -60 minecraft:stone
execute if score #zs room matches 3 run fill 10 210 -60 15 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 12 204 -60 12 207 -60 minecraft:stone
execute if score #zs room matches 3 run fill 8 201 -60 10 203 -60 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill 6 202 -41 7 203 -41 minecraft:cobblestone
execute if score #zs room matches 3 run fill 39 208 -52 39 209 -48 minecraft:cobblestone
execute if score #zs room matches 4 run fill 39 209 -59 39 209 -57 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 201 -50 39 201 -47 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 39 210 -51 39 210 -50 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 25 201 -60 25 210 -60 minecraft:oak_log
execute if score #zs room matches 4 run fill 29 201 -60 29 210 -60 minecraft:oak_log
execute if score #zs room matches 4 run fill 26 210 -60 27 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 28 201 -41 31 201 -41 minecraft:moss_block
execute if score #zs room matches 4 run fill 34 207 -41 37 210 -41 minecraft:cobblestone
execute if score #zs room matches 4 run fill 37 205 -41 38 207 -41 minecraft:moss_block
execute if score #zs room matches 4 run fill 35 201 -41 35 210 -41 minecraft:oak_log
execute if score #zs room matches 4 run fill 22 204 -41 24 205 -41 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -60 19 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -41 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -59 19 210 -42 minecraft:air
execute if score #zs room matches 4 run fill 39 210 -60 39 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 -60 38 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 -41 38 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 -59 38 210 -42 minecraft:air
execute if score #zs room matches 4 run fill 8 201 -59 9 201 -59 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 -59 17 201 -59 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -58 8 201 -58 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 -58 24 201 -57 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -57 7 201 -57 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 -57 25 201 -53 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -56 8 201 -51 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 -55 24 201 -55 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -54 15 201 -49 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -51 9 201 -50 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -50 10 201 -49 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -49 14 201 -49 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -59 16 201 -59 minecraft:dirt
execute if score #zs room matches 4 run fill 10 202 -59 16 202 -59 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -58 11 201 -58 minecraft:dirt
execute if score #zs room matches 4 run fill 9 202 -58 11 202 -58 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -58 17 201 -58 minecraft:dirt
execute if score #zs room matches 4 run fill 15 202 -58 17 202 -58 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -57 10 201 -57 minecraft:dirt
execute if score #zs room matches 4 run fill 8 202 -57 10 202 -57 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 -57 23 201 -56 minecraft:dirt
execute if score #zs room matches 4 run fill 16 202 -57 23 202 -56 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -56 9 201 -52 minecraft:dirt
execute if score #zs room matches 4 run fill 9 202 -56 9 202 -52 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 -56 24 201 -56 minecraft:dirt
execute if score #zs room matches 4 run fill 24 202 -56 24 202 -56 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -55 15 201 -55 minecraft:dirt
execute if score #zs room matches 4 run fill 15 202 -55 15 202 -55 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 -54 14 201 -50 minecraft:dirt
execute if score #zs room matches 4 run fill 14 202 -54 14 202 -50 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -53 10 201 -51 minecraft:dirt
execute if score #zs room matches 4 run fill 10 202 -53 10 202 -51 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -52 11 201 -50 minecraft:dirt
execute if score #zs room matches 4 run fill 11 202 -52 11 202 -50 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -51 13 201 -50 minecraft:dirt
execute if score #zs room matches 4 run fill 12 202 -51 13 202 -50 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -58 14 202 -55 minecraft:dirt
execute if score #zs room matches 4 run fill 12 203 -58 14 203 -55 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -57 11 202 -53 minecraft:dirt
execute if score #zs room matches 4 run fill 11 203 -57 11 203 -53 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -57 15 202 -56 minecraft:dirt
execute if score #zs room matches 4 run fill 15 203 -57 15 203 -56 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -56 10 202 -54 minecraft:dirt
execute if score #zs room matches 4 run fill 10 203 -56 10 203 -54 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -54 13 202 -52 minecraft:dirt
execute if score #zs room matches 4 run fill 12 203 -54 13 203 -52 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -46 13 205 -46 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 11 206 -46 13 206 -46 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -45 12 205 -45 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 11 206 -45 12 206 -45 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -47 13 205 -47 minecraft:stone
execute if score #zs room matches 4 run fill 12 206 -47 13 206 -47 minecraft:podzol
execute if score #zs room matches 4 run fill 30 201 -59 30 206 -59 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 30 207 -59 30 207 -59 minecraft:podzol
execute if score #zs room matches 4 run fill 28 201 -59 29 206 -59 minecraft:stone
execute if score #zs room matches 4 run fill 28 207 -59 29 207 -59 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 -59 20 207 -58 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 18 208 -59 20 208 -58 minecraft:podzol
execute if score #zs room matches 4 run fill 27 201 -54 27 207 -54 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 27 208 -54 27 208 -54 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 -59 23 207 -58 minecraft:stone
execute if score #zs room matches 4 run fill 21 208 -59 23 208 -58 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 -55 27 207 -55 minecraft:stone
execute if score #zs room matches 4 run fill 26 208 -55 27 208 -55 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 -54 26 207 -54 minecraft:stone
execute if score #zs room matches 4 run fill 26 208 -54 26 208 -54 minecraft:podzol
execute if score #zs room matches 4 run fill 28 201 -50 29 207 -49 minecraft:stone
execute if score #zs room matches 4 run fill 28 208 -50 29 208 -49 minecraft:podzol
execute if score #zs room matches 4 positioned 38 201 -55 run function rlk:room/prop/f_log_z
execute if score #zs room matches 4 positioned 6 201 -50 run function rlk:room/prop/f_rock_b
execute if score #zs room matches 4 positioned 21 201 -43 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 4 positioned 14 201 -44 run function rlk:room/prop/f_moss
execute if score #zs room matches 4 positioned 31 201 -59 run function rlk:room/prop/f_grass
execute if score #zs room matches 4 positioned 25 201 -50 run function rlk:room/prop/f_grass
execute if score #zs room matches 4 positioned 11 204 -56 run function rlk:room/prop/f_grass
execute if score #zs room matches 4 positioned 17 201 -46 run function rlk:room/prop/f_moss
execute if score #zs room matches 4 positioned 15 201 -42 run function rlk:room/prop/f_moss
execute if score #zs room matches 4 positioned 10 203 -52 run function rlk:room/prop/f_petal
execute if score #zs room matches 4 positioned 35 201 -42 run function rlk:room/prop/f_petal
execute if score #zs room matches 4 positioned 19 201 -54 run function rlk:room/prop/f_petal
execute if score #zs room matches 4 positioned 13 203 -50 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 34 201 -53 run function rlk:room/prop/f_tree_a
execute if score #zs room matches 5 positioned 6 201 -45 run function rlk:room/prop/f_tree_a
execute if score #zs room matches 5 positioned 33 201 -53 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 33 201 -53 run function rlk:room/prop/f_petal
return 5
