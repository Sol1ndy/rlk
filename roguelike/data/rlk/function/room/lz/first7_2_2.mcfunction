# 구역 건설 (first7_2, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 0 20 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 39 201 0 39 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 0 38 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 19 38 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 21 201 1 38 208 18 minecraft:air
execute if score #zs room matches 2 run fill 21 209 1 38 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 21 200 8 23 200 10 minecraft:moss_block
execute if score #zs room matches 2 run fill 24 200 11 28 200 14 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 210 0 20 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 210 5 20 210 10 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 202 10 20 203 15 minecraft:stone
execute if score #zs room matches 2 run fill 20 203 6 20 203 9 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 210 11 20 210 13 minecraft:stone
execute if score #zs room matches 2 run fill 39 209 4 39 210 5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 209 6 39 210 8 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 39 209 6 39 210 10 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 209 13 39 210 15 minecraft:moss_block
execute if score #zs room matches 2 run fill 39 201 0 39 202 0 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 21 202 0 26 204 0 minecraft:moss_block
execute if score #zs room matches 2 run fill 24 210 0 24 210 0 minecraft:moss_block
execute if score #zs room matches 2 run fill 36 206 0 38 209 0 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 29 204 0 30 207 0 minecraft:stone
execute if score #zs room matches 2 run fill 24 210 0 29 210 0 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 29 209 19 31 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 32 201 19 37 202 19 minecraft:stone
execute if score #zs room matches 2 run fill 31 206 19 31 207 19 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 0 38 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 19 38 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 1 38 210 18 minecraft:air
execute if score #zs room matches 2 run fill 22 201 1 22 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill 30 201 1 30 201 2 minecraft:podzol
execute if score #zs room matches 2 run fill 23 201 3 25 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill 26 201 4 26 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill 27 201 5 30 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill 26 201 15 33 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill 24 201 16 25 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill 33 201 16 34 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill 23 201 1 24 201 2 minecraft:dirt
execute if score #zs room matches 2 run fill 23 202 1 24 202 2 minecraft:podzol
execute if score #zs room matches 2 run fill 28 201 1 29 201 1 minecraft:dirt
execute if score #zs room matches 2 run fill 28 202 1 29 202 1 minecraft:podzol
execute if score #zs room matches 2 run fill 25 201 2 25 201 2 minecraft:dirt
execute if score #zs room matches 2 run fill 25 202 2 25 202 2 minecraft:podzol
execute if score #zs room matches 2 run fill 29 201 2 29 201 4 minecraft:dirt
execute if score #zs room matches 2 run fill 29 202 2 29 202 4 minecraft:podzol
execute if score #zs room matches 2 run fill 26 201 3 26 201 3 minecraft:dirt
execute if score #zs room matches 2 run fill 26 202 3 26 202 3 minecraft:podzol
execute if score #zs room matches 2 run fill 27 201 4 28 201 4 minecraft:dirt
execute if score #zs room matches 2 run fill 27 202 4 28 202 4 minecraft:podzol
execute if score #zs room matches 2 run fill 26 201 16 32 201 17 minecraft:dirt
execute if score #zs room matches 2 run fill 26 202 16 32 202 17 minecraft:podzol
execute if score #zs room matches 2 run fill 26 201 18 26 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill 26 202 18 26 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill 25 201 1 27 202 1 minecraft:dirt
execute if score #zs room matches 2 run fill 25 203 1 27 203 1 minecraft:podzol
execute if score #zs room matches 2 run fill 26 201 2 28 202 2 minecraft:dirt
execute if score #zs room matches 2 run fill 26 203 2 28 203 2 minecraft:podzol
execute if score #zs room matches 2 run fill 27 201 3 28 202 3 minecraft:dirt
execute if score #zs room matches 2 run fill 27 203 3 28 203 3 minecraft:podzol
execute if score #zs room matches 2 run fill 30 201 3 31 207 4 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 30 208 3 31 208 4 minecraft:podzol
execute if score #zs room matches 2 run fill 30 201 18 32 207 18 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 30 208 18 32 208 18 minecraft:podzol
execute if score #zs room matches 2 run fill 27 201 18 29 207 18 minecraft:stone
execute if score #zs room matches 2 run fill 27 208 18 29 208 18 minecraft:podzol
execute if score #zs room matches 2 positioned 28 202 15 run function rlk:room/prop/f_stump
execute if score #zs room matches 2 positioned 37 201 1 run function rlk:room/prop/f_bush_b
execute if score #zs room matches 2 positioned 33 201 6 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned 23 201 8 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned 28 201 14 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 32 201 13 run function rlk:room/prop/f_flower
return 3
