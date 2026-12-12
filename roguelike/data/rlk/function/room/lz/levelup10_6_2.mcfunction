# 구역 건설 (levelup10_6, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 20 59 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 20 40 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 59 201 20 59 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 41 201 20 58 209 20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 41 201 39 58 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 41 201 21 58 208 38 minecraft:air
execute if score #zs room matches 2 run fill 41 209 21 58 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 49 200 24 52 200 27 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 49 200 29 52 200 30 minecraft:moss_block
execute if score #zs room matches 2 run fill 48 200 32 50 200 34 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 40 210 30 40 210 34 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 204 20 40 207 24 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 40 202 36 40 205 39 minecraft:cobblestone
execute if score #zs room matches 2 run fill 40 201 25 40 201 27 minecraft:moss_block
execute if score #zs room matches 2 run fill 40 204 32 40 206 37 minecraft:stone
execute if score #zs room matches 2 run fill 59 202 26 59 202 31 minecraft:moss_block
execute if score #zs room matches 2 run fill 59 209 34 59 210 38 minecraft:moss_block
execute if score #zs room matches 2 run fill 59 209 25 59 209 30 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 54 209 20 59 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 57 209 20 58 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 54 210 20 55 210 20 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 42 201 39 47 203 39 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 52 205 39 56 207 39 minecraft:stone
execute if score #zs room matches 2 run fill 40 210 20 40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 20 58 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 39 58 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 21 58 210 38 minecraft:air
execute if score #zs room matches 2 run fill 51 201 35 55 201 37 minecraft:podzol
execute if score #zs room matches 2 run fill 50 201 36 50 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 56 201 36 56 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 49 201 38 49 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 54 201 38 55 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 57 201 38 57 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 51 201 38 53 206 38 minecraft:stone
execute if score #zs room matches 2 run fill 51 207 38 53 207 38 minecraft:podzol
execute if score #zs room matches 2 positioned 57 201 30 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 2 positioned 58 201 24 run function rlk:room/prop/f_stump
execute if score #zs room matches 2 positioned 47 201 35 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 2 positioned 55 201 27 run function rlk:room/prop/f_bush_b
execute if score #zs room matches 2 positioned 50 201 30 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 49 201 25 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned 52 201 33 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 44 201 26 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 58 201 27 run function rlk:room/prop/f_flower
return 3
