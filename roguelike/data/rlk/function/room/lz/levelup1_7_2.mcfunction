# 구역 건설 (levelup1_7, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 0 59 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 0 40 214 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 59 201 0 59 214 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 41 201 0 58 214 0 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 41 201 1 58 213 19 minecraft:air
execute if score #zs room matches 2 run fill 41 214 1 58 214 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 40 200 20 59 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill 40 201 20 40 214 39 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 59 201 20 59 214 39 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 41 201 39 58 214 39 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 41 201 20 58 213 38 minecraft:air
execute if score #zs room matches 3 run fill 41 214 20 58 214 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 49 205 31 50 205 34 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill 46 205 28 50 205 30 minecraft:moss_block
execute if score #zs room matches 3 run fill 42 205 12 43 205 13 minecraft:moss_block
execute if score #zs room matches 3 run fill 45 205 12 49 205 15 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill 43 205 36 44 205 38 minecraft:moss_block
execute if score #zs room matches 4 run fill 40 201 10 40 204 14 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 40 215 13 40 215 17 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 40 215 1 40 215 4 minecraft:stone
execute if score #zs room matches 4 run fill 59 201 8 59 215 8 minecraft:oak_log
execute if score #zs room matches 4 run fill 59 214 6 59 214 8 minecraft:moss_block
execute if score #zs room matches 4 run fill 59 214 8 59 215 10 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 59 206 7 59 207 11 minecraft:cobblestone
execute if score #zs room matches 4 run fill 59 202 14 59 205 18 minecraft:cobblestone
execute if score #zs room matches 4 run fill 51 215 0 54 215 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 48 201 0 50 203 0 minecraft:stone
execute if score #zs room matches 4 run fill 45 208 0 48 208 0 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 34 40 215 34 minecraft:oak_log
execute if score #zs room matches 4 run fill 40 205 31 40 208 31 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 40 212 32 40 214 36 minecraft:cobblestone
execute if score #zs room matches 4 run fill 59 214 34 59 214 36 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 59 204 20 59 206 24 minecraft:cobblestone
execute if score #zs room matches 4 run fill 59 213 22 59 213 25 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 59 201 26 59 215 26 minecraft:oak_log
execute if score #zs room matches 4 run fill 57 209 39 58 209 39 minecraft:moss_block
execute if score #zs room matches 4 run fill 45 201 39 45 215 39 minecraft:oak_log
execute if score #zs room matches 4 run fill 48 210 39 52 210 39 minecraft:moss_block
execute if score #zs room matches 4 run fill 40 215 0 40 215 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 59 215 0 59 215 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 215 0 58 215 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 215 1 58 215 19 minecraft:air
execute if score #zs room matches 4 run fill 40 215 20 40 215 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 59 215 20 59 215 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 215 39 58 215 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 215 20 58 215 38 minecraft:air
execute if score #zs room matches 4 run fill 41 201 1 41 204 2 minecraft:dirt
execute if score #zs room matches 4 run fill 41 205 1 41 205 2 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 1 58 204 9 minecraft:dirt
execute if score #zs room matches 4 run fill 50 205 1 58 205 9 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 8 41 204 38 minecraft:dirt
execute if score #zs room matches 4 run fill 41 205 8 41 205 38 minecraft:podzol
execute if score #zs room matches 4 run fill 49 201 8 49 204 38 minecraft:dirt
execute if score #zs room matches 4 run fill 49 205 8 49 205 38 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 9 42 204 38 minecraft:dirt
execute if score #zs room matches 5 run fill 42 205 9 42 205 38 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 9 48 204 38 minecraft:dirt
execute if score #zs room matches 5 run fill 48 205 9 48 205 38 minecraft:podzol
execute if score #zs room matches 5 run fill 43 201 10 47 204 38 minecraft:dirt
execute if score #zs room matches 5 run fill 43 205 10 47 205 38 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 10 57 204 11 minecraft:dirt
execute if score #zs room matches 5 run fill 50 205 10 57 205 11 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 12 53 204 12 minecraft:dirt
execute if score #zs room matches 6 run fill 50 205 12 53 205 12 minecraft:podzol
execute if score #zs room matches 6 run fill 56 201 12 57 204 24 minecraft:dirt
execute if score #zs room matches 6 run fill 56 205 12 57 205 24 minecraft:podzol
execute if score #zs room matches 6 run fill 50 201 13 52 204 26 minecraft:dirt
execute if score #zs room matches 6 run fill 50 205 13 52 205 26 minecraft:podzol
execute if score #zs room matches 6 run fill 55 201 14 55 204 25 minecraft:dirt
execute if score #zs room matches 6 run fill 55 205 14 55 205 25 minecraft:podzol
execute if score #zs room matches 6 run fill 53 201 15 54 204 26 minecraft:dirt
execute if score #zs room matches 6 run fill 53 205 15 54 205 26 minecraft:podzol
execute if score #zs room matches 6 run fill 58 201 15 58 204 24 minecraft:dirt
execute if score #zs room matches 6 run fill 58 205 15 58 205 24 minecraft:podzol
execute if score #zs room matches 6 run fill 50 201 27 51 204 38 minecraft:dirt
execute if score #zs room matches 6 run fill 50 205 27 51 205 38 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 29 52 204 38 minecraft:dirt
execute if score #zs room matches 6 run fill 52 205 29 52 205 38 minecraft:podzol
execute if score #zs room matches 6 run fill 53 201 32 53 204 38 minecraft:dirt
execute if score #zs room matches 6 run fill 53 205 32 53 205 38 minecraft:podzol
execute if score #zs room matches 6 run fill 54 201 34 54 204 38 minecraft:dirt
execute if score #zs room matches 6 run fill 54 205 34 54 205 38 minecraft:podzol
execute if score #zs room matches 6 run fill 55 201 35 55 204 38 minecraft:dirt
execute if score #zs room matches 6 run fill 55 205 35 55 205 38 minecraft:podzol
execute if score #zs room matches 6 run fill 56 201 36 58 204 38 minecraft:dirt
execute if score #zs room matches 6 run fill 56 205 36 58 205 38 minecraft:podzol
execute if score #zs room matches 6 run fill 42 201 1 42 205 2 minecraft:dirt
execute if score #zs room matches 6 run fill 42 206 1 42 206 2 minecraft:podzol
execute if score #zs room matches 6 run fill 49 201 1 49 205 7 minecraft:dirt
execute if score #zs room matches 6 run fill 49 206 1 49 206 7 minecraft:podzol
execute if score #zs room matches 6 run fill 41 201 3 41 205 7 minecraft:dirt
execute if score #zs room matches 6 run fill 41 206 3 41 206 7 minecraft:podzol
execute if score #zs room matches 6 run fill 42 201 8 42 205 8 minecraft:dirt
execute if score #zs room matches 6 run fill 42 206 8 42 206 8 minecraft:podzol
execute if score #zs room matches 6 run fill 48 201 8 48 205 8 minecraft:dirt
execute if score #zs room matches 6 run fill 48 206 8 48 206 8 minecraft:podzol
execute if score #zs room matches 6 run fill 43 201 9 44 205 9 minecraft:dirt
execute if score #zs room matches 6 run fill 43 206 9 44 206 9 minecraft:podzol
execute if score #zs room matches 6 run fill 47 201 9 47 205 9 minecraft:dirt
execute if score #zs room matches 6 run fill 47 206 9 47 206 9 minecraft:podzol
execute if score #zs room matches 6 run fill 56 201 25 58 205 25 minecraft:dirt
execute if score #zs room matches 6 run fill 56 206 25 58 206 25 minecraft:podzol
execute if score #zs room matches 6 run fill 55 201 26 56 205 34 minecraft:dirt
execute if score #zs room matches 7 run fill 55 206 26 56 206 34 minecraft:podzol
execute if score #zs room matches 7 run fill 54 201 27 54 205 33 minecraft:dirt
execute if score #zs room matches 7 run fill 54 206 27 54 206 33 minecraft:podzol
execute if score #zs room matches 7 run fill 53 201 29 53 205 31 minecraft:dirt
execute if score #zs room matches 7 run fill 53 206 29 53 206 31 minecraft:podzol
execute if score #zs room matches 7 run fill 57 201 30 58 205 35 minecraft:dirt
execute if score #zs room matches 7 run fill 57 206 30 58 206 35 minecraft:podzol
execute if score #zs room matches 7 run fill 56 201 35 56 205 35 minecraft:dirt
execute if score #zs room matches 7 run fill 56 206 35 56 206 35 minecraft:podzol
execute if score #zs room matches 7 run fill 43 201 1 48 206 2 minecraft:dirt
execute if score #zs room matches 7 run fill 43 207 1 48 207 2 minecraft:podzol
execute if score #zs room matches 7 run fill 42 201 3 43 206 3 minecraft:dirt
execute if score #zs room matches 7 run fill 42 207 3 43 207 3 minecraft:podzol
execute if score #zs room matches 7 run fill 47 201 3 48 206 3 minecraft:dirt
execute if score #zs room matches 7 run fill 47 207 3 48 207 3 minecraft:podzol
execute if score #zs room matches 7 run fill 42 201 4 42 206 7 minecraft:dirt
execute if score #zs room matches 7 run fill 42 207 4 42 207 7 minecraft:podzol
execute if score #zs room matches 7 run fill 48 201 4 48 206 7 minecraft:dirt
execute if score #zs room matches 7 run fill 48 207 4 48 207 7 minecraft:podzol
execute if score #zs room matches 7 run fill 43 201 7 43 206 8 minecraft:dirt
execute if score #zs room matches 7 run fill 43 207 7 43 207 8 minecraft:podzol
execute if score #zs room matches 7 run fill 47 201 7 47 206 8 minecraft:dirt
execute if score #zs room matches 7 run fill 47 207 7 47 207 8 minecraft:podzol
execute if score #zs room matches 7 run fill 44 201 8 44 206 8 minecraft:dirt
execute if score #zs room matches 7 run fill 44 207 8 44 207 8 minecraft:podzol
execute if score #zs room matches 7 run fill 44 201 3 46 207 7 minecraft:dirt
execute if score #zs room matches 7 run fill 44 208 3 46 208 7 minecraft:podzol
execute if score #zs room matches 7 run fill 43 201 4 43 207 6 minecraft:dirt
execute if score #zs room matches 7 run fill 43 208 4 43 208 6 minecraft:podzol
execute if score #zs room matches 7 run fill 47 201 4 47 207 6 minecraft:dirt
execute if score #zs room matches 7 run fill 47 208 4 47 208 6 minecraft:podzol
execute if score #zs room matches 7 run fill 57 201 26 58 211 29 minecraft:stone
execute if score #zs room matches 7 run fill 57 212 26 58 212 29 minecraft:podzol
execute if score #zs room matches 7 run fill 54 201 12 55 212 13 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill 54 213 12 55 213 13 minecraft:podzol
execute if score #zs room matches 7 run fill 45 201 8 46 212 9 minecraft:stone
execute if score #zs room matches 7 run fill 45 213 8 46 213 9 minecraft:podzol
execute if score #zs room matches 7 run fill 58 201 10 58 212 14 minecraft:stone
execute if score #zs room matches 7 run fill 58 213 10 58 213 14 minecraft:podzol
execute if score #zs room matches 7 run fill 53 201 13 53 212 14 minecraft:stone
execute if score #zs room matches 7 run fill 53 213 13 53 213 14 minecraft:podzol
execute if score #zs room matches 7 run fill 54 201 14 54 212 14 minecraft:stone
execute if score #zs room matches 7 run fill 54 213 14 54 213 14 minecraft:podzol
execute if score #zs room matches 7 run fill 52 201 27 53 212 28 minecraft:stone
execute if score #zs room matches 7 run fill 52 213 27 53 213 28 minecraft:podzol
execute if score #zs room matches 7 positioned 44 209 5 run function rlk:room/prop/f_log_x
execute if score #zs room matches 7 positioned 51 206 7 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 7 positioned 44 208 1 run function rlk:room/prop/f_petal
execute if score #zs room matches 7 positioned 54 207 28 run function rlk:room/prop/f_flower
execute if score #zs room matches 7 positioned 51 206 13 run function rlk:room/prop/f_petal
execute if score #zs room matches 7 positioned 53 206 11 run function rlk:room/prop/f_grass
execute if score #zs room matches 7 positioned 58 206 21 run function rlk:room/prop/f_flower
execute if score #zs room matches 7 positioned 47 208 2 run function rlk:room/prop/f_flower
execute if score #zs room matches 7 positioned 42 206 24 run function rlk:room/prop/f_grass
execute if score #zs room matches 7 positioned 58 207 34 run function rlk:room/prop/f_flower
execute if score #zs room matches 7 positioned 46 206 23 run function rlk:room/prop/f_grass
execute if score #zs room matches 7 positioned 48 206 27 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned 44 206 14 run function rlk:room/prop/f_tree_a
execute if score #zs room matches 8 positioned 41 206 14 run function rlk:room/prop/f_grass
return 8
