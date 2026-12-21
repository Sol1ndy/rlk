# 구역 건설 (levelup1_2, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 0 20 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 39 201 0 39 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 0 38 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 19 38 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 21 201 1 38 208 18 minecraft:air
execute if score #zs room matches 2 run fill 21 209 1 38 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 21 200 3 22 200 6 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 26 200 14 29 200 15 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 203 11 20 204 16 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 0 20 202 2 minecraft:stone
execute if score #zs room matches 2 run fill 20 209 15 20 210 15 minecraft:cobblestone
execute if score #zs room matches 2 run fill 39 202 11 39 205 16 minecraft:stone
execute if score #zs room matches 2 run fill 39 208 15 39 208 15 minecraft:stone
execute if score #zs room matches 2 run fill 39 207 11 39 208 13 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 39 208 17 39 210 17 minecraft:moss_block
execute if score #zs room matches 2 run fill 31 205 0 33 206 0 minecraft:stone
execute if score #zs room matches 2 run fill 26 209 0 31 210 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill 21 204 0 25 207 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill 33 201 0 36 201 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill 21 207 0 26 207 0 minecraft:stone
execute if score #zs room matches 2 run fill 25 209 19 30 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 36 204 19 37 207 19 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 23 201 19 24 203 19 minecraft:stone
execute if score #zs room matches 2 run fill 27 204 19 27 205 19 minecraft:stone
execute if score #zs room matches 2 run fill 30 201 19 30 210 19 minecraft:oak_log
execute if score #zs room matches 2 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 0 38 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 19 38 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 1 38 210 18 minecraft:air
execute if score #zs room matches 2 run fill 35 201 6 38 201 6 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 7 35 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill 37 201 7 38 201 7 minecraft:podzol
execute if score #zs room matches 2 run fill 37 201 13 38 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill 36 201 14 36 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill 36 201 7 36 201 13 minecraft:dirt
execute if score #zs room matches 2 run fill 36 202 7 36 202 13 minecraft:podzol
execute if score #zs room matches 2 run fill 37 201 8 38 201 12 minecraft:dirt
execute if score #zs room matches 2 run fill 37 202 8 38 202 12 minecraft:podzol
execute if score #zs room matches 2 positioned 35 202 9 run function rlk:room/prop/f_log_z
execute if score #zs room matches 2 positioned 31 201 10 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 27 201 11 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 33 201 1 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned 37 202 13 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned 23 201 11 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 24 201 14 run function rlk:room/prop/f_flower
execute if score #zs room matches 3 positioned 23 201 16 run function rlk:room/prop/f_tree_a
return 3
