# 구역 건설 (levelup7_4, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 40 39 200 59 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 40 20 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 39 201 40 39 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 40 38 209 40 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 21 201 59 38 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 21 201 41 38 208 58 minecraft:air
execute if score #zs room matches 2 run fill 21 209 41 38 209 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 205 57 20 207 57 minecraft:moss_block
execute if score #zs room matches 2 run fill 39 201 43 39 202 48 minecraft:stone
execute if score #zs room matches 2 run fill 39 204 54 39 205 59 minecraft:cobblestone
execute if score #zs room matches 2 run fill 39 210 54 39 210 55 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 205 53 39 207 54 minecraft:stone
execute if score #zs room matches 2 run fill 28 202 40 33 205 40 minecraft:moss_block
execute if score #zs room matches 2 run fill 28 207 40 32 209 40 minecraft:stone
execute if score #zs room matches 2 run fill 22 209 40 24 210 40 minecraft:moss_block
execute if score #zs room matches 2 run fill 27 201 40 27 201 40 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 34 209 59 34 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 34 209 59 35 210 59 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 59 21 210 59 minecraft:oak_log
execute if score #zs room matches 2 run fill 20 210 40 20 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 40 39 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 40 38 210 40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 59 38 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 41 38 210 58 minecraft:air
execute if score #zs room matches 2 run fill 23 201 42 23 201 49 minecraft:podzol
execute if score #zs room matches 2 run fill 22 201 43 22 201 49 minecraft:podzol
execute if score #zs room matches 2 run fill 24 201 46 25 201 49 minecraft:podzol
execute if score #zs room matches 2 run fill 21 201 47 21 201 49 minecraft:podzol
execute if score #zs room matches 2 run fill 21 201 44 21 206 46 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 21 207 44 21 207 46 minecraft:podzol
execute if score #zs room matches 2 run fill 21 201 43 21 206 43 minecraft:stone
execute if score #zs room matches 2 run fill 21 207 43 21 207 43 minecraft:podzol
execute if score #zs room matches 2 run fill 20 186 51 25 199 57 minecraft:stone
execute if score #zs room matches 3 run fill 21 186 52 24 186 56 minecraft:moss_block
execute if score #zs room matches 3 run fill 21 187 52 24 188 56 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 21 189 52 24 201 56 minecraft:air
execute if score #zs room matches 3 positioned 25 201 55 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 3 positioned 27 201 43 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned 38 201 54 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned 36 201 50 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned 31 201 43 run function rlk:room/prop/f_petal
execute if score #zs room matches 4 positioned 32 201 56 run function rlk:room/prop/f_tree_b
execute if score #zs room matches 4 positioned 36 201 43 run function rlk:room/prop/f_tree_a
return 4
