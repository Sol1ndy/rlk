# 구역 건설 (levelup7_3, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 20 20 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 39 201 20 39 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 20 38 209 20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 39 38 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 21 201 21 38 208 38 minecraft:air
execute if score #zs room matches 2 run fill 21 209 21 38 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 21 200 25 24 200 26 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 23 200 32 25 200 35 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 20 209 27 20 209 29 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 20 209 30 20 210 33 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 201 31 20 210 31 minecraft:oak_log
execute if score #zs room matches 2 run fill 20 207 30 20 208 35 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 20 206 30 20 209 30 minecraft:stone
execute if score #zs room matches 2 run fill 39 209 34 39 210 38 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 201 26 39 210 26 minecraft:oak_log
execute if score #zs room matches 2 run fill 39 210 20 39 210 22 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 34 202 20 34 202 20 minecraft:moss_block
execute if score #zs room matches 2 run fill 28 202 20 32 202 20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 22 208 20 27 208 20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 21 209 20 25 209 20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 31 202 39 34 205 39 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 34 209 39 34 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 32 207 39 33 210 39 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 20 38 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 39 38 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 21 38 210 38 minecraft:air
execute if score #zs room matches 2 run fill 34 201 21 34 201 22 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 22 35 201 24 minecraft:podzol
execute if score #zs room matches 2 run fill 36 201 24 37 201 25 minecraft:podzol
execute if score #zs room matches 2 run fill 38 201 25 38 201 25 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 21 38 201 21 minecraft:dirt
execute if score #zs room matches 2 run fill 35 202 21 38 202 21 minecraft:podzol
execute if score #zs room matches 2 run fill 36 201 22 38 201 23 minecraft:dirt
execute if score #zs room matches 2 run fill 36 202 22 38 202 23 minecraft:podzol
execute if score #zs room matches 2 run fill 38 201 24 38 201 24 minecraft:dirt
execute if score #zs room matches 2 run fill 38 202 24 38 202 24 minecraft:podzol
execute if score #zs room matches 2 run fill 28 201 21 30 206 23 minecraft:stone
execute if score #zs room matches 2 run fill 28 207 21 30 207 23 minecraft:podzol
execute if score #zs room matches 2 run fill 33 201 23 34 207 24 minecraft:stone
execute if score #zs room matches 2 run fill 33 208 23 34 208 24 minecraft:podzol
execute if score #zs room matches 2 positioned 36 201 26 run function rlk:room/prop/f_log_z
execute if score #zs room matches 2 positioned 36 203 22 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned 25 201 36 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 23 201 32 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 26 201 27 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 34 201 28 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 32 201 33 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 38 201 37 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned 26 201 25 run function rlk:room/prop/f_tree_a
return 3
