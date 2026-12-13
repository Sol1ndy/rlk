# 구역 건설 (levelup7_5, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 20 -41 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 20 -60 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -41 201 20 -41 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 20 -42 209 20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 21 -42 208 39 minecraft:air
execute if score #zs room matches 1 run fill -59 209 21 -42 209 39 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 40 -41 200 59 minecraft:podzol
execute if score #zs room matches 2 run fill -60 201 40 -60 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -59 201 59 -41 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -59 201 40 -41 208 58 minecraft:air
execute if score #zs room matches 2 run fill -59 209 40 -41 209 58 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 40 -21 200 59 minecraft:podzol
execute if score #zs room matches 3 run fill -21 201 40 -21 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -40 201 40 -22 209 40 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -40 201 59 -22 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -40 201 41 -22 208 58 minecraft:air
execute if score #zs room matches 4 run fill -40 209 41 -22 209 58 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -58 200 47 -56 200 48 minecraft:moss_block
execute if score #zs room matches 4 run fill -41 200 51 -39 200 52 minecraft:moss_block
execute if score #zs room matches 4 run fill -35 200 57 -34 200 58 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -26 200 53 -23 200 56 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 206 22 -60 206 27 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 210 30 -60 210 33 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 201 25 -60 210 25 minecraft:oak_log
execute if score #zs room matches 4 run fill -41 210 27 -41 210 30 minecraft:cobblestone
execute if score #zs room matches 4 run fill -41 201 35 -41 210 35 minecraft:oak_log
execute if score #zs room matches 4 run fill -41 201 32 -41 203 36 minecraft:cobblestone
execute if score #zs room matches 4 run fill -53 209 20 -48 210 20 minecraft:stone
execute if score #zs room matches 4 run fill -44 207 20 -41 210 20 minecraft:moss_block
execute if score #zs room matches 4 run fill -47 209 20 -42 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -55 201 20 -53 201 20 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -60 209 40 -60 210 41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 209 43 -60 210 47 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 206 41 -60 206 46 minecraft:stone
execute if score #zs room matches 4 run fill -60 201 51 -60 203 55 minecraft:stone
execute if score #zs room matches 4 run fill -60 203 53 -60 203 56 minecraft:stone
execute if score #zs room matches 4 run fill -55 205 59 -51 206 59 minecraft:cobblestone
execute if score #zs room matches 4 run fill -55 206 59 -51 209 59 minecraft:moss_block
execute if score #zs room matches 4 run fill -49 201 59 -45 204 59 minecraft:stone
execute if score #zs room matches 4 run fill -53 201 59 -53 210 59 minecraft:oak_log
execute if score #zs room matches 4 run fill -21 205 53 -21 205 53 minecraft:cobblestone
execute if score #zs room matches 4 run fill -21 203 45 -21 206 49 minecraft:moss_block
execute if score #zs room matches 4 run fill -21 204 42 -21 204 45 minecraft:moss_block
execute if score #zs room matches 4 run fill -21 206 54 -21 208 56 minecraft:stone
execute if score #zs room matches 4 run fill -33 201 40 -33 210 40 minecraft:oak_log
execute if score #zs room matches 4 run fill -36 201 40 -32 203 40 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 40 -39 202 40 minecraft:stone
execute if score #zs room matches 4 run fill -32 201 40 -27 202 40 minecraft:stone
execute if score #zs room matches 4 run fill -32 201 40 -30 201 40 minecraft:stone
execute if score #zs room matches 4 run fill -37 208 40 -37 210 40 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -29 208 59 -28 210 59 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -37 203 59 -32 205 59 minecraft:cobblestone
execute if score #zs room matches 4 run fill -40 201 59 -36 202 59 minecraft:stone
execute if score #zs room matches 4 run fill -32 201 59 -32 210 59 minecraft:oak_log
execute if score #zs room matches 4 run fill -29 205 59 -27 206 59 minecraft:stone
execute if score #zs room matches 4 run fill -60 210 20 -60 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -41 210 20 -41 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 20 -42 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 21 -42 210 39 minecraft:air
execute if score #zs room matches 4 run fill -60 210 40 -60 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 59 -41 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 40 -41 210 58 minecraft:air
execute if score #zs room matches 4 run fill -21 210 40 -21 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 40 -22 210 40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 59 -22 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 41 -22 210 58 minecraft:air
execute if score #zs room matches 4 run fill -59 201 23 -56 201 24 minecraft:podzol
execute if score #zs room matches 4 run fill -55 201 24 -54 201 24 minecraft:podzol
execute if score #zs room matches 4 run fill -56 201 25 -56 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill -54 201 25 -53 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill -53 201 26 -53 201 33 minecraft:podzol
execute if score #zs room matches 4 run fill -54 201 27 -54 201 27 minecraft:podzol
execute if score #zs room matches 4 run fill -52 201 27 -52 201 31 minecraft:podzol
execute if score #zs room matches 4 run fill -54 201 31 -54 201 34 minecraft:podzol
execute if score #zs room matches 4 run fill -56 201 33 -55 201 34 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 34 -57 201 35 minecraft:podzol
execute if score #zs room matches 4 run fill -56 201 35 -56 201 35 minecraft:podzol
execute if score #zs room matches 4 run fill -50 201 37 -46 201 41 minecraft:podzol
execute if score #zs room matches 4 run fill -51 201 38 -51 201 44 minecraft:podzol
execute if score #zs room matches 4 run fill -45 201 38 -45 201 40 minecraft:podzol
execute if score #zs room matches 4 run fill -52 201 39 -52 201 43 minecraft:podzol
execute if score #zs room matches 4 run fill -44 201 39 -42 201 39 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 41 -38 201 41 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 41 -33 201 43 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 41 -26 201 43 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 42 -47 201 42 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 42 -37 201 43 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 43 -50 201 45 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 43 -47 201 45 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 44 -33 201 45 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 44 -27 201 45 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 45 -48 201 45 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 45 -46 201 45 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 45 -28 201 45 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 46 -45 201 48 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 46 -29 201 46 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 49 -40 201 49 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 50 -37 201 50 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 25 -57 201 33 minecraft:dirt
execute if score #zs room matches 5 run fill -59 202 25 -57 202 33 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 27 -56 201 32 minecraft:dirt
execute if score #zs room matches 5 run fill -56 202 27 -56 202 32 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 28 -54 201 30 minecraft:dirt
execute if score #zs room matches 5 run fill -55 202 28 -54 202 30 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 31 -55 201 32 minecraft:dirt
execute if score #zs room matches 5 run fill -55 202 31 -55 202 32 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 40 -41 201 41 minecraft:dirt
execute if score #zs room matches 5 run fill -44 202 40 -41 202 41 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 41 -45 201 45 minecraft:dirt
execute if score #zs room matches 5 run fill -45 202 41 -45 202 45 minecraft:podzol
execute if score #zs room matches 5 run fill -40 201 41 -39 201 41 minecraft:dirt
execute if score #zs room matches 5 run fill -40 202 41 -39 202 41 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 41 -28 201 44 minecraft:dirt
execute if score #zs room matches 5 run fill -32 202 41 -28 202 44 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 42 -46 201 44 minecraft:dirt
execute if score #zs room matches 5 run fill -46 202 42 -46 202 44 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 42 -38 201 43 minecraft:dirt
execute if score #zs room matches 5 run fill -39 202 42 -38 202 43 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 46 -44 201 48 minecraft:dirt
execute if score #zs room matches 5 run fill -44 202 46 -44 202 48 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 47 -40 201 48 minecraft:dirt
execute if score #zs room matches 5 run fill -43 202 47 -40 202 48 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 49 -38 201 49 minecraft:dirt
execute if score #zs room matches 5 run fill -39 202 49 -38 202 49 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 49 -37 201 49 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -37 202 49 -37 202 49 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 42 -40 202 45 minecraft:dirt
execute if score #zs room matches 5 run fill -44 203 42 -40 203 45 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 46 -40 202 46 minecraft:dirt
execute if score #zs room matches 5 run fill -43 203 46 -40 203 46 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 44 -35 202 45 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -36 203 44 -35 203 45 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 48 -37 202 48 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -39 203 48 -37 203 48 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 44 -37 202 47 minecraft:stone
execute if score #zs room matches 5 run fill -39 203 44 -37 203 47 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 46 -35 202 48 minecraft:stone
execute if score #zs room matches 5 run fill -36 203 46 -35 203 48 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 43 -53 206 43 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -54 207 43 -53 207 43 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 57 -38 206 57 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -39 207 57 -38 207 57 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 44 -53 206 44 minecraft:stone
execute if score #zs room matches 5 run fill -54 207 44 -53 207 44 minecraft:podzol
execute if score #zs room matches 5 run fill -41 201 57 -40 206 58 minecraft:stone
execute if score #zs room matches 5 run fill -41 207 57 -40 207 58 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 58 -38 206 58 minecraft:stone
execute if score #zs room matches 5 run fill -39 207 58 -38 207 58 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 26 -54 207 26 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -54 208 26 -54 208 26 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 25 -55 207 27 minecraft:stone
execute if score #zs room matches 5 run fill -55 208 25 -55 208 27 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 26 -56 207 26 minecraft:stone
execute if score #zs room matches 5 run fill -56 208 26 -56 208 26 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 30 -42 207 33 minecraft:stone
execute if score #zs room matches 5 run fill -44 208 30 -42 208 33 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 43 -48 207 44 minecraft:stone
execute if score #zs room matches 5 run fill -49 208 43 -48 208 44 minecraft:podzol
execute if score #zs room matches 5 positioned -35 201 55 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 5 positioned -44 201 38 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 5 positioned -42 204 45 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 5 positioned -43 201 53 run function rlk:room/prop/f_ruin_a
execute if score #zs room matches 5 positioned -37 201 52 run function rlk:room/prop/f_stump
execute if score #zs room matches 5 positioned -33 201 53 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 5 positioned -56 203 30 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 5 positioned -28 201 48 run function rlk:room/prop/f_stump
execute if score #zs room matches 5 positioned -48 201 31 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 5 positioned -51 201 34 run function rlk:room/prop/f_bush_b
execute if score #zs room matches 5 positioned -25 201 43 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -51 201 55 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned -43 204 44 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -33 201 47 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -57 202 24 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -58 203 32 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -34 201 47 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -43 201 24 run function rlk:room/prop/f_moss
execute if score #zs room matches 5 positioned -57 201 37 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -25 201 52 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned -56 203 31 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned -44 201 52 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -47 201 55 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned -44 202 49 run function rlk:room/prop/f_petal
execute if score #zs room matches 5 positioned -24 201 51 run function rlk:room/prop/f_flower
execute if score #zs room matches 6 positioned -56 201 52 run function rlk:room/prop/f_tree_a
return 6
