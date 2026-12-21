# 구역 건설 (normal26_5, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 2 run fill 40 209 21 58 209 39 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 40 59 200 59 minecraft:podzol
execute if score #zs room matches 3 run fill 40 201 40 40 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 59 201 40 59 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 41 201 59 58 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 41 201 40 58 208 58 minecraft:air
execute if score #zs room matches 4 run fill 41 209 40 58 209 58 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 52 200 52 55 200 54 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 47 200 49 51 200 51 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 209 27 20 210 32 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 36 20 210 36 minecraft:oak_log
execute if score #zs room matches 4 run fill 20 210 29 20 210 34 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 36 209 20 38 209 20 minecraft:moss_block
execute if score #zs room matches 4 run fill 36 204 20 39 204 20 minecraft:moss_block
execute if score #zs room matches 4 run fill 33 210 20 36 210 20 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 26 201 20 31 204 20 minecraft:cobblestone
execute if score #zs room matches 4 run fill 30 210 20 33 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 30 210 39 35 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 31 209 39 33 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 24 210 39 25 210 39 minecraft:stone
execute if score #zs room matches 4 run fill 59 201 30 59 210 30 minecraft:oak_log
execute if score #zs room matches 4 run fill 59 209 21 59 210 25 minecraft:moss_block
execute if score #zs room matches 4 run fill 59 209 37 59 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 59 210 35 59 210 38 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 59 210 22 59 210 22 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 53 205 20 58 205 20 minecraft:moss_block
execute if score #zs room matches 4 run fill 55 210 20 58 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 49 208 20 54 209 20 minecraft:stone
execute if score #zs room matches 4 run fill 51 209 20 56 210 20 minecraft:moss_block
execute if score #zs room matches 4 run fill 40 207 57 40 208 58 minecraft:moss_block
execute if score #zs room matches 4 run fill 40 204 46 40 207 47 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 40 201 41 40 202 46 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 59 205 44 59 208 47 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 59 201 47 59 202 48 minecraft:moss_block
execute if score #zs room matches 4 run fill 59 204 50 59 205 50 minecraft:cobblestone
execute if score #zs room matches 4 run fill 59 203 53 59 205 54 minecraft:moss_block
execute if score #zs room matches 4 run fill 59 203 44 59 204 47 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 53 210 59 58 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 53 206 59 56 206 59 minecraft:stone
execute if score #zs room matches 4 run fill 44 208 59 45 208 59 minecraft:cobblestone
execute if score #zs room matches 4 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 20 39 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 39 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 21 39 210 38 minecraft:air
execute if score #zs room matches 4 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 20 58 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 21 58 210 39 minecraft:air
execute if score #zs room matches 4 run fill 40 210 40 40 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 59 210 40 59 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 210 59 58 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 210 40 58 210 58 minecraft:air
execute if score #zs room matches 4 run fill 23 201 21 23 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 21 41 201 23 minecraft:podzol
execute if score #zs room matches 4 run fill 49 201 21 49 201 23 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 24 42 201 24 minecraft:podzol
execute if score #zs room matches 4 run fill 48 201 24 48 201 24 minecraft:podzol
execute if score #zs room matches 4 run fill 43 201 25 47 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 26 28 201 26 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 27 28 201 27 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 28 22 201 29 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 28 27 201 28 minecraft:podzol
execute if score #zs room matches 4 run fill 23 201 29 26 201 29 minecraft:podzol
execute if score #zs room matches 4 run fill 40 201 32 41 201 33 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 33 43 201 34 minecraft:podzol
execute if score #zs room matches 4 run fill 36 201 34 39 201 34 minecraft:podzol
execute if score #zs room matches 4 run fill 44 201 34 44 201 37 minecraft:podzol
execute if score #zs room matches 4 run fill 36 201 35 37 201 35 minecraft:podzol
execute if score #zs room matches 4 run fill 43 201 35 43 201 35 minecraft:podzol
execute if score #zs room matches 4 run fill 45 201 36 45 201 37 minecraft:podzol
execute if score #zs room matches 4 run fill 43 201 37 43 201 37 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 38 42 201 41 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 41 41 201 42 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 47 42 201 48 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 49 42 201 58 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 58 41 201 58 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 21 22 201 27 minecraft:dirt
execute if score #zs room matches 4 run fill 21 202 21 22 202 27 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 21 42 201 23 minecraft:dirt
execute if score #zs room matches 4 run fill 42 202 21 42 202 23 minecraft:podzol
execute if score #zs room matches 4 run fill 48 201 21 48 201 23 minecraft:dirt
execute if score #zs room matches 4 run fill 48 202 21 48 202 23 minecraft:podzol
execute if score #zs room matches 4 run fill 43 201 23 43 201 24 minecraft:dirt
execute if score #zs room matches 4 run fill 43 202 23 43 202 24 minecraft:podzol
execute if score #zs room matches 4 run fill 47 201 23 47 201 24 minecraft:dirt
execute if score #zs room matches 4 run fill 47 202 23 47 202 24 minecraft:podzol
execute if score #zs room matches 4 run fill 44 201 24 44 201 24 minecraft:dirt
execute if score #zs room matches 4 run fill 44 202 24 44 202 24 minecraft:podzol
execute if score #zs room matches 4 run fill 23 201 26 23 201 26 minecraft:dirt
execute if score #zs room matches 4 run fill 23 202 26 23 202 26 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 27 25 201 27 minecraft:dirt
execute if score #zs room matches 4 run fill 25 202 27 25 202 27 minecraft:podzol
execute if score #zs room matches 4 run fill 40 201 34 41 201 39 minecraft:dirt
execute if score #zs room matches 4 run fill 40 202 34 41 202 39 minecraft:podzol
execute if score #zs room matches 4 run fill 38 201 35 39 201 38 minecraft:dirt
execute if score #zs room matches 4 run fill 38 202 35 39 202 38 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 35 42 201 37 minecraft:dirt
execute if score #zs room matches 4 run fill 42 202 35 42 202 37 minecraft:podzol
execute if score #zs room matches 4 run fill 43 201 36 43 201 36 minecraft:dirt
execute if score #zs room matches 4 run fill 43 202 36 43 202 36 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 40 41 201 40 minecraft:dirt
execute if score #zs room matches 4 run fill 41 202 40 41 202 40 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 49 41 201 57 minecraft:dirt
execute if score #zs room matches 5 run fill 41 202 49 41 202 57 minecraft:podzol
execute if score #zs room matches 5 run fill 43 201 21 47 202 22 minecraft:dirt
execute if score #zs room matches 5 run fill 43 203 21 47 203 22 minecraft:podzol
execute if score #zs room matches 5 run fill 44 201 23 44 202 23 minecraft:dirt
execute if score #zs room matches 5 run fill 44 203 23 44 203 23 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 48 53 206 48 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 52 207 48 53 207 48 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 47 53 206 47 minecraft:stone
execute if score #zs room matches 5 run fill 52 207 47 53 207 47 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 24 46 207 24 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 45 208 24 46 208 24 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 27 24 207 28 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 24 208 27 24 208 28 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 27 30 207 27 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 30 208 27 30 208 27 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 36 35 207 37 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 34 208 36 35 208 37 minecraft:podzol
execute if score #zs room matches 5 run fill 56 201 40 58 207 41 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 56 208 40 58 208 41 minecraft:podzol
execute if score #zs room matches 5 run fill 56 201 42 56 207 43 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 56 208 42 56 208 43 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 23 46 207 23 minecraft:stone
execute if score #zs room matches 5 run fill 45 208 23 46 208 23 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 27 23 207 28 minecraft:stone
execute if score #zs room matches 5 run fill 23 208 27 23 208 28 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 27 29 207 28 minecraft:stone
execute if score #zs room matches 5 run fill 29 208 27 29 208 28 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 28 30 207 28 minecraft:stone
execute if score #zs room matches 5 run fill 30 208 28 30 208 28 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 36 37 207 38 minecraft:stone
execute if score #zs room matches 5 run fill 36 208 36 37 208 38 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 38 35 207 38 minecraft:stone
execute if score #zs room matches 5 run fill 34 208 38 35 208 38 minecraft:podzol
execute if score #zs room matches 5 run fill 57 201 42 58 207 44 minecraft:stone
execute if score #zs room matches 5 run fill 57 208 42 58 208 44 minecraft:podzol
execute if score #zs room matches 5 run fill 56 201 44 56 207 44 minecraft:stone
execute if score #zs room matches 5 run fill 56 208 44 56 208 44 minecraft:podzol
execute if score #zs room matches 5 run fill 20 186 31 27 199 39 minecraft:stone
execute if score #zs room matches 6 run fill 44 186 39 49 199 48 minecraft:stone
execute if score #zs room matches 6 run fill 44 186 47 48 199 50 minecraft:stone
execute if score #zs room matches 7 run fill 44 186 52 48 199 59 minecraft:stone
execute if score #zs room matches 7 run fill 21 186 32 26 186 38 minecraft:moss_block
execute if score #zs room matches 7 run fill 21 187 32 26 188 38 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 7 run fill 21 189 32 26 201 38 minecraft:air
execute if score #zs room matches 8 run fill 45 186 40 48 186 47 minecraft:moss_block
execute if score #zs room matches 8 run fill 45 187 40 48 188 47 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill 45 189 40 48 201 47 minecraft:air
execute if score #zs room matches 8 run fill 45 186 48 47 186 49 minecraft:moss_block
execute if score #zs room matches 8 run fill 45 187 48 47 188 49 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill 45 189 48 47 201 49 minecraft:air
execute if score #zs room matches 8 run fill 45 186 53 47 186 58 minecraft:moss_block
execute if score #zs room matches 8 run fill 45 187 53 47 188 58 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 8 run fill 45 189 53 47 201 58 minecraft:air
execute if score #zs room matches 8 positioned 43 201 29 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 8 positioned 49 201 38 run function rlk:room/prop/f_stump
execute if score #zs room matches 8 positioned 48 201 52 run function rlk:room/prop/f_stump
execute if score #zs room matches 8 positioned 29 201 35 run function rlk:room/prop/f_bush_b
execute if score #zs room matches 8 positioned 41 203 55 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 8 positioned 49 201 41 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 8 positioned 40 202 32 run function rlk:room/prop/f_flower
execute if score #zs room matches 8 positioned 36 201 33 run function rlk:room/prop/f_petal
execute if score #zs room matches 8 positioned 34 201 28 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned 44 201 44 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned 42 202 34 run function rlk:room/prop/f_flower
execute if score #zs room matches 8 positioned 48 201 41 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned 27 201 25 run function rlk:room/prop/f_moss
execute if score #zs room matches 8 positioned 44 202 37 run function rlk:room/prop/f_flower
execute if score #zs room matches 8 positioned 55 201 57 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned 53 201 58 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned 58 201 49 run function rlk:room/prop/f_petal
execute if score #zs room matches 8 positioned 42 201 31 run function rlk:room/prop/f_petal
execute if score #zs room matches 9 positioned 55 201 31 run function rlk:room/prop/f_tree_a
execute if score #zs room matches 9 positioned 53 201 42 run function rlk:room/prop/f_tree_b
execute if score #zs room matches 9 positioned 52 201 37 run function rlk:room/prop/f_tree_b
return 9
