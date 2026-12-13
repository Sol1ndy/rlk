# 구역 건설 (first10_4, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 20 59 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 20 40 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 59 201 20 59 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 41 201 20 58 209 20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 41 201 21 58 208 39 minecraft:air
execute if score #zs room matches 1 run fill 41 209 21 58 209 39 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 40 200 40 59 200 59 minecraft:podzol
execute if score #zs room matches 2 run fill 40 201 40 40 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 59 201 40 59 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 41 201 59 58 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 41 201 40 58 208 58 minecraft:air
execute if score #zs room matches 2 run fill 41 209 40 58 209 58 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 46 200 30 49 200 33 minecraft:moss_block
execute if score #zs room matches 3 run fill 45 200 43 48 200 45 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill 56 200 54 57 200 56 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill 45 200 38 49 200 41 minecraft:moss_block
execute if score #zs room matches 3 run fill 40 201 21 40 210 21 minecraft:oak_log
execute if score #zs room matches 3 run fill 40 208 26 40 210 29 minecraft:stone
execute if score #zs room matches 3 run fill 40 203 37 40 205 37 minecraft:moss_block
execute if score #zs room matches 3 run fill 40 206 21 40 209 24 minecraft:moss_block
execute if score #zs room matches 3 run fill 40 209 32 40 210 32 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 59 207 37 59 210 37 minecraft:stone
execute if score #zs room matches 3 run fill 59 209 25 59 210 25 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 59 201 29 59 210 29 minecraft:oak_log
execute if score #zs room matches 3 run fill 41 201 20 41 202 20 minecraft:moss_block
execute if score #zs room matches 3 run fill 50 201 20 50 210 20 minecraft:oak_log
execute if score #zs room matches 3 run fill 54 201 20 54 210 20 minecraft:oak_log
execute if score #zs room matches 3 run fill 40 201 45 40 210 45 minecraft:oak_log
execute if score #zs room matches 3 run fill 40 202 49 40 203 54 minecraft:moss_block
execute if score #zs room matches 3 run fill 40 206 43 40 209 45 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 50 40 201 50 minecraft:cobblestone
execute if score #zs room matches 3 run fill 40 208 49 40 208 51 minecraft:moss_block
execute if score #zs room matches 3 run fill 59 210 56 59 210 58 minecraft:moss_block
execute if score #zs room matches 3 run fill 59 206 41 59 206 45 minecraft:moss_block
execute if score #zs room matches 3 run fill 59 210 53 59 210 57 minecraft:cobblestone
execute if score #zs room matches 3 run fill 59 204 49 59 204 53 minecraft:moss_block
execute if score #zs room matches 3 run fill 59 210 57 59 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 59 210 53 59 210 56 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 54 209 59 54 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 48 202 59 53 203 59 minecraft:stone
execute if score #zs room matches 3 run fill 43 202 59 48 204 59 minecraft:moss_block
execute if score #zs room matches 3 run fill 40 210 20 40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 41 210 20 58 210 20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 41 210 21 58 210 39 minecraft:air
execute if score #zs room matches 3 run fill 40 210 40 40 210 59 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 59 210 40 59 210 59 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 41 210 59 58 210 59 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 41 210 40 58 210 58 minecraft:air
execute if score #zs room matches 3 run fill 55 201 31 58 201 36 minecraft:podzol
execute if score #zs room matches 3 run fill 54 201 32 54 201 35 minecraft:podzol
execute if score #zs room matches 3 run fill 53 201 33 53 201 35 minecraft:podzol
execute if score #zs room matches 3 run fill 58 201 37 58 201 39 minecraft:podzol
execute if score #zs room matches 3 run fill 46 201 48 48 201 51 minecraft:podzol
execute if score #zs room matches 3 run fill 49 201 49 49 201 51 minecraft:podzol
execute if score #zs room matches 3 run fill 50 201 51 51 201 52 minecraft:podzol
execute if score #zs room matches 3 run fill 46 201 52 46 201 57 minecraft:podzol
execute if score #zs room matches 3 run fill 51 201 53 51 201 57 minecraft:podzol
execute if score #zs room matches 3 run fill 45 201 56 45 201 57 minecraft:podzol
execute if score #zs room matches 3 run fill 50 201 56 50 201 57 minecraft:podzol
execute if score #zs room matches 3 run fill 47 201 57 49 201 58 minecraft:podzol
execute if score #zs room matches 3 run fill 47 201 52 49 201 56 minecraft:dirt
execute if score #zs room matches 3 run fill 47 202 52 49 202 56 minecraft:podzol
execute if score #zs room matches 3 run fill 50 201 53 50 201 55 minecraft:dirt
execute if score #zs room matches 3 run fill 50 202 53 50 202 55 minecraft:podzol
execute if score #zs room matches 3 run fill 52 201 48 54 205 48 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 52 206 48 54 206 48 minecraft:podzol
execute if score #zs room matches 3 run fill 52 201 49 53 205 49 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 52 206 49 53 206 49 minecraft:podzol
execute if score #zs room matches 3 run fill 51 201 30 51 205 32 minecraft:stone
execute if score #zs room matches 3 run fill 51 206 30 51 206 32 minecraft:podzol
execute if score #zs room matches 3 run fill 50 201 31 50 205 31 minecraft:stone
execute if score #zs room matches 3 run fill 50 206 31 50 206 31 minecraft:podzol
execute if score #zs room matches 3 run fill 52 201 31 52 205 31 minecraft:stone
execute if score #zs room matches 3 run fill 52 206 31 52 206 31 minecraft:podzol
execute if score #zs room matches 3 run fill 53 201 47 54 205 47 minecraft:stone
execute if score #zs room matches 3 run fill 53 206 47 54 206 47 minecraft:podzol
execute if score #zs room matches 3 run fill 42 201 24 42 206 27 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 42 207 24 42 207 27 minecraft:podzol
execute if score #zs room matches 3 run fill 41 201 26 41 206 27 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 41 207 26 41 207 27 minecraft:podzol
execute if score #zs room matches 3 run fill 41 201 24 41 206 25 minecraft:stone
execute if score #zs room matches 3 run fill 41 207 24 41 207 25 minecraft:podzol
execute if score #zs room matches 3 positioned 48 201 47 run function rlk:room/prop/f_stump
execute if score #zs room matches 3 positioned 45 201 33 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 3 positioned 54 201 46 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned 49 201 31 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned 56 201 58 run function rlk:room/prop/f_petal
execute if score #zs room matches 3 positioned 48 201 33 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned 57 201 58 run function rlk:room/prop/f_petal
execute if score #zs room matches 3 positioned 44 201 54 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned 52 201 39 run function rlk:room/prop/f_moss
execute if score #zs room matches 3 positioned 42 201 31 run function rlk:room/prop/f_petal
execute if score #zs room matches 3 positioned 41 201 28 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned 42 201 50 run function rlk:room/prop/f_flower
execute if score #zs room matches 3 positioned 47 201 32 run function rlk:room/prop/f_flower
execute if score #zs room matches 3 positioned 54 201 41 run function rlk:room/prop/f_flower
execute if score #zs room matches 4 positioned 45 201 27 run function rlk:room/prop/f_tree_b
return 4
