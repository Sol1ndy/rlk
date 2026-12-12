# 구역 건설 (first5_1, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 1 200 14 5 200 17 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 9 200 9 10 200 10 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 201 0 0 203 5 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 209 1 0 210 5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 207 6 0 208 10 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 201 4 0 201 4 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 201 4 0 210 4 minecraft:oak_log
execute if score #zs room matches 2 run fill 19 209 3 19 210 5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 202 6 19 202 8 minecraft:stone
execute if score #zs room matches 2 run fill 19 202 10 19 203 15 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 209 13 19 209 14 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 19 209 13 19 210 16 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 6 210 0 6 210 0 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 9 208 0 11 209 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill 1 210 0 6 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 6 203 19 8 204 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 6 201 19 10 204 19 minecraft:stone
execute if score #zs room matches 2 run fill 2 207 19 4 208 19 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 13 210 19 14 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 5 202 19 8 204 19 minecraft:stone
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 7 201 15 13 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 16 8 201 16 minecraft:podzol
execute if score #zs room matches 2 run fill 14 201 16 18 201 16 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 17 7 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill 8 201 18 8 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill 9 201 16 13 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill 9 202 16 13 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill 8 201 17 8 201 17 minecraft:dirt
execute if score #zs room matches 2 run fill 8 202 17 8 202 17 minecraft:podzol
execute if score #zs room matches 2 run fill 14 201 17 18 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill 14 202 17 18 202 18 minecraft:podzol
execute if score #zs room matches 2 positioned 4 201 14 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 2 positioned 9 202 15 run function rlk:room/prop/f_log_x
execute if score #zs room matches 2 positioned 15 201 12 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned 12 202 15 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 9 201 13 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 17 202 16 run function rlk:room/prop/f_petal
return 3
