# 구역 건설 (normal20_4, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 40 -41 200 59 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 40 -60 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 40 -41 209 40 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 59 -41 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 41 -41 208 58 minecraft:air
execute if score #zs room matches 1 run fill -59 209 41 -41 209 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 20 -21 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 20 -40 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -21 201 20 -21 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -39 201 20 -22 209 20 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -39 201 21 -22 208 39 minecraft:air
execute if score #zs room matches 3 run fill -39 209 21 -22 209 39 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 40 -21 200 59 minecraft:podzol
execute if score #zs room matches 3 run fill -40 201 59 -21 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -40 201 40 -21 208 58 minecraft:air
execute if score #zs room matches 3 run fill -40 209 40 -21 209 58 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -20 200 40 -1 200 59 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 40 -1 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -20 201 40 -2 209 40 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -20 201 59 -2 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -20 201 41 -2 208 58 minecraft:air
execute if score #zs room matches 5 run fill -20 209 41 -2 209 58 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -34 200 45 -30 200 46 minecraft:moss_block
execute if score #zs room matches 5 run fill -35 200 45 -32 200 46 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -32 200 50 -29 200 52 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -29 200 22 -25 200 24 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -33 200 44 -31 200 45 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -60 210 49 -60 210 49 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 208 56 -60 209 59 minecraft:moss_block
execute if score #zs room matches 5 run fill -60 203 59 -60 205 59 minecraft:stone
execute if score #zs room matches 5 run fill -60 201 49 -60 202 51 minecraft:stone
execute if score #zs room matches 5 run fill -60 201 41 -60 201 43 minecraft:moss_block
execute if score #zs room matches 5 run fill -49 210 40 -48 210 40 minecraft:moss_block
execute if score #zs room matches 5 run fill -46 201 40 -46 210 40 minecraft:oak_log
execute if score #zs room matches 5 run fill -58 210 59 -55 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 205 59 -58 206 59 minecraft:cobblestone
execute if score #zs room matches 5 run fill -49 208 59 -44 209 59 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 209 31 -40 210 35 minecraft:cobblestone
execute if score #zs room matches 5 run fill -40 209 35 -40 210 35 minecraft:cobblestone
execute if score #zs room matches 5 run fill -40 201 25 -40 202 25 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -40 207 32 -40 209 33 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -21 210 20 -21 210 20 minecraft:cobblestone
execute if score #zs room matches 5 run fill -21 205 20 -21 207 23 minecraft:moss_block
execute if score #zs room matches 5 run fill -21 201 33 -21 210 33 minecraft:oak_log
execute if score #zs room matches 5 run fill -21 201 32 -21 210 32 minecraft:oak_log
execute if score #zs room matches 5 run fill -21 210 22 -21 210 25 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 201 20 -21 210 20 minecraft:oak_log
execute if score #zs room matches 5 run fill -23 201 20 -23 210 20 minecraft:oak_log
execute if score #zs room matches 5 run fill -27 204 20 -26 207 20 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -28 210 20 -25 210 20 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -40 203 20 -35 206 20 minecraft:moss_block
execute if score #zs room matches 5 run fill -31 201 20 -26 202 20 minecraft:moss_block
execute if score #zs room matches 5 run fill -30 210 59 -26 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -28 208 59 -23 210 59 minecraft:moss_block
execute if score #zs room matches 5 run fill -37 204 59 -32 207 59 minecraft:stone
execute if score #zs room matches 5 run fill -1 204 48 -1 206 49 minecraft:moss_block
execute if score #zs room matches 5 run fill -1 209 44 -1 210 44 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 205 49 -1 206 53 minecraft:stone
execute if score #zs room matches 5 run fill -1 205 49 -1 207 49 minecraft:stone
execute if score #zs room matches 5 run fill -1 201 55 -1 202 58 minecraft:moss_block
execute if score #zs room matches 5 run fill -15 210 40 -11 210 40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -16 203 40 -16 205 40 minecraft:cobblestone
execute if score #zs room matches 5 run fill -18 201 40 -17 201 40 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill -14 209 59 -9 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -18 204 59 -14 204 59 minecraft:stone
execute if score #zs room matches 5 run fill -6 201 59 -6 210 59 minecraft:oak_log
execute if score #zs room matches 5 run fill -60 210 40 -60 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 40 -41 210 40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 59 -41 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 41 -41 210 58 minecraft:air
execute if score #zs room matches 5 run fill -40 210 20 -40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -21 210 20 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -39 210 20 -22 210 20 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -39 210 21 -22 210 39 minecraft:air
execute if score #zs room matches 6 run fill -40 210 59 -21 210 59 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -40 210 40 -21 210 58 minecraft:air
execute if score #zs room matches 6 run fill -1 210 40 -1 210 59 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -20 210 40 -2 210 40 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -20 210 59 -2 210 59 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -20 210 41 -2 210 58 minecraft:air
execute if score #zs room matches 6 run fill -24 201 24 -24 201 30 minecraft:podzol
execute if score #zs room matches 6 run fill -23 201 25 -23 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill -31 201 26 -25 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill -30 201 30 -25 201 30 minecraft:podzol
execute if score #zs room matches 6 run fill -29 201 31 -25 201 32 minecraft:podzol
execute if score #zs room matches 6 run fill -28 201 33 -23 201 35 minecraft:podzol
execute if score #zs room matches 6 run fill -28 201 36 -25 201 36 minecraft:podzol
execute if score #zs room matches 6 run fill -28 201 37 -26 201 37 minecraft:podzol
execute if score #zs room matches 6 run fill -28 201 38 -27 201 42 minecraft:podzol
execute if score #zs room matches 6 run fill -31 201 40 -29 201 41 minecraft:podzol
execute if score #zs room matches 6 run fill -20 201 41 -20 201 53 minecraft:podzol
execute if score #zs room matches 6 run fill -11 201 41 -11 201 47 minecraft:podzol
execute if score #zs room matches 6 run fill -7 201 41 -6 201 41 minecraft:podzol
execute if score #zs room matches 6 run fill -29 201 42 -29 201 42 minecraft:podzol
execute if score #zs room matches 6 run fill -8 201 42 -8 201 43 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 43 -26 201 45 minecraft:podzol
execute if score #zs room matches 6 run fill -25 201 44 -25 201 52 minecraft:podzol
execute if score #zs room matches 6 run fill -9 201 44 -9 201 47 minecraft:podzol
execute if score #zs room matches 6 run fill -28 201 45 -28 201 45 minecraft:podzol
execute if score #zs room matches 6 run fill -24 201 45 -21 201 53 minecraft:podzol
execute if score #zs room matches 6 run fill -10 201 46 -10 201 47 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 48 -16 201 49 minecraft:podzol
execute if score #zs room matches 6 run fill -57 201 50 -48 201 50 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 50 -17 201 51 minecraft:podzol
execute if score #zs room matches 6 run fill -52 201 51 -52 201 58 minecraft:podzol
execute if score #zs room matches 6 run fill -48 201 51 -48 201 58 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 52 -18 201 52 minecraft:podzol
execute if score #zs room matches 6 run fill -50 201 58 -49 201 58 minecraft:podzol
execute if score #zs room matches 6 run fill -24 201 36 -23 201 37 minecraft:dirt
execute if score #zs room matches 6 run fill -24 202 36 -23 202 37 minecraft:podzol
execute if score #zs room matches 6 run fill -25 201 37 -25 201 43 minecraft:dirt
execute if score #zs room matches 6 run fill -25 202 37 -25 202 43 minecraft:podzol
execute if score #zs room matches 6 run fill -26 201 38 -26 201 42 minecraft:dirt
execute if score #zs room matches 6 run fill -26 202 38 -26 202 42 minecraft:podzol
execute if score #zs room matches 6 run fill -21 201 41 -21 201 44 minecraft:dirt
execute if score #zs room matches 6 run fill -21 202 41 -21 202 44 minecraft:podzol
execute if score #zs room matches 6 run fill -10 201 41 -8 201 41 minecraft:dirt
execute if score #zs room matches 6 run fill -10 202 41 -8 202 41 minecraft:podzol
execute if score #zs room matches 6 run fill -10 201 42 -9 201 43 minecraft:dirt
execute if score #zs room matches 6 run fill -10 202 42 -9 202 43 minecraft:podzol
execute if score #zs room matches 6 run fill -24 201 43 -22 201 44 minecraft:dirt
execute if score #zs room matches 6 run fill -24 202 43 -22 202 44 minecraft:podzol
execute if score #zs room matches 6 run fill -10 201 44 -10 201 45 minecraft:dirt
execute if score #zs room matches 6 run fill -10 202 44 -10 202 45 minecraft:podzol
execute if score #zs room matches 6 run fill -51 201 51 -49 201 57 minecraft:dirt
execute if score #zs room matches 6 run fill -51 202 51 -49 202 57 minecraft:podzol
execute if score #zs room matches 6 run fill -51 201 58 -51 201 58 minecraft:dirt
execute if score #zs room matches 6 run fill -51 202 58 -51 202 58 minecraft:podzol
execute if score #zs room matches 6 run fill -24 201 38 -23 202 42 minecraft:dirt
execute if score #zs room matches 6 run fill -24 203 38 -23 203 42 minecraft:podzol
execute if score #zs room matches 6 run fill -22 201 40 -21 202 40 minecraft:dirt
execute if score #zs room matches 6 run fill -22 203 40 -21 203 40 minecraft:podzol
execute if score #zs room matches 6 run fill -22 201 41 -22 202 42 minecraft:dirt
execute if score #zs room matches 6 run fill -22 203 41 -22 203 42 minecraft:podzol
execute if score #zs room matches 6 run fill -35 201 29 -34 207 29 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -35 208 29 -34 208 29 minecraft:podzol
execute if score #zs room matches 6 run fill -22 201 34 -22 207 39 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -22 208 34 -22 208 39 minecraft:podzol
execute if score #zs room matches 6 run fill -20 201 57 -19 207 57 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -20 208 57 -19 208 57 minecraft:podzol
execute if score #zs room matches 6 run fill -36 201 30 -34 207 30 minecraft:stone
execute if score #zs room matches 6 run fill -36 208 30 -34 208 30 minecraft:podzol
execute if score #zs room matches 6 run fill -36 201 31 -35 207 31 minecraft:stone
execute if score #zs room matches 6 run fill -36 208 31 -35 208 31 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 57 -17 207 58 minecraft:stone
execute if score #zs room matches 6 run fill -18 208 57 -17 208 58 minecraft:podzol
execute if score #zs room matches 6 run fill -20 201 58 -19 207 58 minecraft:stone
execute if score #zs room matches 6 run fill -20 208 58 -19 208 58 minecraft:podzol
execute if score #zs room matches 6 run fill -46 186 40 -42 199 51 minecraft:stone
execute if score #zs room matches 7 run fill -60 186 42 -52 199 48 minecraft:stone
execute if score #zs room matches 8 run fill -50 186 42 -45 199 48 minecraft:stone
execute if score #zs room matches 8 run fill -43 186 42 -40 199 48 minecraft:stone
execute if score #zs room matches 8 run fill -46 186 53 -42 199 59 minecraft:stone
execute if score #zs room matches 9 run fill -45 186 41 -43 186 50 minecraft:moss_block
execute if score #zs room matches 9 run fill -45 187 41 -43 188 50 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill -45 189 41 -43 201 50 minecraft:air
execute if score #zs room matches 9 run fill -59 186 43 -53 186 47 minecraft:moss_block
execute if score #zs room matches 9 run fill -59 187 43 -53 188 47 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 9 run fill -59 189 43 -53 201 47 minecraft:air
execute if score #zs room matches 10 run fill -49 186 43 -46 186 47 minecraft:moss_block
execute if score #zs room matches 10 run fill -49 187 43 -46 188 47 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 10 run fill -49 189 43 -46 201 47 minecraft:air
execute if score #zs room matches 10 run fill -42 186 43 -41 186 47 minecraft:moss_block
execute if score #zs room matches 10 run fill -42 187 43 -41 188 47 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 10 run fill -42 189 43 -41 201 47 minecraft:air
execute if score #zs room matches 10 run fill -45 186 54 -43 186 58 minecraft:moss_block
execute if score #zs room matches 10 run fill -45 187 54 -43 188 58 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 10 run fill -45 189 54 -43 201 58 minecraft:air
execute if score #zs room matches 10 positioned -27 202 27 run function rlk:room/prop/f_ruin_a
execute if score #zs room matches 10 positioned -27 202 33 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 10 positioned -24 203 43 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 10 positioned -22 202 49 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 10 positioned -54 201 54 run function rlk:room/prop/f_stump
execute if score #zs room matches 10 positioned -17 201 41 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 10 positioned -5 201 54 run function rlk:room/prop/f_petal
execute if score #zs room matches 10 positioned -17 201 53 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned -5 201 57 run function rlk:room/prop/f_flower
execute if score #zs room matches 10 positioned -32 201 21 run function rlk:room/prop/f_flower
execute if score #zs room matches 10 positioned -24 201 55 run function rlk:room/prop/f_flower
execute if score #zs room matches 10 positioned -23 202 34 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned -44 201 54 run function rlk:room/prop/f_moss
execute if score #zs room matches 10 positioned -47 201 47 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned -42 201 55 run function rlk:room/prop/f_moss
execute if score #zs room matches 10 positioned -42 201 56 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned -41 201 51 run function rlk:room/prop/f_petal
execute if score #zs room matches 10 positioned -30 201 31 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned -33 201 52 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned -4 201 57 run function rlk:room/prop/f_flower
execute if score #zs room matches 10 positioned -47 201 49 run function rlk:room/prop/f_flower
execute if score #zs room matches 10 positioned -38 201 30 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned -56 201 46 run function rlk:room/prop/f_flower
execute if score #zs room matches 10 positioned -22 201 27 run function rlk:room/prop/f_moss
execute if score #zs room matches 10 positioned -19 201 54 run function rlk:room/prop/f_moss
execute if score #zs room matches 10 positioned -59 201 45 run function rlk:room/prop/f_flower
execute if score #zs room matches 10 positioned -4 201 45 run function rlk:room/prop/f_moss
execute if score #zs room matches 10 positioned -36 201 53 run function rlk:room/prop/f_flower
execute if score #zs room matches 10 positioned -21 202 50 run function rlk:room/prop/f_grass
execute if score #zs room matches 10 positioned -50 203 53 run function rlk:room/prop/f_grass
execute if score #zs room matches 11 positioned -37 201 37 run function rlk:room/prop/f_tree_a
execute if score #zs room matches 11 positioned -37 201 41 run function rlk:room/prop/f_tree_a
execute if score #zs room matches 11 positioned -17 201 45 run function rlk:room/prop/f_tree_b
execute if score #zs room matches 11 positioned -35 201 56 run function rlk:room/prop/f_tree_a
return 11
