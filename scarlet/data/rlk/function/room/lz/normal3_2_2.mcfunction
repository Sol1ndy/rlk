# 구역 건설 (normal3_2, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 19 201 20 19 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 20 18 209 20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 39 18 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 21 18 208 38 minecraft:air
execute if score #zs room matches 2 run fill 1 209 21 18 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 7 200 31 10 200 33 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 210 21 0 210 26 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 203 25 0 206 26 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 24 0 210 24 minecraft:oak_log
execute if score #zs room matches 2 run fill 0 209 27 0 210 27 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 204 31 19 207 31 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 209 30 19 210 32 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 206 34 19 206 39 minecraft:stone
execute if score #zs room matches 2 run fill 9 208 20 11 208 20 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 3 209 20 7 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 6 208 20 8 210 20 minecraft:moss_block
execute if score #zs room matches 2 run fill 6 203 20 10 204 20 minecraft:stone
execute if score #zs room matches 2 run fill 19 202 20 19 204 20 minecraft:stone
execute if score #zs room matches 2 run fill 4 207 20 9 209 20 minecraft:stone
execute if score #zs room matches 2 run fill 0 203 39 5 203 39 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 1 201 39 1 210 39 minecraft:oak_log
execute if score #zs room matches 2 run fill 3 201 39 3 210 39 minecraft:oak_log
execute if score #zs room matches 2 run fill 2 210 39 6 210 39 minecraft:stone
execute if score #zs room matches 2 run fill 2 210 39 5 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 5 205 39 7 207 39 minecraft:stone
execute if score #zs room matches 2 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 20 18 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 39 18 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 21 18 210 38 minecraft:air
execute if score #zs room matches 2 run fill 3 201 21 3 201 25 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 26 5 201 26 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 27 4 201 27 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 28 2 201 28 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 21 2 201 27 minecraft:dirt
execute if score #zs room matches 2 run fill 2 202 21 2 202 27 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 26 1 201 27 minecraft:dirt
execute if score #zs room matches 2 run fill 1 202 26 1 202 27 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 26 3 201 26 minecraft:dirt
execute if score #zs room matches 2 run fill 3 202 26 3 202 26 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 21 1 202 25 minecraft:dirt
execute if score #zs room matches 2 run fill 1 203 21 1 203 25 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 37 7 205 37 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 5 206 37 7 206 37 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 38 7 205 38 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 6 206 38 7 206 38 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 38 5 205 38 minecraft:stone
execute if score #zs room matches 2 run fill 5 206 38 5 206 38 minecraft:podzol
execute if score #zs room matches 2 positioned 3 201 30 run function rlk:room/prop/f_stump
execute if score #zs room matches 2 positioned 11 201 25 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 17 201 34 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 13 201 30 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 6 201 22 run function rlk:room/prop/f_moss
execute if score #zs room matches 3 positioned 3 201 35 run function rlk:room/prop/f_tree_a
return 3
