# 구역 건설 (first11_3, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 20 20 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 20 39 209 20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 39 39 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 21 39 208 38 minecraft:air
execute if score #zs room matches 1 run fill 21 209 21 39 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 40 200 20 59 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill 59 201 20 59 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 40 201 20 58 209 20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 40 201 21 58 208 39 minecraft:air
execute if score #zs room matches 3 run fill 40 209 21 58 209 39 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 40 59 200 59 minecraft:podzol
execute if score #zs room matches 3 run fill 40 201 40 40 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 59 201 40 59 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 41 201 59 58 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 41 201 40 58 208 58 minecraft:air
execute if score #zs room matches 4 run fill 41 209 40 58 209 58 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 48 200 45 52 200 46 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 29 200 32 30 200 34 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 54 200 28 55 200 30 minecraft:moss_block
execute if score #zs room matches 4 run fill 44 200 53 45 200 56 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 20 204 36 20 205 38 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 201 21 20 201 23 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 20 207 36 20 208 39 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 20 202 28 20 205 31 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 203 32 20 203 36 minecraft:cobblestone
execute if score #zs room matches 4 run fill 30 201 20 30 210 20 minecraft:oak_log
execute if score #zs room matches 4 run fill 30 201 20 34 203 20 minecraft:cobblestone
execute if score #zs room matches 4 run fill 35 201 20 37 203 20 minecraft:stone
execute if score #zs room matches 4 run fill 32 207 39 32 210 39 minecraft:moss_block
execute if score #zs room matches 4 run fill 30 206 39 34 206 39 minecraft:moss_block
execute if score #zs room matches 4 run fill 31 210 39 31 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 26 201 39 26 210 39 minecraft:oak_log
execute if score #zs room matches 4 run fill 36 204 39 38 207 39 minecraft:moss_block
execute if score #zs room matches 4 run fill 59 209 35 59 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 59 201 31 59 210 31 minecraft:oak_log
execute if score #zs room matches 4 run fill 59 201 20 59 201 22 minecraft:cobblestone
execute if score #zs room matches 4 run fill 59 202 29 59 204 32 minecraft:cobblestone
execute if score #zs room matches 4 run fill 59 201 33 59 201 37 minecraft:stone
execute if score #zs room matches 4 run fill 59 203 21 59 204 21 minecraft:moss_block
execute if score #zs room matches 4 run fill 50 201 20 50 210 20 minecraft:oak_log
execute if score #zs room matches 4 run fill 44 205 20 47 206 20 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 46 201 20 46 210 20 minecraft:oak_log
execute if score #zs room matches 4 run fill 53 203 20 55 205 20 minecraft:moss_block
execute if score #zs room matches 4 run fill 44 206 20 46 209 20 minecraft:stone
execute if score #zs room matches 4 run fill 40 209 44 40 210 46 minecraft:moss_block
execute if score #zs room matches 4 run fill 40 207 43 40 208 43 minecraft:stone
execute if score #zs room matches 4 run fill 40 202 53 40 205 54 minecraft:stone
execute if score #zs room matches 4 run fill 40 203 46 40 206 50 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 40 205 43 40 205 44 minecraft:stone
execute if score #zs room matches 4 run fill 40 205 54 40 205 55 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 59 201 53 59 202 56 minecraft:stone
execute if score #zs room matches 4 run fill 59 207 42 59 207 45 minecraft:moss_block
execute if score #zs room matches 4 run fill 59 203 51 59 204 53 minecraft:stone
execute if score #zs room matches 4 run fill 59 210 41 59 210 44 minecraft:stone
execute if score #zs room matches 4 run fill 59 202 51 59 205 56 minecraft:cobblestone
execute if score #zs room matches 4 run fill 45 201 59 45 210 59 minecraft:oak_log
execute if score #zs room matches 4 run fill 53 206 59 53 207 59 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 42 205 59 42 205 59 minecraft:cobblestone
execute if score #zs room matches 4 run fill 45 210 59 50 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 42 207 59 47 208 59 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 20 39 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 39 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 21 39 210 38 minecraft:air
execute if score #zs room matches 5 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 20 58 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 21 58 210 39 minecraft:air
execute if score #zs room matches 5 run fill 40 210 40 40 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 59 210 40 59 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 41 210 59 58 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 41 210 40 58 210 58 minecraft:air
execute if score #zs room matches 5 run fill 22 201 21 32 201 22 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 21 54 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 22 21 201 23 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 22 33 201 24 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 22 53 201 24 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 23 28 201 23 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 23 32 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 24 28 201 29 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 25 30 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 26 31 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill 55 201 26 58 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 27 29 201 29 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 27 41 201 28 minecraft:podzol
execute if score #zs room matches 5 run fill 58 201 27 58 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill 39 201 28 40 201 28 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 28 42 201 34 minecraft:podzol
execute if score #zs room matches 5 run fill 39 201 29 39 201 29 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 30 38 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 31 37 201 31 minecraft:podzol
execute if score #zs room matches 5 run fill 39 201 33 39 201 34 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 34 41 201 34 minecraft:podzol
execute if score #zs room matches 5 run fill 43 201 34 43 201 34 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 35 41 201 35 minecraft:podzol
execute if score #zs room matches 5 run fill 56 201 44 58 201 54 minecraft:podzol
execute if score #zs room matches 5 run fill 55 201 45 55 201 53 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 46 54 201 55 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 47 53 201 56 minecraft:podzol
execute if score #zs room matches 5 run fill 49 201 50 52 201 56 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 51 48 201 51 minecraft:podzol
execute if score #zs room matches 5 run fill 55 201 21 58 201 25 minecraft:dirt
execute if score #zs room matches 5 run fill 55 202 21 58 202 25 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 27 30 201 28 minecraft:dirt
execute if score #zs room matches 5 run fill 30 202 27 30 202 28 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 29 41 201 33 minecraft:dirt
execute if score #zs room matches 5 run fill 40 202 29 41 202 33 minecraft:podzol
execute if score #zs room matches 5 run fill 39 201 30 39 201 32 minecraft:dirt
execute if score #zs room matches 5 run fill 39 202 30 39 202 32 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 29 30 201 29 minecraft:stone
execute if score #zs room matches 5 run fill 30 202 29 30 202 29 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 28 31 202 28 minecraft:dirt
execute if score #zs room matches 5 run fill 31 203 28 31 203 28 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 27 31 202 27 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 31 203 27 31 203 27 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 29 31 202 29 minecraft:stone
execute if score #zs room matches 5 run fill 31 203 29 31 203 29 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 26 32 203 27 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 32 204 26 32 204 27 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 26 38 203 29 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 36 204 26 38 204 29 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 26 35 203 29 minecraft:stone
execute if score #zs room matches 5 run fill 33 204 26 35 204 29 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 28 32 203 29 minecraft:stone
execute if score #zs room matches 5 run fill 32 204 28 32 204 29 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 48 52 205 48 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 51 206 48 52 206 48 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 47 52 205 47 minecraft:stone
execute if score #zs room matches 5 run fill 51 206 47 52 206 47 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 21 38 207 23 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 36 208 21 38 208 23 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 24 30 207 24 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 30 208 24 30 208 24 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 24 47 207 24 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 47 208 24 47 208 24 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 23 30 207 23 minecraft:stone
execute if score #zs room matches 5 run fill 29 208 23 30 208 23 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 23 48 207 23 minecraft:stone
execute if score #zs room matches 5 run fill 47 208 23 48 208 23 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 24 29 207 24 minecraft:stone
execute if score #zs room matches 5 run fill 29 208 24 29 208 24 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 24 48 207 24 minecraft:stone
execute if score #zs room matches 5 run fill 48 208 24 48 208 24 minecraft:podzol
execute if score #zs room matches 5 positioned 49 202 53 run function rlk:room/prop/f_ruin_a
execute if score #zs room matches 5 positioned 42 201 38 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 5 positioned 47 201 39 run function rlk:room/prop/f_bush_b
execute if score #zs room matches 5 positioned 44 201 37 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 44 201 24 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 36 201 31 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 25 201 32 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 58 203 22 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 40 201 38 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 44 201 24 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned 51 201 49 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 50 201 35 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 21 201 37 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned 25 201 35 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 57 201 35 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 40 201 26 run function rlk:room/prop/f_flower
execute if score #zs room matches 6 positioned 43 201 44 run function rlk:room/prop/f_tree_a
execute if score #zs room matches 6 positioned 41 201 45 run function rlk:room/prop/f_flower
return 6
