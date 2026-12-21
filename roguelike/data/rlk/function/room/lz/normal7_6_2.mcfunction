# 구역 건설 (normal7_6, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 20 20 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 20 39 209 20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 39 39 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 21 201 21 39 208 38 minecraft:air
execute if score #zs room matches 2 run fill 21 209 21 39 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 40 200 20 59 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill 59 201 20 59 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 40 201 20 58 209 20 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 40 201 39 58 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 40 201 21 58 208 38 minecraft:air
execute if score #zs room matches 3 run fill 40 209 21 58 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 24 42 200 27 minecraft:moss_block
execute if score #zs room matches 3 run fill 40 200 22 41 200 23 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 20 208 28 20 210 30 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill 20 201 24 20 210 24 minecraft:oak_log
execute if score #zs room matches 3 run fill 20 201 23 20 210 23 minecraft:oak_log
execute if score #zs room matches 3 run fill 28 201 20 28 210 20 minecraft:oak_log
execute if score #zs room matches 3 run fill 36 203 20 38 203 20 minecraft:moss_block
execute if score #zs room matches 3 run fill 27 201 20 27 210 20 minecraft:oak_log
execute if score #zs room matches 3 run fill 35 210 39 39 210 39 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill 34 210 39 37 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 26 210 39 31 210 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill 31 202 39 36 204 39 minecraft:moss_block
execute if score #zs room matches 4 run fill 59 201 20 59 203 20 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 59 204 31 59 206 33 minecraft:cobblestone
execute if score #zs room matches 4 run fill 59 204 23 59 204 26 minecraft:stone
execute if score #zs room matches 4 run fill 48 202 20 51 205 20 minecraft:moss_block
execute if score #zs room matches 4 run fill 44 210 20 45 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 58 201 20 58 210 20 minecraft:oak_log
execute if score #zs room matches 4 run fill 48 204 20 49 205 20 minecraft:moss_block
execute if score #zs room matches 4 run fill 52 206 39 57 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 43 206 39 48 206 39 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 47 204 39 52 207 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill 46 202 39 51 204 39 minecraft:stone
execute if score #zs room matches 4 run fill 56 209 39 57 210 39 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 20 39 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 39 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 21 39 210 38 minecraft:air
execute if score #zs room matches 4 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 20 58 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 39 58 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 21 58 210 38 minecraft:air
execute if score #zs room matches 4 run fill 26 201 21 32 201 21 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 22 26 201 27 minecraft:podzol
execute if score #zs room matches 4 run fill 32 201 22 32 201 27 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 23 25 201 23 minecraft:podzol
execute if score #zs room matches 4 run fill 33 201 23 33 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill 56 201 23 58 201 24 minecraft:podzol
execute if score #zs room matches 4 run fill 55 201 24 55 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill 53 201 26 54 201 28 minecraft:podzol
execute if score #zs room matches 4 run fill 27 201 27 31 201 27 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 27 52 201 28 minecraft:podzol
execute if score #zs room matches 4 run fill 28 201 28 30 201 28 minecraft:podzol
execute if score #zs room matches 4 run fill 49 201 28 49 201 31 minecraft:podzol
execute if score #zs room matches 4 run fill 48 201 29 48 201 37 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 29 51 201 29 minecraft:podzol
execute if score #zs room matches 4 run fill 55 201 29 55 201 29 minecraft:podzol
execute if score #zs room matches 4 run fill 57 201 30 58 201 31 minecraft:podzol
execute if score #zs room matches 4 run fill 58 201 32 58 201 37 minecraft:podzol
execute if score #zs room matches 4 run fill 47 201 34 47 201 36 minecraft:podzol
execute if score #zs room matches 4 run fill 49 201 35 49 201 38 minecraft:podzol
execute if score #zs room matches 4 run fill 57 201 35 57 201 38 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 37 51 201 38 minecraft:podzol
execute if score #zs room matches 4 run fill 55 201 37 56 201 38 minecraft:podzol
execute if score #zs room matches 4 run fill 52 201 38 54 201 38 minecraft:podzol
execute if score #zs room matches 4 run fill 27 201 22 31 201 23 minecraft:dirt
execute if score #zs room matches 4 run fill 27 202 22 31 202 23 minecraft:podzol
execute if score #zs room matches 4 run fill 27 201 24 28 201 26 minecraft:dirt
execute if score #zs room matches 4 run fill 27 202 24 28 202 26 minecraft:podzol
execute if score #zs room matches 4 run fill 31 201 24 31 201 26 minecraft:dirt
execute if score #zs room matches 4 run fill 31 202 24 31 202 26 minecraft:podzol
execute if score #zs room matches 4 run fill 56 201 25 58 201 29 minecraft:dirt
execute if score #zs room matches 4 run fill 56 202 25 58 202 29 minecraft:podzol
execute if score #zs room matches 4 run fill 29 201 26 30 201 26 minecraft:dirt
execute if score #zs room matches 4 run fill 29 202 26 30 202 26 minecraft:podzol
execute if score #zs room matches 4 run fill 55 201 26 55 201 28 minecraft:dirt
execute if score #zs room matches 4 run fill 55 202 26 55 202 28 minecraft:podzol
execute if score #zs room matches 4 run fill 52 201 29 54 201 37 minecraft:dirt
execute if score #zs room matches 4 run fill 52 202 29 54 202 37 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 30 51 201 31 minecraft:dirt
execute if score #zs room matches 4 run fill 50 202 30 51 202 31 minecraft:podzol
execute if score #zs room matches 4 run fill 55 201 30 56 201 36 minecraft:dirt
execute if score #zs room matches 4 run fill 55 202 30 56 202 36 minecraft:podzol
execute if score #zs room matches 4 run fill 49 201 32 49 201 34 minecraft:dirt
execute if score #zs room matches 4 run fill 49 202 32 49 202 34 minecraft:podzol
execute if score #zs room matches 4 run fill 57 201 32 57 201 34 minecraft:dirt
execute if score #zs room matches 4 run fill 57 202 32 57 202 34 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 34 51 201 36 minecraft:dirt
execute if score #zs room matches 4 run fill 50 202 34 51 202 36 minecraft:podzol
execute if score #zs room matches 4 run fill 30 201 24 30 207 25 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 30 208 24 30 208 25 minecraft:podzol
execute if score #zs room matches 4 run fill 54 201 24 54 207 25 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 54 208 24 54 208 25 minecraft:podzol
execute if score #zs room matches 4 run fill 29 201 24 29 207 25 minecraft:stone
execute if score #zs room matches 4 run fill 29 208 24 29 208 25 minecraft:podzol
execute if score #zs room matches 4 run fill 53 201 24 53 207 25 minecraft:stone
execute if score #zs room matches 4 run fill 53 208 24 53 208 25 minecraft:podzol
execute if score #zs room matches 4 run fill 50 201 32 51 207 33 minecraft:stone
execute if score #zs room matches 4 run fill 50 208 32 51 208 33 minecraft:podzol
execute if score #zs room matches 4 positioned 55 203 33 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 4 positioned 37 201 23 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 4 positioned 31 201 31 run function rlk:room/prop/f_stump
execute if score #zs room matches 4 positioned 41 201 25 run function rlk:room/prop/f_petal
execute if score #zs room matches 4 positioned 21 201 36 run function rlk:room/prop/f_moss
execute if score #zs room matches 4 positioned 57 203 34 run function rlk:room/prop/f_moss
execute if score #zs room matches 4 positioned 21 201 31 run function rlk:room/prop/f_petal
execute if score #zs room matches 4 positioned 48 202 31 run function rlk:room/prop/f_grass
execute if score #zs room matches 4 positioned 34 201 24 run function rlk:room/prop/f_grass
execute if score #zs room matches 4 positioned 40 201 29 run function rlk:room/prop/f_grass
execute if score #zs room matches 4 positioned 21 201 31 run function rlk:room/prop/f_petal
execute if score #zs room matches 4 positioned 33 201 33 run function rlk:room/prop/f_grass
execute if score #zs room matches 4 positioned 34 201 29 run function rlk:room/prop/f_grass
return 5
