# 구역 건설 (levelup0_7, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 19 201 20 19 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 20 18 209 20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 21 18 208 39 minecraft:air
execute if score #zs room matches 1 run fill 1 209 21 18 209 39 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 40 19 200 59 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 40 0 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 59 19 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 40 19 208 58 minecraft:air
execute if score #zs room matches 3 run fill 1 209 40 19 209 58 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 40 39 200 59 minecraft:podzol
execute if score #zs room matches 3 run fill 39 201 40 39 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 20 201 40 38 209 40 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 20 201 59 38 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 20 201 41 38 208 58 minecraft:air
execute if score #zs room matches 4 run fill 20 209 41 38 209 58 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 16 200 38 17 200 39 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 6 200 49 10 200 52 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 8 200 50 9 200 51 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 35 200 46 38 200 49 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 4 200 42 6 200 45 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 22 200 45 25 200 48 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 0 205 29 0 206 33 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 206 28 0 208 30 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 203 37 0 205 37 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 0 209 35 0 210 37 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 201 26 19 210 26 minecraft:oak_log
execute if score #zs room matches 4 run fill 19 203 26 19 206 29 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 209 21 19 209 21 minecraft:stone
execute if score #zs room matches 4 run fill 19 204 36 19 205 39 minecraft:stone
execute if score #zs room matches 4 run fill 3 205 20 7 206 20 minecraft:stone
execute if score #zs room matches 4 run fill 8 210 20 9 210 20 minecraft:moss_block
execute if score #zs room matches 4 run fill 9 209 20 12 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 208 46 0 209 47 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 206 54 0 208 58 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 207 44 0 208 46 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 0 210 45 0 210 50 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 209 48 0 210 50 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 2 201 59 2 210 59 minecraft:oak_log
execute if score #zs room matches 4 run fill 5 206 59 8 207 59 minecraft:stone
execute if score #zs room matches 4 run fill 10 210 59 12 210 59 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 2 210 59 4 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 201 45 39 210 45 minecraft:oak_log
execute if score #zs room matches 4 run fill 39 202 41 39 205 43 minecraft:stone
execute if score #zs room matches 4 run fill 39 209 48 39 210 52 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 39 210 42 39 210 43 minecraft:cobblestone
execute if score #zs room matches 4 run fill 39 202 42 39 202 45 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 39 210 52 39 210 53 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 27 209 40 32 210 40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 28 210 40 28 210 40 minecraft:moss_block
execute if score #zs room matches 4 run fill 35 201 40 38 201 40 minecraft:stone
execute if score #zs room matches 4 run fill 27 210 40 28 210 40 minecraft:moss_block
execute if score #zs room matches 4 run fill 23 208 59 25 210 59 minecraft:cobblestone
execute if score #zs room matches 4 run fill 30 202 59 31 202 59 minecraft:moss_block
execute if score #zs room matches 4 run fill 25 210 59 29 210 59 minecraft:stone
execute if score #zs room matches 4 run fill 29 205 59 34 205 59 minecraft:stone
execute if score #zs room matches 5 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 20 18 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 21 18 210 39 minecraft:air
execute if score #zs room matches 5 run fill 0 210 40 0 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 59 19 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 40 19 210 58 minecraft:air
execute if score #zs room matches 5 run fill 39 210 40 39 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 40 38 210 40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 59 38 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 41 38 210 58 minecraft:air
execute if score #zs room matches 5 run fill 13 201 21 14 201 23 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 23 18 201 23 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 36 12 201 36 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 37 8 201 38 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 37 13 201 37 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 38 13 201 41 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 39 7 201 41 minecraft:podzol
execute if score #zs room matches 5 run fill 14 201 40 18 201 45 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 41 8 201 41 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 41 12 201 41 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 41 19 201 47 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 41 34 201 41 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 42 11 201 42 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 42 20 201 46 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 42 34 201 42 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 43 26 201 47 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 43 34 201 47 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 44 13 201 45 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 44 25 201 44 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 44 35 201 44 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 46 18 201 46 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 46 27 201 48 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 46 33 201 48 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 47 18 201 48 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 47 28 201 48 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 47 32 201 47 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 48 29 201 48 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 49 30 201 49 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 50 2 201 51 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 52 2 201 53 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 54 5 201 54 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 55 6 201 58 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 58 4 201 58 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 21 18 201 22 minecraft:dirt
execute if score #zs room matches 5 run fill 15 202 21 18 202 22 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 37 11 201 41 minecraft:dirt
execute if score #zs room matches 5 run fill 9 202 37 11 202 41 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 38 12 201 40 minecraft:dirt
execute if score #zs room matches 5 run fill 12 202 38 12 202 40 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 39 8 201 40 minecraft:dirt
execute if score #zs room matches 5 run fill 8 202 39 8 202 40 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 41 31 201 46 minecraft:dirt
execute if score #zs room matches 5 run fill 29 202 41 31 202 46 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 42 32 201 46 minecraft:dirt
execute if score #zs room matches 5 run fill 32 202 42 32 202 46 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 43 28 201 45 minecraft:dirt
execute if score #zs room matches 5 run fill 27 202 43 28 202 45 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 43 33 201 45 minecraft:dirt
execute if score #zs room matches 5 run fill 33 202 43 33 202 45 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 46 28 201 46 minecraft:dirt
execute if score #zs room matches 5 run fill 28 202 46 28 202 46 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 47 30 201 47 minecraft:dirt
execute if score #zs room matches 5 run fill 29 202 47 30 202 47 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 52 1 201 58 minecraft:dirt
execute if score #zs room matches 5 run fill 1 202 52 1 202 58 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 54 2 201 58 minecraft:dirt
execute if score #zs room matches 5 run fill 2 202 54 2 202 58 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 55 4 201 57 minecraft:dirt
execute if score #zs room matches 5 run fill 3 202 55 4 202 57 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 58 3 201 58 minecraft:dirt
execute if score #zs room matches 5 run fill 3 202 58 3 202 58 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 24 6 205 24 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 6 206 24 6 206 24 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 23 5 205 25 minecraft:stone
execute if score #zs room matches 5 run fill 5 206 23 5 206 25 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 24 4 205 24 minecraft:stone
execute if score #zs room matches 5 run fill 4 206 24 4 206 24 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 22 1 206 25 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 1 207 22 1 207 25 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 21 1 206 21 minecraft:stone
execute if score #zs room matches 5 run fill 1 207 21 1 207 21 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 26 1 206 26 minecraft:stone
execute if score #zs room matches 5 run fill 1 207 26 1 207 26 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 42 8 206 43 minecraft:stone
execute if score #zs room matches 5 run fill 7 207 42 8 207 43 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 42 26 207 42 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 25 208 42 26 208 42 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 48 32 207 48 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 30 208 48 32 208 48 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 49 31 207 49 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 31 208 49 31 208 49 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 41 28 207 41 minecraft:stone
execute if score #zs room matches 5 run fill 25 208 41 28 208 41 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 42 13 207 43 minecraft:stone
execute if score #zs room matches 5 run fill 12 208 42 13 208 43 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 42 28 207 42 minecraft:stone
execute if score #zs room matches 5 run fill 27 208 42 28 208 42 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 47 31 207 47 minecraft:stone
execute if score #zs room matches 5 run fill 31 208 47 31 208 47 minecraft:podzol
execute if score #zs room matches 5 positioned 9 201 30 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 5 positioned 18 202 23 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 5 positioned 23 201 55 run function rlk:room/prop/f_stump
execute if score #zs room matches 5 positioned 3 201 34 run function rlk:room/prop/f_rock_b
execute if score #zs room matches 5 positioned 6 201 23 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 13 201 52 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned 2 201 43 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 15 201 48 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 10 201 24 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 26 201 57 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned 38 201 48 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned 6 201 29 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 26 202 43 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 2 201 44 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 26 201 49 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 20 202 44 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 34 202 42 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 23 201 42 run function rlk:room/prop/f_flower
return 6
