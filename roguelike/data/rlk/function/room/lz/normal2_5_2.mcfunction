# 구역 건설 (normal2_5, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 39 201 -20 39 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 -20 38 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 -1 38 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 21 201 -19 38 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -19 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 21 200 -11 22 200 -10 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 27 200 -11 30 200 -9 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 21 200 -8 23 200 -5 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 20 201 -9 20 202 -8 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 202 -20 20 204 -18 minecraft:cobblestone
execute if score #zs room matches 2 run fill 20 201 -11 20 210 -11 minecraft:oak_log
execute if score #zs room matches 2 run fill 20 209 -14 20 210 -11 minecraft:stone
execute if score #zs room matches 2 run fill 39 201 -15 39 202 -11 minecraft:stone
execute if score #zs room matches 2 run fill 39 201 -1 39 204 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 39 210 -8 39 210 -4 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 205 -9 39 205 -5 minecraft:moss_block
execute if score #zs room matches 2 run fill 28 210 -20 33 210 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 33 206 -20 36 207 -20 minecraft:stone
execute if score #zs room matches 2 run fill 22 202 -20 27 202 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 201 -20 25 202 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 37 205 -20 38 206 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 33 203 -20 37 204 -20 minecraft:stone
execute if score #zs room matches 2 run fill 24 201 -1 24 202 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 33 207 -1 38 208 -1 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 23 210 -1 27 210 -1 minecraft:stone
execute if score #zs room matches 2 run fill 21 203 -1 25 206 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 22 201 -1 22 210 -1 minecraft:oak_log
execute if score #zs room matches 2 run fill 22 209 -1 26 210 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -20 38 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -19 38 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 30 201 -19 32 201 -19 minecraft:podzol
execute if score #zs room matches 2 run fill 34 201 -19 36 201 -19 minecraft:podzol
execute if score #zs room matches 2 run fill 29 201 -18 30 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 36 201 -18 37 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 29 201 -16 29 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 37 201 -16 37 201 -14 minecraft:podzol
execute if score #zs room matches 2 run fill 30 201 -15 34 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 36 201 -15 36 201 -14 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 -14 35 201 -14 minecraft:podzol
execute if score #zs room matches 2 run fill 38 201 -8 38 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 -6 37 201 -6 minecraft:podzol
execute if score #zs room matches 2 run fill 31 201 -5 34 201 -5 minecraft:podzol
execute if score #zs room matches 2 run fill 31 201 -4 32 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 33 201 -19 33 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill 33 202 -19 33 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 31 201 -18 32 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill 31 202 -18 32 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 34 201 -18 35 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill 34 202 -18 35 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 30 201 -16 30 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill 30 202 -16 30 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 36 201 -16 36 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill 36 202 -16 36 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 -15 35 201 -15 minecraft:dirt
execute if score #zs room matches 2 run fill 35 202 -15 35 202 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 38 201 -6 38 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 38 202 -6 38 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 -5 37 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 35 202 -5 37 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 33 201 -4 34 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 33 202 -4 34 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 30 201 -2 30 207 -2 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 30 208 -2 30 208 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 28 201 -2 29 207 -2 minecraft:stone
execute if score #zs room matches 2 run fill 28 208 -2 29 208 -2 minecraft:podzol
execute if score #zs room matches 2 positioned 29 202 -17 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 2 positioned 21 201 -3 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 22 201 -12 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 26 201 -12 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned 30 201 -12 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 30 201 -9 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned 22 201 -9 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned 24 201 -17 run function rlk:room/prop/f_tree_a
return 3
