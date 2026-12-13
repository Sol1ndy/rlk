# 구역 건설 (levelup7_7, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 20 59 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 20 59 210 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 41 201 21 58 210 38 minecraft:air
execute if score #zs room matches 3 run fill 41 209 21 58 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 45 200 35 47 200 36 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 48 200 25 51 200 27 minecraft:coarse_dirt
execute if score #zs room matches 6 run fill 51 200 35 52 200 38 minecraft:moss_block
execute if score #zs room matches 7 run fill 40 201 21 40 210 21 minecraft:oak_log
execute if score #zs room matches 7 run fill 40 208 26 40 208 27 minecraft:mossy_stone_bricks
execute if score #zs room matches 7 run fill 40 203 25 40 205 25 minecraft:mossy_stone_bricks
execute if score #zs room matches 7 run fill 40 205 28 40 208 33 minecraft:moss_block
execute if score #zs room matches 7 run fill 40 204 37 40 206 39 minecraft:mossy_stone_bricks
execute if score #zs room matches 7 run fill 59 203 21 59 203 22 minecraft:cobblestone
execute if score #zs room matches 7 run fill 59 209 28 59 210 33 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 7 run fill 59 207 30 59 207 35 minecraft:moss_block
execute if score #zs room matches 7 run fill 59 201 31 59 210 31 minecraft:oak_log
execute if score #zs room matches 7 run fill 59 208 20 59 209 22 minecraft:cobblestone
execute if score #zs room matches 7 run fill 59 208 25 59 209 26 minecraft:cobblestone
execute if score #zs room matches 7 run fill 54 206 20 56 206 20 minecraft:stone
execute if score #zs room matches 7 run fill 55 202 20 59 202 20 minecraft:moss_block
execute if score #zs room matches 7 run fill 47 207 20 49 208 20 minecraft:mossy_stone_bricks
execute if score #zs room matches 7 run fill 50 209 20 54 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 7 run fill 49 201 20 52 201 20 minecraft:moss_block
execute if score #zs room matches 7 run fill 52 206 39 54 207 39 minecraft:stone
execute if score #zs room matches 7 run fill 50 208 39 51 209 39 minecraft:stone
execute if score #zs room matches 7 run fill 54 209 39 59 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 7 run fill 50 204 39 52 204 39 minecraft:cobblestone
execute if score #zs room matches 7 run fill 46 210 39 50 210 39 minecraft:stone
execute if score #zs room matches 7 run fill 56 201 30 58 201 38 minecraft:podzol
execute if score #zs room matches 7 run fill 55 201 31 55 201 38 minecraft:podzol
execute if score #zs room matches 7 run fill 41 201 33 43 201 38 minecraft:podzol
execute if score #zs room matches 7 run fill 44 201 34 44 201 38 minecraft:podzol
execute if score #zs room matches 7 run fill 53 201 35 54 201 37 minecraft:podzol
execute if score #zs room matches 7 run fill 54 201 38 54 201 38 minecraft:podzol
execute if score #zs room matches 7 run fill 46 201 37 50 205 38 minecraft:stone
execute if score #zs room matches 7 run fill 46 206 37 50 206 38 minecraft:podzol
execute if score #zs room matches 7 positioned 52 201 35 run function rlk:room/prop/f_flower
execute if score #zs room matches 7 positioned 46 201 22 run function rlk:room/prop/f_moss
execute if score #zs room matches 7 positioned 43 202 34 run function rlk:room/prop/f_flower
execute if score #zs room matches 7 positioned 46 201 24 run function rlk:room/prop/f_grass
execute if score #zs room matches 7 positioned 58 201 29 run function rlk:room/prop/f_flower
execute if score #zs room matches 7 positioned 57 201 24 run function rlk:room/prop/f_grass
execute if score #zs room matches 8 positioned 43 201 30 run function rlk:room/prop/f_tree_a
execute if score #zs room matches 8 positioned 43 201 27 run function rlk:room/prop/f_tree_a
return 8
