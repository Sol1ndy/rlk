# 구역 건설 (normal27_3, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -60 19 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -60 0 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -60 19 209 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -41 19 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -59 19 208 -42 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -59 19 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -60 39 200 -41 minecraft:podzol
execute if score #zs room matches 2 run fill 39 201 -60 39 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 20 201 -60 38 209 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 20 201 -41 38 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 20 201 -59 38 208 -42 minecraft:air
execute if score #zs room matches 3 run fill 20 209 -59 38 209 -42 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 32 200 -59 34 200 -56 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill 33 200 -55 37 200 -52 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 15 200 -57 17 200 -56 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 17 200 -55 21 200 -54 minecraft:moss_block
execute if score #zs room matches 3 run fill 19 200 -57 23 200 -56 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill 26 200 -59 29 200 -56 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 0 201 -59 0 210 -59 minecraft:oak_log
execute if score #zs room matches 3 run fill 0 208 -49 0 210 -48 minecraft:cobblestone
execute if score #zs room matches 3 run fill 0 201 -53 0 203 -48 minecraft:moss_block
execute if score #zs room matches 3 run fill 0 201 -60 0 210 -60 minecraft:oak_log
execute if score #zs room matches 3 run fill 6 203 -60 10 206 -60 minecraft:moss_block
execute if score #zs room matches 3 run fill 11 201 -60 11 210 -60 minecraft:oak_log
execute if score #zs room matches 3 run fill 2 204 -60 4 207 -60 minecraft:moss_block
execute if score #zs room matches 3 run fill 1 205 -60 2 205 -60 minecraft:cobblestone
execute if score #zs room matches 3 run fill 2 201 -41 6 203 -41 minecraft:moss_block
execute if score #zs room matches 3 run fill 9 207 -41 13 208 -41 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill 11 205 -41 14 208 -41 minecraft:cobblestone
execute if score #zs room matches 3 run fill 13 201 -41 13 210 -41 minecraft:oak_log
execute if score #zs room matches 3 run fill 1 201 -41 3 201 -41 minecraft:cobblestone
execute if score #zs room matches 3 run fill 19 201 -41 19 210 -41 minecraft:oak_log
execute if score #zs room matches 3 run fill 39 201 -49 39 210 -49 minecraft:oak_log
execute if score #zs room matches 3 run fill 39 209 -48 39 210 -48 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 39 201 -57 39 202 -56 minecraft:cobblestone
execute if score #zs room matches 3 run fill 39 210 -52 39 210 -48 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 39 210 -44 39 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 38 210 -60 38 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 20 209 -60 25 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 20 203 -60 25 203 -60 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill 21 201 -60 21 204 -60 minecraft:stone
execute if score #zs room matches 3 run fill 32 201 -41 32 210 -41 minecraft:oak_log
execute if score #zs room matches 3 run fill 32 201 -41 32 210 -41 minecraft:oak_log
execute if score #zs room matches 3 run fill 33 204 -41 38 205 -41 minecraft:moss_block
execute if score #zs room matches 3 run fill 26 209 -41 26 210 -41 minecraft:cobblestone
execute if score #zs room matches 3 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 -60 19 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 -41 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 -59 19 210 -42 minecraft:air
execute if score #zs room matches 3 run fill 39 210 -60 39 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 20 210 -60 38 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 20 210 -41 38 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 20 210 -59 38 210 -42 minecraft:air
execute if score #zs room matches 3 run fill 35 201 -49 35 201 -48 minecraft:podzol
execute if score #zs room matches 3 run fill 32 201 -48 34 201 -48 minecraft:podzol
execute if score #zs room matches 3 run fill 36 201 -48 38 201 -48 minecraft:podzol
execute if score #zs room matches 3 run fill 31 201 -47 32 201 -47 minecraft:podzol
execute if score #zs room matches 3 run fill 38 201 -47 38 201 -47 minecraft:podzol
execute if score #zs room matches 3 run fill 30 201 -46 31 201 -46 minecraft:podzol
execute if score #zs room matches 3 run fill 16 201 -45 23 201 -42 minecraft:podzol
execute if score #zs room matches 3 run fill 29 201 -45 30 201 -45 minecraft:podzol
execute if score #zs room matches 3 run fill 29 201 -44 29 201 -42 minecraft:podzol
execute if score #zs room matches 3 run fill 28 201 -42 28 201 -42 minecraft:podzol
execute if score #zs room matches 3 run fill 33 201 -47 37 201 -46 minecraft:dirt
execute if score #zs room matches 3 run fill 33 202 -47 37 202 -46 minecraft:podzol
execute if score #zs room matches 3 run fill 32 201 -46 32 201 -45 minecraft:dirt
execute if score #zs room matches 3 run fill 32 202 -46 32 202 -45 minecraft:podzol
execute if score #zs room matches 3 run fill 38 201 -46 38 201 -45 minecraft:dirt
execute if score #zs room matches 3 run fill 38 202 -46 38 202 -45 minecraft:podzol
execute if score #zs room matches 3 run fill 31 201 -45 31 201 -42 minecraft:dirt
execute if score #zs room matches 3 run fill 31 202 -45 31 202 -42 minecraft:podzol
execute if score #zs room matches 3 run fill 30 201 -44 30 201 -42 minecraft:dirt
execute if score #zs room matches 3 run fill 30 202 -44 30 202 -42 minecraft:podzol
execute if score #zs room matches 3 run fill 33 201 -45 37 202 -42 minecraft:dirt
execute if score #zs room matches 3 run fill 33 203 -45 37 203 -42 minecraft:podzol
execute if score #zs room matches 3 run fill 32 201 -44 32 202 -42 minecraft:dirt
execute if score #zs room matches 4 run fill 32 203 -44 32 203 -42 minecraft:podzol
execute if score #zs room matches 4 run fill 38 201 -44 38 202 -42 minecraft:dirt
execute if score #zs room matches 4 run fill 38 203 -44 38 203 -42 minecraft:podzol
execute if score #zs room matches 4 run fill 19 201 -59 20 205 -59 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 19 206 -59 20 206 -59 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 -59 21 205 -59 minecraft:stone
execute if score #zs room matches 4 run fill 21 206 -59 21 206 -59 minecraft:podzol
execute if score #zs room matches 4 run fill 29 201 -48 30 206 -47 minecraft:stone
execute if score #zs room matches 4 run fill 29 207 -48 30 207 -47 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 -42 27 206 -42 minecraft:stone
execute if score #zs room matches 4 run fill 25 207 -42 27 207 -42 minecraft:podzol
execute if score #zs room matches 4 run fill 0 186 -60 8 199 -53 minecraft:stone
execute if score #zs room matches 4 run fill 11 186 -60 15 199 -48 minecraft:stone
execute if score #zs room matches 5 run fill 1 186 -59 7 186 -54 minecraft:moss_block
execute if score #zs room matches 5 run fill 1 187 -59 7 188 -54 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 1 189 -59 7 201 -54 minecraft:air
execute if score #zs room matches 6 run fill 12 186 -59 14 186 -49 minecraft:moss_block
execute if score #zs room matches 6 run fill 12 187 -59 14 188 -49 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 6 run fill 12 189 -59 14 201 -49 minecraft:air
execute if score #zs room matches 6 positioned 28 201 -51 run function rlk:room/prop/f_stump
execute if score #zs room matches 6 positioned 36 201 -54 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 6 positioned 8 201 -52 run function rlk:room/prop/f_log_x
execute if score #zs room matches 6 positioned 23 201 -56 run function rlk:room/prop/f_rock_b
execute if score #zs room matches 6 positioned 5 201 -47 run function rlk:room/prop/f_stump
execute if score #zs room matches 6 positioned 15 201 -52 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 6 positioned 38 201 -54 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned 33 201 -51 run function rlk:room/prop/f_flower
execute if score #zs room matches 6 positioned 17 201 -57 run function rlk:room/prop/f_petal
execute if score #zs room matches 6 positioned 6 201 -54 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned 16 201 -55 run function rlk:room/prop/f_flower
execute if score #zs room matches 6 positioned 4 201 -51 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned 6 201 -54 run function rlk:room/prop/f_moss
execute if score #zs room matches 6 positioned 38 201 -50 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned 30 203 -43 run function rlk:room/prop/f_flower
execute if score #zs room matches 6 positioned 27 201 -57 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned 13 201 -48 run function rlk:room/prop/f_flower
execute if score #zs room matches 6 positioned 24 201 -42 run function rlk:room/prop/f_moss
execute if score #zs room matches 6 positioned 1 201 -51 run function rlk:room/prop/f_grass
return 7
