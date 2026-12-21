# 구역 건설 (first11_2, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 19 201 20 19 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 20 18 209 20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 39 18 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 21 18 208 38 minecraft:air
execute if score #zs room matches 2 run fill 1 209 21 18 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 16 200 22 18 200 24 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 9 200 29 10 200 32 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 0 206 32 0 207 32 minecraft:stone
execute if score #zs room matches 2 run fill 0 209 36 0 210 38 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 207 34 0 210 39 minecraft:stone
execute if score #zs room matches 2 run fill 0 204 30 0 205 32 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 204 21 0 206 22 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 0 210 22 0 210 25 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 201 23 19 202 28 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 25 19 201 28 minecraft:stone
execute if score #zs room matches 2 run fill 19 202 33 19 203 37 minecraft:stone
execute if score #zs room matches 2 run fill 19 208 30 19 210 30 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 6 206 20 6 206 20 minecraft:stone
execute if score #zs room matches 2 run fill 4 201 20 4 210 20 minecraft:oak_log
execute if score #zs room matches 2 run fill 5 209 20 6 210 20 minecraft:moss_block
execute if score #zs room matches 2 run fill 11 201 20 14 203 20 minecraft:stone
execute if score #zs room matches 2 run fill 5 209 20 9 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 15 203 20 18 205 20 minecraft:stone
execute if score #zs room matches 2 run fill 12 209 39 13 210 39 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 207 39 1 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 39 6 201 39 minecraft:moss_block
execute if score #zs room matches 2 run fill 12 201 39 16 202 39 minecraft:cobblestone
execute if score #zs room matches 2 run fill 11 209 39 11 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 11 206 39 11 206 39 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 20 18 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 39 18 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 21 18 210 38 minecraft:air
execute if score #zs room matches 2 run fill 6 201 35 13 201 35 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 36 6 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 13 201 36 13 201 36 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 37 5 201 37 minecraft:podzol
execute if score #zs room matches 2 run fill 14 201 37 14 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 36 12 201 38 minecraft:dirt
execute if score #zs room matches 2 run fill 7 202 36 12 202 38 minecraft:podzol
execute if score #zs room matches 2 run fill 13 201 37 13 201 38 minecraft:dirt
execute if score #zs room matches 2 run fill 13 202 37 13 202 38 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 30 1 205 31 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 206 30 1 206 31 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 26 1 205 29 minecraft:stone
execute if score #zs room matches 2 run fill 1 206 26 1 206 29 minecraft:podzol
execute if score #zs room matches 2 positioned 18 201 36 run function rlk:room/prop/f_stump
execute if score #zs room matches 2 positioned 4 201 30 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 2 positioned 5 201 26 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 2 positioned 15 201 23 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 11 202 35 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 4 201 36 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 17 201 24 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned 4 201 25 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 18 201 32 run function rlk:room/prop/f_grass
return 3
