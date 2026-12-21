# 구역 건설 (levelup4_5, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 40 19 200 59 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 40 0 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 19 201 40 19 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 40 18 209 40 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 59 18 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 41 18 208 58 minecraft:air
execute if score #zs room matches 2 run fill 1 209 41 18 209 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 16 200 47 18 200 50 minecraft:moss_block
execute if score #zs room matches 2 run fill 2 200 51 5 200 53 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 0 209 42 0 210 46 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 0 201 56 0 210 56 minecraft:oak_log
execute if score #zs room matches 2 run fill 0 210 54 0 210 55 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 209 47 19 210 47 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 201 40 19 210 40 minecraft:oak_log
execute if score #zs room matches 2 run fill 19 208 57 19 210 59 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 201 47 19 201 51 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 19 204 44 19 206 47 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 14 210 40 18 210 40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 206 40 1 207 40 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 15 205 40 17 205 40 minecraft:stone
execute if score #zs room matches 2 run fill 15 209 59 19 210 59 minecraft:moss_block
execute if score #zs room matches 2 run fill 5 210 59 8 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 10 204 59 15 207 59 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 2 207 59 7 209 59 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 210 40 0 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 40 19 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 40 18 210 40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 59 18 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 41 18 210 58 minecraft:air
execute if score #zs room matches 2 run fill 15 201 54 17 201 54 minecraft:podzol
execute if score #zs room matches 2 run fill 12 201 55 14 201 55 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 55 18 201 55 minecraft:podzol
execute if score #zs room matches 2 run fill 11 201 56 12 201 57 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 56 18 201 57 minecraft:podzol
execute if score #zs room matches 2 run fill 11 201 58 11 201 58 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 55 15 201 58 minecraft:dirt
execute if score #zs room matches 2 run fill 15 202 55 15 202 58 minecraft:podzol
execute if score #zs room matches 2 run fill 13 201 56 14 201 58 minecraft:dirt
execute if score #zs room matches 2 run fill 13 202 56 14 202 58 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 56 17 201 58 minecraft:dirt
execute if score #zs room matches 2 run fill 16 202 56 17 202 58 minecraft:podzol
execute if score #zs room matches 2 run fill 12 201 58 12 201 58 minecraft:dirt
execute if score #zs room matches 2 run fill 12 202 58 12 202 58 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 58 18 201 58 minecraft:dirt
execute if score #zs room matches 2 run fill 18 202 58 18 202 58 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 50 4 206 50 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 3 207 50 4 207 50 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 49 4 206 49 minecraft:stone
execute if score #zs room matches 2 run fill 3 207 49 4 207 49 minecraft:podzol
execute if score #zs room matches 2 positioned 15 201 46 run function rlk:room/prop/f_stump
execute if score #zs room matches 2 positioned 11 201 46 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 1 201 44 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned 10 201 55 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned 9 201 48 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 3 201 43 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 14 201 44 run function rlk:room/prop/f_petal
execute if score #zs room matches 3 positioned 4 201 55 run function rlk:room/prop/f_tree_a
return 3
