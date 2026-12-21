# 구역 건설 (levelup0_6, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 2 run fill 40 201 39 58 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 40 201 21 58 208 38 minecraft:air
execute if score #zs room matches 2 run fill 40 209 21 58 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 52 200 24 54 200 27 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 21 200 32 24 200 34 minecraft:moss_block
execute if score #zs room matches 3 run fill 46 200 26 47 200 28 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 20 209 20 20 210 23 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 20 209 25 20 210 29 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill 20 201 33 20 210 33 minecraft:oak_log
execute if score #zs room matches 3 run fill 37 209 20 39 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 21 209 20 25 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 25 205 20 30 205 20 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill 25 207 20 25 207 20 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill 35 203 20 38 205 20 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill 34 201 20 34 210 20 minecraft:oak_log
execute if score #zs room matches 3 run fill 30 210 39 33 210 39 minecraft:cobblestone
execute if score #zs room matches 3 run fill 25 201 39 27 201 39 minecraft:moss_block
execute if score #zs room matches 3 run fill 39 210 39 39 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 59 206 30 59 209 32 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill 59 201 32 59 201 32 minecraft:moss_block
execute if score #zs room matches 3 run fill 59 210 28 59 210 32 minecraft:stone
execute if score #zs room matches 3 run fill 59 209 29 59 209 29 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill 59 210 31 59 210 35 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 47 202 20 52 202 20 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill 52 201 20 52 210 20 minecraft:oak_log
execute if score #zs room matches 3 run fill 53 203 20 58 205 20 minecraft:stone
execute if score #zs room matches 3 run fill 44 210 20 45 210 20 minecraft:stone
execute if score #zs room matches 3 run fill 51 203 39 54 204 39 minecraft:moss_block
execute if score #zs room matches 3 run fill 46 201 39 46 210 39 minecraft:oak_log
execute if score #zs room matches 3 run fill 41 210 39 45 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 21 210 20 39 210 20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 21 210 39 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 21 210 21 39 210 38 minecraft:air
execute if score #zs room matches 3 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 40 210 20 58 210 20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 40 210 39 58 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 40 210 21 58 210 38 minecraft:air
execute if score #zs room matches 3 run fill 34 201 25 34 201 27 minecraft:podzol
execute if score #zs room matches 3 run fill 35 201 26 35 201 32 minecraft:podzol
execute if score #zs room matches 3 run fill 57 201 27 58 201 37 minecraft:podzol
execute if score #zs room matches 3 run fill 26 201 28 33 201 28 minecraft:podzol
execute if score #zs room matches 3 run fill 26 201 29 26 201 30 minecraft:podzol
execute if score #zs room matches 3 run fill 27 201 30 34 201 30 minecraft:podzol
execute if score #zs room matches 3 run fill 56 201 33 56 201 37 minecraft:podzol
execute if score #zs room matches 3 run fill 34 201 28 34 201 29 minecraft:dirt
execute if score #zs room matches 3 run fill 34 202 28 34 202 29 minecraft:podzol
execute if score #zs room matches 3 run fill 27 201 29 33 201 29 minecraft:dirt
execute if score #zs room matches 3 run fill 27 202 29 33 202 29 minecraft:podzol
execute if score #zs room matches 3 run fill 38 201 38 42 207 38 minecraft:stone
execute if score #zs room matches 3 run fill 38 208 38 42 208 38 minecraft:podzol
execute if score #zs room matches 3 run fill 47 186 26 55 199 31 minecraft:stone
execute if score #zs room matches 4 run fill 26 186 32 33 199 39 minecraft:stone
execute if score #zs room matches 5 run fill 48 186 27 54 186 30 minecraft:moss_block
execute if score #zs room matches 5 run fill 48 187 27 54 188 30 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 48 189 27 54 201 30 minecraft:air
execute if score #zs room matches 5 run fill 27 186 33 32 186 38 minecraft:moss_block
execute if score #zs room matches 5 run fill 27 187 33 32 188 38 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 27 189 33 32 201 38 minecraft:air
execute if score #zs room matches 5 positioned 45 201 35 run function rlk:room/prop/f_ruin_a
execute if score #zs room matches 5 positioned 51 201 26 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 5 positioned 52 201 33 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 5 positioned 55 201 27 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 5 positioned 58 202 32 run function rlk:room/prop/f_log_z
execute if score #zs room matches 5 positioned 26 201 23 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 5 positioned 31 201 23 run function rlk:room/prop/f_log_x
execute if score #zs room matches 5 positioned 34 201 31 run function rlk:room/prop/f_stump
execute if score #zs room matches 5 positioned 33 201 33 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 58 202 35 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 54 201 30 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 29 201 31 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 43 201 22 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 24 201 38 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 37 201 35 run function rlk:room/prop/f_flower
execute if score #zs room matches 5 positioned 54 201 22 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 57 201 38 run function rlk:room/prop/f_grass
execute if score #zs room matches 5 positioned 22 201 35 run function rlk:room/prop/f_grass
return 6
