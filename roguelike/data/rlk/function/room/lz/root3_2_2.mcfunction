# 구역 건설 (root3_2, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 39 201 -20 39 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 -20 38 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 -1 38 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 21 201 -19 38 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -19 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 31 200 -13 34 200 -11 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 31 200 -15 35 200 -12 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 27 200 -10 31 200 -8 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 20 207 -15 20 207 -10 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 201 -5 20 204 -2 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 20 208 -3 20 208 -1 minecraft:stone
execute if score #zs room matches 2 run fill 20 207 -14 20 208 -10 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 201 -4 20 204 -4 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 210 -14 20 210 -10 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 39 207 -15 39 210 -10 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 39 203 -9 39 206 -5 minecraft:cobblestone
execute if score #zs room matches 2 run fill 39 205 -19 39 207 -19 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 39 201 -16 39 210 -16 minecraft:oak_log
execute if score #zs room matches 2 run fill 39 202 -4 39 205 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 39 204 -10 39 205 -7 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 28 208 -20 32 210 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 30 209 -20 34 210 -20 minecraft:stone
execute if score #zs room matches 2 run fill 29 206 -20 29 207 -20 minecraft:stone
execute if score #zs room matches 2 run fill 36 209 -1 38 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 27 201 -1 27 210 -1 minecraft:oak_log
execute if score #zs room matches 2 run fill 25 208 -1 30 210 -1 minecraft:stone
execute if score #zs room matches 2 run fill 33 209 -1 37 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 28 209 -1 30 210 -1 minecraft:stone
execute if score #zs room matches 2 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -20 38 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -19 38 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 38 201 -8 38 201 -3 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 -6 37 201 -6 minecraft:podzol
execute if score #zs room matches 2 run fill 31 201 -5 34 201 -5 minecraft:podzol
execute if score #zs room matches 2 run fill 37 201 -5 37 201 -3 minecraft:podzol
execute if score #zs room matches 2 run fill 30 201 -4 31 201 -4 minecraft:podzol
execute if score #zs room matches 2 run fill 31 201 -3 31 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 32 201 -2 32 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 -5 36 201 -3 minecraft:dirt
execute if score #zs room matches 2 run fill 35 202 -5 36 202 -3 minecraft:podzol
execute if score #zs room matches 2 run fill 32 201 -4 34 201 -3 minecraft:dirt
execute if score #zs room matches 2 run fill 32 202 -4 34 202 -3 minecraft:podzol
execute if score #zs room matches 2 run fill 33 201 -2 35 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 33 202 -2 35 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 36 201 -2 38 206 -2 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 36 207 -2 38 207 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 28 201 -17 29 207 -16 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 28 208 -17 29 208 -16 minecraft:podzol
execute if score #zs room matches 2 positioned 38 202 -6 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 2 positioned 38 201 -11 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 2 positioned 25 201 -11 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 36 203 -4 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 29 201 -2 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 30 201 -8 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 26 201 -3 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 38 202 -3 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 22 201 -12 run function rlk:room/prop/f_flower
return 3
