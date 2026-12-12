# 구역 건설 (normal2_6, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 0 20 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 39 201 0 39 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 0 38 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 19 38 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 21 201 1 38 208 18 minecraft:air
execute if score #zs room matches 2 run fill 21 209 1 38 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 31 200 5 33 200 8 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 20 206 3 20 206 7 minecraft:stone
execute if score #zs room matches 2 run fill 20 202 1 20 205 4 minecraft:cobblestone
execute if score #zs room matches 2 run fill 20 201 9 20 210 9 minecraft:oak_log
execute if score #zs room matches 2 run fill 20 209 2 20 210 6 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 203 6 39 205 6 minecraft:moss_block
execute if score #zs room matches 2 run fill 39 206 0 39 206 1 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 39 203 9 39 203 10 minecraft:cobblestone
execute if score #zs room matches 2 run fill 39 209 8 39 210 12 minecraft:stone
execute if score #zs room matches 2 run fill 39 210 10 39 210 10 minecraft:stone
execute if score #zs room matches 2 run fill 39 206 8 39 207 9 minecraft:moss_block
execute if score #zs room matches 2 run fill 21 201 0 21 210 0 minecraft:oak_log
execute if score #zs room matches 2 run fill 22 207 0 25 208 0 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 31 210 0 33 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 29 203 0 33 206 0 minecraft:stone
execute if score #zs room matches 2 run fill 34 208 0 35 210 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill 35 202 19 39 203 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 24 201 19 24 210 19 minecraft:oak_log
execute if score #zs room matches 2 run fill 28 201 19 28 210 19 minecraft:oak_log
execute if score #zs room matches 2 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 0 38 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 19 38 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 1 38 210 18 minecraft:air
execute if score #zs room matches 2 run fill 22 201 3 23 201 4 minecraft:podzol
execute if score #zs room matches 2 run fill 21 201 4 21 201 8 minecraft:podzol
execute if score #zs room matches 2 run fill 23 201 5 23 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill 24 201 6 25 201 6 minecraft:podzol
execute if score #zs room matches 2 run fill 25 201 7 25 201 9 minecraft:podzol
execute if score #zs room matches 2 run fill 22 201 8 22 201 9 minecraft:podzol
execute if score #zs room matches 2 run fill 23 201 9 24 201 9 minecraft:podzol
execute if score #zs room matches 2 run fill 22 201 5 22 201 7 minecraft:dirt
execute if score #zs room matches 2 run fill 22 202 5 22 202 7 minecraft:podzol
execute if score #zs room matches 2 run fill 23 201 6 23 201 8 minecraft:dirt
execute if score #zs room matches 2 run fill 23 202 6 23 202 8 minecraft:podzol
execute if score #zs room matches 2 run fill 24 201 7 24 201 8 minecraft:dirt
execute if score #zs room matches 2 run fill 24 202 7 24 202 8 minecraft:podzol
execute if score #zs room matches 2 run fill 30 186 15 39 199 19 minecraft:stone
execute if score #zs room matches 3 run fill 31 186 16 38 186 18 minecraft:moss_block
execute if score #zs room matches 3 run fill 31 187 16 38 188 18 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 31 189 16 38 201 18 minecraft:air
execute if score #zs room matches 3 positioned 36 201 4 run function rlk:room/prop/f_ruin_a
execute if score #zs room matches 3 positioned 23 201 14 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned 38 201 11 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned 32 201 5 run function rlk:room/prop/f_flower
execute if score #zs room matches 3 positioned 38 201 14 run function rlk:room/prop/f_moss
execute if score #zs room matches 4 positioned 24 201 16 run function rlk:room/prop/f_tree_a
return 4
