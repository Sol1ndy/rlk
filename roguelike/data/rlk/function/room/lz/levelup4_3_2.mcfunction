# 구역 건설 (levelup4_3, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 20 20 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 39 201 20 39 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 20 38 209 20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 21 201 39 38 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 21 201 21 38 208 38 minecraft:air
execute if score #zs room matches 2 run fill 21 209 21 38 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 29 200 33 32 200 34 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 33 200 23 34 200 24 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 20 206 34 20 207 36 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 20 205 21 20 206 22 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 20 202 29 20 202 32 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 202 20 20 205 24 minecraft:cobblestone
execute if score #zs room matches 2 run fill 20 201 33 20 202 37 minecraft:stone
execute if score #zs room matches 2 run fill 39 201 30 39 201 33 minecraft:moss_block
execute if score #zs room matches 2 run fill 39 201 34 39 204 37 minecraft:moss_block
execute if score #zs room matches 2 run fill 39 201 26 39 210 26 minecraft:oak_log
execute if score #zs room matches 2 run fill 39 201 33 39 204 34 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 39 203 36 39 204 37 minecraft:moss_block
execute if score #zs room matches 2 run fill 39 210 22 39 210 26 minecraft:cobblestone
execute if score #zs room matches 2 run fill 28 207 20 31 210 20 minecraft:stone
execute if score #zs room matches 2 run fill 28 209 20 31 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 24 201 20 24 210 20 minecraft:oak_log
execute if score #zs room matches 2 run fill 24 205 20 29 208 20 minecraft:stone
execute if score #zs room matches 2 run fill 30 201 39 30 210 39 minecraft:oak_log
execute if score #zs room matches 2 run fill 26 201 39 26 201 39 minecraft:moss_block
execute if score #zs room matches 2 run fill 25 201 39 28 201 39 minecraft:stone
execute if score #zs room matches 2 run fill 24 209 39 29 210 39 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 20 38 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 39 38 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 21 38 210 38 minecraft:air
execute if score #zs room matches 2 run fill 33 201 35 33 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 32 201 36 32 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 34 201 37 34 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 38 38 201 38 minecraft:podzol
execute if score #zs room matches 2 positioned 35 201 23 run function rlk:room/prop/f_stump
execute if score #zs room matches 2 positioned 34 201 35 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 2 positioned 22 201 27 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 21 201 31 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned 24 201 25 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 38 201 33 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned 26 201 35 run function rlk:room/prop/f_tree_a
return 3
