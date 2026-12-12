# 구역 건설 (root7_2, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 39 201 -20 39 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 -20 38 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 -1 38 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 21 201 -19 38 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -19 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 26 200 -14 30 200 -12 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 23 200 -8 25 200 -7 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 20 209 -12 20 210 -9 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 205 -10 20 207 -5 minecraft:stone
execute if score #zs room matches 2 run fill 20 209 -5 20 210 -3 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 210 -2 20 210 -2 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 -8 20 210 -8 minecraft:oak_log
execute if score #zs room matches 2 run fill 39 208 -15 39 210 -11 minecraft:stone
execute if score #zs room matches 2 run fill 39 201 -8 39 210 -8 minecraft:oak_log
execute if score #zs room matches 2 run fill 39 201 -13 39 204 -12 minecraft:stone
execute if score #zs room matches 2 run fill 39 201 -11 39 210 -11 minecraft:oak_log
execute if score #zs room matches 2 run fill 39 201 -6 39 210 -6 minecraft:oak_log
execute if score #zs room matches 2 run fill 29 208 -20 31 210 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 34 204 -20 38 205 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 23 209 -20 27 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 21 208 -20 21 210 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 27 209 -1 32 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 28 209 -1 30 210 -1 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 28 208 -1 28 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -20 38 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -19 38 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 28 201 -19 28 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 21 201 -17 25 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 26 201 -16 27 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 27 201 -19 27 201 -17 minecraft:dirt
execute if score #zs room matches 2 run fill 27 202 -19 27 202 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 21 201 -18 26 201 -18 minecraft:dirt
execute if score #zs room matches 2 run fill 21 202 -18 26 202 -18 minecraft:podzol
execute if score #zs room matches 2 run fill 26 201 -17 26 201 -17 minecraft:dirt
execute if score #zs room matches 2 run fill 26 202 -17 26 202 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 21 201 -19 26 202 -19 minecraft:dirt
execute if score #zs room matches 2 run fill 21 203 -19 26 203 -19 minecraft:podzol
execute if score #zs room matches 2 run fill 30 201 -3 32 205 -2 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 30 206 -3 32 206 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 29 201 -3 29 205 -2 minecraft:stone
execute if score #zs room matches 2 run fill 29 206 -3 29 206 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 30 201 -17 31 206 -16 minecraft:stone
execute if score #zs room matches 2 run fill 30 207 -17 31 207 -16 minecraft:podzol
execute if score #zs room matches 2 positioned 27 201 -8 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 31 201 -8 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 27 203 -18 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 35 201 -10 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned 37 201 -11 run function rlk:room/prop/f_moss
execute if score #zs room matches 3 positioned 35 201 -4 run function rlk:room/prop/f_tree_a
return 3
