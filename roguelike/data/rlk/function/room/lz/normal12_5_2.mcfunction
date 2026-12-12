# 구역 건설 (normal12_5, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 20 -41 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 20 -60 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 20 -41 209 20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 39 -41 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 21 -41 208 38 minecraft:air
execute if score #zs room matches 1 run fill -59 209 21 -41 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 20 -21 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 20 -21 209 20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -40 201 39 -21 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -40 201 21 -21 208 38 minecraft:air
execute if score #zs room matches 2 run fill -40 209 21 -21 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 20 -1 200 39 minecraft:podzol
execute if score #zs room matches 3 run fill -1 201 20 -1 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -20 201 20 -2 209 20 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -20 201 39 -2 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -20 201 21 -2 208 38 minecraft:air
execute if score #zs room matches 4 run fill -20 209 21 -2 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -39 200 22 -36 200 24 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -13 200 31 -11 200 33 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -6 200 21 -2 200 23 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -45 200 24 -43 200 26 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -42 200 26 -40 200 27 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -60 206 37 -60 206 37 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 206 21 -60 208 21 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -60 209 32 -60 210 33 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -58 210 20 -56 210 20 minecraft:moss_block
execute if score #zs room matches 4 run fill -59 201 20 -58 202 20 minecraft:cobblestone
execute if score #zs room matches 4 run fill -59 201 20 -59 210 20 minecraft:oak_log
execute if score #zs room matches 4 run fill -50 201 20 -49 204 20 minecraft:moss_block
execute if score #zs room matches 4 run fill -56 201 39 -56 210 39 minecraft:oak_log
execute if score #zs room matches 4 run fill -48 201 39 -48 210 39 minecraft:oak_log
execute if score #zs room matches 4 run fill -54 203 39 -51 203 39 minecraft:stone
execute if score #zs room matches 4 run fill -31 205 20 -29 208 20 minecraft:moss_block
execute if score #zs room matches 4 run fill -39 201 20 -39 201 20 minecraft:moss_block
execute if score #zs room matches 4 run fill -40 209 20 -37 210 20 minecraft:moss_block
execute if score #zs room matches 4 run fill -36 205 20 -36 205 20 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -29 201 39 -29 210 39 minecraft:oak_log
execute if score #zs room matches 4 run fill -35 203 39 -34 203 39 minecraft:stone
execute if score #zs room matches 4 run fill -25 210 39 -22 210 39 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -1 201 34 -1 204 34 minecraft:stone
execute if score #zs room matches 4 run fill -1 209 33 -1 210 37 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 209 28 -1 210 32 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 209 29 -1 210 31 minecraft:cobblestone
execute if score #zs room matches 4 run fill -18 208 20 -16 210 20 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -4 207 20 -4 209 20 minecraft:stone
execute if score #zs room matches 4 run fill -4 201 20 -1 203 20 minecraft:cobblestone
execute if score #zs room matches 4 run fill -12 208 20 -8 210 20 minecraft:stone
execute if score #zs room matches 4 run fill -17 204 39 -13 205 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill -18 204 39 -13 206 39 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 210 20 -60 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 20 -41 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 39 -41 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 21 -41 210 38 minecraft:air
execute if score #zs room matches 4 run fill -40 210 20 -21 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 39 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 21 -21 210 38 minecraft:air
execute if score #zs room matches 4 run fill -1 210 20 -1 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 20 -2 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 39 -2 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 21 -2 210 38 minecraft:air
execute if score #zs room matches 4 run fill -24 201 21 -24 201 26 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 21 -17 201 21 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 21 -13 201 21 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 22 -12 201 23 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 24 -57 201 24 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 24 -12 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 25 -57 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 25 -23 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 25 -13 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 26 -52 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 26 -25 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 26 -22 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 27 -51 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill -21 201 27 -17 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 27 -14 201 28 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 28 -51 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 28 -16 201 28 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 32 -23 201 32 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 33 -52 201 34 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 33 -25 201 34 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 33 -21 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill -53 201 34 -53 201 35 minecraft:podzol
execute if score #zs room matches 5 run fill -21 201 34 -20 201 34 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 35 -54 201 36 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 35 -26 201 35 minecraft:podzol
execute if score #zs room matches 5 run fill -20 201 35 -20 201 35 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 36 -55 201 36 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 36 -29 201 38 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 36 -19 201 38 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 21 -22 201 21 minecraft:dirt
execute if score #zs room matches 5 run fill -23 202 21 -22 202 21 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 21 -18 201 21 minecraft:dirt
execute if score #zs room matches 5 run fill -18 202 21 -18 202 21 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 21 -16 201 27 minecraft:dirt
execute if score #zs room matches 5 run fill -16 202 21 -16 202 27 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 22 -23 201 24 minecraft:dirt
execute if score #zs room matches 5 run fill -23 202 22 -23 202 24 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 22 -17 201 26 minecraft:dirt
execute if score #zs room matches 5 run fill -17 202 22 -17 202 26 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 22 -14 201 26 minecraft:dirt
execute if score #zs room matches 5 run fill -15 202 22 -14 202 26 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 24 -13 201 24 minecraft:dirt
execute if score #zs room matches 5 run fill -13 202 24 -13 202 24 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 25 -58 201 26 minecraft:dirt
execute if score #zs room matches 5 run fill -59 202 25 -58 202 26 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 25 -22 201 25 minecraft:dirt
execute if score #zs room matches 5 run fill -22 202 25 -22 202 25 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 25 -18 201 26 minecraft:dirt
execute if score #zs room matches 5 run fill -18 202 25 -18 202 26 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 26 -57 201 26 minecraft:dirt
execute if score #zs room matches 5 run fill -57 202 26 -57 202 26 minecraft:podzol
execute if score #zs room matches 5 run fill -21 201 26 -19 201 26 minecraft:dirt
execute if score #zs room matches 5 run fill -21 202 26 -19 202 26 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 27 -59 201 27 minecraft:dirt
execute if score #zs room matches 5 run fill -59 202 27 -59 202 27 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 27 -53 201 27 minecraft:dirt
execute if score #zs room matches 5 run fill -56 202 27 -53 202 27 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 28 -52 201 28 minecraft:dirt
execute if score #zs room matches 5 run fill -54 202 28 -52 202 28 minecraft:podzol
execute if score #zs room matches 5 run fill -53 201 29 -52 201 32 minecraft:dirt
execute if score #zs room matches 5 run fill -53 202 29 -52 202 32 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 32 -54 201 34 minecraft:dirt
execute if score #zs room matches 5 run fill -54 202 32 -54 202 34 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 33 -59 201 35 minecraft:dirt
execute if score #zs room matches 5 run fill -59 202 33 -59 202 35 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 33 -55 201 35 minecraft:dirt
execute if score #zs room matches 5 run fill -55 202 33 -55 202 35 minecraft:podzol
execute if score #zs room matches 5 run fill -53 201 33 -53 201 33 minecraft:dirt
execute if score #zs room matches 5 run fill -53 202 33 -53 202 33 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 33 -23 201 34 minecraft:dirt
execute if score #zs room matches 5 run fill -24 202 33 -23 202 34 minecraft:podzol
execute if score #zs room matches 5 run fill -58 201 34 -56 201 35 minecraft:dirt
execute if score #zs room matches 5 run fill -58 202 34 -56 202 35 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 34 -22 201 35 minecraft:dirt
execute if score #zs room matches 5 run fill -22 202 34 -22 202 35 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 35 -25 201 35 minecraft:dirt
execute if score #zs room matches 5 run fill -25 202 35 -25 202 35 minecraft:podzol
execute if score #zs room matches 5 run fill -21 201 35 -21 201 38 minecraft:dirt
execute if score #zs room matches 5 run fill -21 202 35 -21 202 38 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 36 -26 201 36 minecraft:dirt
execute if score #zs room matches 5 run fill -28 202 36 -26 202 36 minecraft:podzol
execute if score #zs room matches 5 run fill -20 201 36 -20 201 38 minecraft:dirt
execute if score #zs room matches 5 run fill -20 202 36 -20 202 38 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 37 -27 201 38 minecraft:dirt
execute if score #zs room matches 5 run fill -28 202 37 -27 202 38 minecraft:podzol
execute if score #zs room matches 5 run fill -21 201 21 -19 202 25 minecraft:dirt
execute if score #zs room matches 5 run fill -21 203 21 -19 203 25 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 22 -22 202 24 minecraft:dirt
execute if score #zs room matches 5 run fill -22 203 22 -22 203 24 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 22 -18 202 24 minecraft:dirt
execute if score #zs room matches 5 run fill -18 203 22 -18 203 24 minecraft:podzol
execute if score #zs room matches 5 run fill -58 201 27 -57 202 33 minecraft:dirt
execute if score #zs room matches 5 run fill -58 203 27 -57 203 33 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 28 -59 202 32 minecraft:dirt
execute if score #zs room matches 5 run fill -59 203 28 -59 203 32 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 28 -55 202 32 minecraft:dirt
execute if score #zs room matches 5 run fill -56 203 28 -55 203 32 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 29 -54 202 31 minecraft:dirt
execute if score #zs room matches 5 run fill -54 203 29 -54 203 31 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 33 -56 202 33 minecraft:dirt
execute if score #zs room matches 5 run fill -56 203 33 -56 203 33 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 35 -23 202 36 minecraft:dirt
execute if score #zs room matches 5 run fill -24 203 35 -23 203 36 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 36 -25 202 38 minecraft:dirt
execute if score #zs room matches 5 run fill -25 203 36 -25 203 38 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 36 -22 202 36 minecraft:dirt
execute if score #zs room matches 5 run fill -22 203 36 -22 203 36 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 37 -26 202 38 minecraft:dirt
execute if score #zs room matches 5 run fill -26 203 37 -26 203 38 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 32 -46 205 32 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -48 206 32 -46 206 32 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 33 -47 205 33 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -48 206 33 -47 206 33 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 34 -36 205 34 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -38 206 34 -36 206 34 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 35 -37 205 35 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -37 206 35 -37 206 35 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 31 -46 205 31 minecraft:stone
execute if score #zs room matches 5 run fill -47 206 31 -46 206 31 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 33 -37 205 33 minecraft:stone
execute if score #zs room matches 5 run fill -37 206 33 -37 206 33 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 37 -22 207 38 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -24 208 37 -22 208 38 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 38 -49 207 38 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -50 208 38 -49 208 38 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 37 -48 207 37 minecraft:stone
execute if score #zs room matches 5 run fill -50 208 37 -48 208 37 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 38 -48 207 38 minecraft:stone
execute if score #zs room matches 5 run fill -48 208 38 -48 208 38 minecraft:podzol
execute if score #zs room matches 5 positioned -12 201 34 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 5 positioned -42 201 26 run function rlk:room/prop/f_log_x
execute if score #zs room matches 5 positioned -35 201 26 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 5 positioned -10 201 21 run function rlk:room/prop/f_log_x
execute if score #zs room matches 5 positioned -51 201 26 run function rlk:room/prop/f_log_x
execute if score #zs room matches 5 positioned -22 201 28 run function rlk:room/prop/f_stump
execute if score #zs room matches 5 positioned -9 201 29 run function rlk:room/prop/f_rock_b
execute if score #zs room matches 5 positioned -34 201 36 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned -4 201 31 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -35 201 31 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -47 201 35 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned -32 201 21 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -17 201 35 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned -17 201 34 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -40 201 23 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned -29 201 27 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -9 201 28 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -55 201 25 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned -56 204 32 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -41 201 32 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -54 201 25 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -53 201 36 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -13 201 28 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -34 201 23 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned -43 201 32 run function rlk:room/prop/f_tree_b
execute if score #zs room matches 6 positioned -41 201 33 run function rlk:room/prop/f_tree_a
execute if score #zs room matches 6 positioned -16 201 36 run function rlk:room/prop/f_tree_b
execute if score #zs room matches 6 positioned -44 201 23 run function rlk:room/prop/f_tree_a
execute if score #zs room matches 6 positioned -41 201 33 run function rlk:room/prop/f_flower
return 6
