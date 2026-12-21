# 구역 건설 (levelup11_5, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 40 39 200 59 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 40 20 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 40 39 209 40 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 59 39 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 41 39 208 58 minecraft:air
execute if score #zs room matches 1 run fill 21 209 41 39 209 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 40 200 20 59 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill 40 201 20 40 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 59 201 20 59 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 41 201 20 58 209 20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 41 201 21 58 208 39 minecraft:air
execute if score #zs room matches 2 run fill 41 209 21 58 209 39 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 40 59 200 59 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 40 59 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 40 201 59 58 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 40 201 40 58 208 58 minecraft:air
execute if score #zs room matches 3 run fill 40 209 40 58 209 58 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 36 200 56 38 200 58 minecraft:moss_block
execute if score #zs room matches 4 run fill 51 200 27 52 200 29 minecraft:moss_block
execute if score #zs room matches 4 run fill 29 200 51 31 200 52 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 46 200 24 48 200 26 minecraft:moss_block
execute if score #zs room matches 4 run fill 44 200 50 46 200 53 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 42 200 45 43 200 47 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 20 210 44 20 210 44 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 206 43 20 208 44 minecraft:cobblestone
execute if score #zs room matches 4 run fill 20 209 53 20 210 56 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 207 49 20 207 53 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 20 210 55 20 210 56 minecraft:stone
execute if score #zs room matches 4 run fill 28 205 40 31 206 40 minecraft:stone
execute if score #zs room matches 4 run fill 23 209 59 24 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 31 205 59 33 206 59 minecraft:stone
execute if score #zs room matches 4 run fill 21 201 59 25 201 59 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 40 209 25 40 210 30 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 40 201 21 40 201 24 minecraft:cobblestone
execute if score #zs room matches 4 run fill 40 201 31 40 201 36 minecraft:moss_block
execute if score #zs room matches 4 run fill 40 201 30 40 202 32 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 59 201 27 59 201 31 minecraft:stone
execute if score #zs room matches 4 run fill 59 210 34 59 210 39 minecraft:stone
execute if score #zs room matches 4 run fill 59 208 29 59 210 33 minecraft:moss_block
execute if score #zs room matches 4 run fill 54 201 20 58 201 20 minecraft:cobblestone
execute if score #zs room matches 4 run fill 56 201 20 56 202 20 minecraft:moss_block
execute if score #zs room matches 4 run fill 40 209 20 45 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 202 49 59 203 50 minecraft:moss_block
execute if score #zs room matches 4 run fill 59 201 49 59 201 50 minecraft:moss_block
execute if score #zs room matches 4 run fill 59 201 57 59 210 57 minecraft:oak_log
execute if score #zs room matches 4 run fill 59 210 57 59 210 58 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 51 203 59 54 203 59 minecraft:stone
execute if score #zs room matches 4 run fill 50 201 59 50 210 59 minecraft:oak_log
execute if score #zs room matches 4 run fill 56 209 59 58 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 43 201 59 43 210 59 minecraft:oak_log
execute if score #zs room matches 4 run fill 20 210 40 20 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 40 39 210 40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 59 39 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 41 39 210 58 minecraft:air
execute if score #zs room matches 4 run fill 40 210 20 40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 210 20 58 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 210 21 58 210 39 minecraft:air
execute if score #zs room matches 4 run fill 59 210 40 59 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 59 58 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 40 58 210 58 minecraft:air
execute if score #zs room matches 4 run fill 43 201 21 43 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 25 42 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 34 46 201 34 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 35 42 201 35 minecraft:podzol
execute if score #zs room matches 4 run fill 46 201 35 46 201 39 minecraft:podzol
execute if score #zs room matches 4 run fill 43 201 38 43 201 39 minecraft:podzol
execute if score #zs room matches 4 run fill 55 201 38 56 201 39 minecraft:podzol
execute if score #zs room matches 4 run fill 44 201 39 45 201 39 minecraft:podzol
execute if score #zs room matches 4 run fill 47 201 39 47 201 39 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 39 54 201 39 minecraft:podzol
execute if score #zs room matches 4 run fill 57 201 39 58 201 41 minecraft:podzol
execute if score #zs room matches 4 run fill 45 201 40 45 201 40 minecraft:podzol
execute if score #zs room matches 4 run fill 49 201 40 52 201 40 minecraft:podzol
execute if score #zs room matches 4 run fill 56 201 40 56 201 40 minecraft:podzol
execute if score #zs room matches 4 run fill 49 201 41 51 201 41 minecraft:podzol
execute if score #zs room matches 4 run fill 48 201 42 50 201 42 minecraft:podzol
execute if score #zs room matches 4 run fill 58 201 42 58 201 42 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 43 23 201 43 minecraft:podzol
execute if score #zs room matches 4 run fill 48 201 43 49 201 45 minecraft:podzol
execute if score #zs room matches 4 run fill 23 201 44 23 201 45 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 45 54 201 45 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 46 27 201 46 minecraft:podzol
execute if score #zs room matches 4 run fill 55 201 46 55 201 54 minecraft:podzol
execute if score #zs room matches 4 run fill 58 201 46 58 201 49 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 47 26 201 50 minecraft:podzol
execute if score #zs room matches 4 run fill 57 201 47 57 201 49 minecraft:podzol
execute if score #zs room matches 4 run fill 56 201 48 56 201 52 minecraft:podzol
execute if score #zs room matches 4 run fill 27 201 49 28 201 50 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 50 25 201 50 minecraft:podzol
execute if score #zs room matches 4 run fill 57 201 51 57 201 53 minecraft:podzol
execute if score #zs room matches 4 run fill 58 201 52 58 201 58 minecraft:podzol
execute if score #zs room matches 4 run fill 49 201 55 54 201 55 minecraft:podzol
execute if score #zs room matches 4 run fill 49 201 56 50 201 56 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 57 51 201 58 minecraft:podzol
execute if score #zs room matches 4 run fill 57 201 57 57 201 58 minecraft:podzol
execute if score #zs room matches 4 run fill 52 201 58 52 201 58 minecraft:podzol
execute if score #zs room matches 4 run fill 56 201 58 56 201 58 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 21 42 201 24 minecraft:dirt
execute if score #zs room matches 4 run fill 42 202 21 42 202 24 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 24 41 201 24 minecraft:dirt
execute if score #zs room matches 4 run fill 41 202 24 41 202 24 minecraft:podzol
execute if score #zs room matches 4 run fill 45 201 35 45 201 38 minecraft:dirt
execute if score #zs room matches 4 run fill 45 202 35 45 202 38 minecraft:podzol
execute if score #zs room matches 4 run fill 43 201 37 44 201 37 minecraft:dirt
execute if score #zs room matches 4 run fill 43 202 37 44 202 37 minecraft:podzol
execute if score #zs room matches 4 run fill 44 201 38 44 201 38 minecraft:dirt
execute if score #zs room matches 4 run fill 44 202 38 44 202 38 minecraft:podzol
execute if score #zs room matches 4 run fill 53 201 40 55 201 44 minecraft:dirt
execute if score #zs room matches 4 run fill 53 202 40 55 202 44 minecraft:podzol
execute if score #zs room matches 4 run fill 52 201 41 52 201 44 minecraft:dirt
execute if score #zs room matches 4 run fill 52 202 41 52 202 44 minecraft:podzol
execute if score #zs room matches 4 run fill 56 201 41 56 201 47 minecraft:dirt
execute if score #zs room matches 4 run fill 56 202 41 56 202 47 minecraft:podzol
execute if score #zs room matches 4 run fill 51 201 42 51 201 44 minecraft:dirt
execute if score #zs room matches 4 run fill 51 202 42 51 202 44 minecraft:podzol
execute if score #zs room matches 4 run fill 57 201 42 57 201 46 minecraft:dirt
execute if score #zs room matches 4 run fill 57 202 42 57 202 46 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 43 50 201 44 minecraft:dirt
execute if score #zs room matches 4 run fill 50 202 43 50 202 44 minecraft:podzol
execute if score #zs room matches 5 run fill 58 201 43 58 201 45 minecraft:dirt
execute if score #zs room matches 5 run fill 58 202 43 58 202 45 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 44 22 201 44 minecraft:dirt
execute if score #zs room matches 5 run fill 21 202 44 22 202 44 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 45 22 201 45 minecraft:dirt
execute if score #zs room matches 5 run fill 22 202 45 22 202 45 minecraft:podzol
execute if score #zs room matches 5 run fill 55 201 45 55 201 45 minecraft:dirt
execute if score #zs room matches 5 run fill 55 202 45 55 202 45 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 46 23 201 46 minecraft:dirt
execute if score #zs room matches 5 run fill 23 202 46 23 202 46 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 47 25 201 47 minecraft:dirt
execute if score #zs room matches 5 run fill 24 202 47 25 202 47 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 48 25 201 49 minecraft:dirt
execute if score #zs room matches 5 run fill 25 202 48 25 202 49 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 49 24 201 49 minecraft:dirt
execute if score #zs room matches 5 run fill 21 202 49 24 202 49 minecraft:podzol
execute if score #zs room matches 5 run fill 56 201 53 56 201 57 minecraft:dirt
execute if score #zs room matches 5 run fill 56 202 53 56 202 57 minecraft:podzol
execute if score #zs room matches 5 run fill 57 201 54 57 201 56 minecraft:dirt
execute if score #zs room matches 5 run fill 57 202 54 57 202 56 minecraft:podzol
execute if score #zs room matches 5 run fill 55 201 55 55 201 58 minecraft:dirt
execute if score #zs room matches 5 run fill 55 202 55 55 202 58 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 56 54 201 56 minecraft:dirt
execute if score #zs room matches 5 run fill 51 202 56 54 202 56 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 57 54 201 57 minecraft:dirt
execute if score #zs room matches 5 run fill 52 202 57 54 202 57 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 58 54 201 58 minecraft:dirt
execute if score #zs room matches 5 run fill 53 202 58 54 202 58 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 21 41 202 23 minecraft:dirt
execute if score #zs room matches 5 run fill 41 203 21 41 203 23 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 45 21 202 45 minecraft:dirt
execute if score #zs room matches 5 run fill 21 203 45 21 203 45 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 46 22 202 48 minecraft:dirt
execute if score #zs room matches 5 run fill 22 203 46 22 203 48 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 47 23 202 48 minecraft:dirt
execute if score #zs room matches 5 run fill 23 203 47 23 203 48 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 48 24 202 48 minecraft:dirt
execute if score #zs room matches 5 run fill 24 203 48 24 203 48 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 40 42 205 42 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 40 206 40 42 206 42 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 43 43 205 43 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 42 206 43 43 206 43 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 44 43 205 44 minecraft:stone
execute if score #zs room matches 5 run fill 42 206 44 43 206 44 minecraft:podzol
execute if score #zs room matches 5 run fill 43 201 35 44 207 35 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 43 208 35 44 208 35 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 46 21 207 47 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 21 208 46 21 208 47 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 47 28 207 47 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 27 208 47 28 208 47 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 36 44 207 36 minecraft:stone
execute if score #zs room matches 5 run fill 41 208 36 44 208 36 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 37 42 207 39 minecraft:stone
execute if score #zs room matches 5 run fill 41 208 37 42 208 39 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 48 21 207 48 minecraft:stone
execute if score #zs room matches 5 run fill 21 208 48 21 208 48 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 48 28 207 48 minecraft:stone
execute if score #zs room matches 5 run fill 27 208 48 28 208 48 minecraft:podzol
execute if score #zs room matches 5 run fill 48 186 29 53 199 37 minecraft:stone
execute if score #zs room matches 6 run fill 32 186 48 38 199 56 minecraft:stone
execute if score #zs room matches 6 run fill 20 186 52 29 199 56 minecraft:stone
execute if score #zs room matches 7 run fill 31 186 52 33 199 56 minecraft:stone
execute if score #zs room matches 7 run fill 37 186 52 40 199 56 minecraft:stone
execute if score #zs room matches 7 run fill 49 186 30 52 186 36 minecraft:moss_block
execute if score #zs room matches 7 run fill 49 187 30 52 188 36 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 7 run fill 49 189 30 52 201 36 minecraft:air
execute if score #zs room matches 7 run fill 33 186 49 37 186 55 minecraft:moss_block
execute if score #zs room matches 7 run fill 33 187 49 37 188 55 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill 33 189 49 37 201 55 minecraft:air
execute if score #zs room matches 8 run fill 21 186 53 28 186 55 minecraft:moss_block
execute if score #zs room matches 8 run fill 21 187 53 28 188 55 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill 21 189 53 28 201 55 minecraft:air
execute if score #zs room matches 8 run fill 32 186 53 32 186 55 minecraft:moss_block
execute if score #zs room matches 8 run fill 32 187 53 32 188 55 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill 32 189 53 32 201 55 minecraft:air
execute if score #zs room matches 8 run fill 38 186 53 39 186 55 minecraft:moss_block
execute if score #zs room matches 8 run fill 38 187 53 39 188 55 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill 38 189 53 39 201 55 minecraft:air
execute if score #zs room matches 8 positioned 29 201 56 run function rlk:room/prop/f_log_x
execute if score #zs room matches 8 positioned 46 201 42 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 8 positioned 52 201 29 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 8 positioned 40 201 50 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 8 positioned 56 203 55 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 8 positioned 49 202 55 run function rlk:room/prop/f_bush_b
execute if score #zs room matches 8 positioned 50 201 49 run function rlk:room/prop/f_flower
execute if score #zs room matches 8 positioned 44 201 26 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned 37 201 51 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned 52 201 26 run function rlk:room/prop/f_flower
execute if score #zs room matches 8 positioned 44 201 53 run function rlk:room/prop/f_petal
execute if score #zs room matches 8 positioned 35 201 52 run function rlk:room/prop/f_petal
execute if score #zs room matches 8 positioned 49 202 45 run function rlk:room/prop/f_petal
execute if score #zs room matches 8 positioned 44 201 52 run function rlk:room/prop/f_flower
execute if score #zs room matches 8 positioned 49 201 36 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned 49 201 31 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned 40 201 55 run function rlk:room/prop/f_petal
execute if score #zs room matches 8 positioned 37 201 41 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned 50 202 58 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned 54 201 21 run function rlk:room/prop/f_moss
execute if score #zs room matches 8 positioned 35 201 41 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned 39 201 49 run function rlk:room/prop/f_petal
execute if score #zs room matches 8 positioned 58 202 55 run function rlk:room/prop/f_moss
execute if score #zs room matches 8 positioned 34 201 55 run function rlk:room/prop/f_moss
execute if score #zs room matches 9 positioned 53 201 26 run function rlk:room/prop/f_tree_b
execute if score #zs room matches 9 positioned 56 201 34 run function rlk:room/prop/f_tree_b
execute if score #zs room matches 9 positioned 43 201 29 run function rlk:room/prop/f_tree_b
return 9
