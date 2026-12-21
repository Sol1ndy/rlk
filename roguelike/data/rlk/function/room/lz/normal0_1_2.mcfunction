# 구역 건설 (normal0_1, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 5 200 8 9 200 9 minecraft:moss_block
execute if score #zs room matches 2 run fill 2 200 4 3 200 6 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 10 200 17 11 200 18 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 0 201 0 0 210 0 minecraft:oak_log
execute if score #zs room matches 2 run fill 0 210 2 0 210 7 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 5 0 210 5 minecraft:oak_log
execute if score #zs room matches 2 run fill 19 201 6 19 210 6 minecraft:oak_log
execute if score #zs room matches 2 run fill 19 203 10 19 204 11 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 201 0 19 204 5 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 19 210 1 19 210 5 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 208 6 19 210 7 minecraft:stone
execute if score #zs room matches 2 run fill 19 203 6 19 206 10 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 9 210 0 12 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 12 210 0 17 210 0 minecraft:stone
execute if score #zs room matches 2 run fill 15 209 0 15 210 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill 3 210 0 7 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 14 210 19 19 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 9 201 19 9 210 19 minecraft:oak_log
execute if score #zs room matches 2 run fill 13 210 19 17 210 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 11 209 19 12 209 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill 4 201 19 8 203 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 13 205 19 17 207 19 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 16 201 1 16 201 6 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 5 17 201 6 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 6 18 201 6 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 1 18 201 4 minecraft:dirt
execute if score #zs room matches 2 run fill 17 202 1 18 202 4 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 5 18 201 5 minecraft:dirt
execute if score #zs room matches 2 run fill 18 202 5 18 202 5 minecraft:podzol
execute if score #zs room matches 2 positioned 3 201 4 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 2 positioned 7 201 16 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned 9 201 4 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned 5 201 15 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned 7 201 4 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 9 201 1 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 3 201 15 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned 16 201 13 run function rlk:room/prop/f_tree_a
return 3
