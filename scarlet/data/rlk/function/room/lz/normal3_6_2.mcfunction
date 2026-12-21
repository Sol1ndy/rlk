# 구역 건설 (normal3_6, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 40 39 200 59 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 40 20 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 39 201 40 39 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 40 38 209 40 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 21 201 59 38 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 21 201 41 38 208 58 minecraft:air
execute if score #zs room matches 2 run fill 21 209 41 38 209 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 32 200 48 36 200 51 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 26 200 56 30 200 57 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 209 52 20 210 56 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 205 50 20 206 51 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 44 20 210 44 minecraft:oak_log
execute if score #zs room matches 2 run fill 20 202 54 20 203 57 minecraft:moss_block
execute if score #zs room matches 2 run fill 39 210 46 39 210 49 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 209 51 39 210 55 minecraft:stone
execute if score #zs room matches 2 run fill 39 209 46 39 210 47 minecraft:moss_block
execute if score #zs room matches 2 run fill 39 210 42 39 210 46 minecraft:stone
execute if score #zs room matches 2 run fill 39 209 41 39 210 43 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 209 52 39 210 56 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 24 202 40 27 204 40 minecraft:moss_block
execute if score #zs room matches 2 run fill 30 205 40 35 205 40 minecraft:moss_block
execute if score #zs room matches 2 run fill 30 201 40 30 210 40 minecraft:oak_log
execute if score #zs room matches 2 run fill 34 201 59 34 210 59 minecraft:oak_log
execute if score #zs room matches 2 run fill 21 209 59 26 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 29 204 59 33 207 59 minecraft:stone
execute if score #zs room matches 2 run fill 29 205 59 33 207 59 minecraft:moss_block
execute if score #zs room matches 2 run fill 22 202 59 25 203 59 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 27 205 59 31 207 59 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 210 40 20 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 40 39 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 40 38 210 40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 59 38 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 41 38 210 58 minecraft:air
execute if score #zs room matches 2 run fill 35 201 53 38 201 53 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 54 35 201 54 minecraft:podzol
execute if score #zs room matches 2 run fill 38 201 54 38 201 54 minecraft:podzol
execute if score #zs room matches 2 run fill 32 201 55 34 201 55 minecraft:podzol
execute if score #zs room matches 2 run fill 32 201 56 32 201 58 minecraft:podzol
execute if score #zs room matches 2 run fill 36 201 54 37 201 58 minecraft:dirt
execute if score #zs room matches 2 run fill 36 202 54 37 202 58 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 55 35 201 58 minecraft:dirt
execute if score #zs room matches 2 run fill 35 202 55 35 202 58 minecraft:podzol
execute if score #zs room matches 2 run fill 38 201 55 38 201 58 minecraft:dirt
execute if score #zs room matches 2 run fill 38 202 55 38 202 58 minecraft:podzol
execute if score #zs room matches 2 run fill 33 201 56 34 201 58 minecraft:dirt
execute if score #zs room matches 2 run fill 33 202 56 34 202 58 minecraft:podzol
execute if score #zs room matches 2 positioned 36 203 57 run function rlk:room/prop/f_rock_b
execute if score #zs room matches 2 positioned 30 201 55 run function rlk:room/prop/f_bush_b
execute if score #zs room matches 2 positioned 24 201 57 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 30 201 41 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 35 201 48 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned 37 201 41 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 29 201 44 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 37 201 46 run function rlk:room/prop/f_petal
execute if score #zs room matches 3 positioned 36 201 47 run function rlk:room/prop/f_tree_a
return 3
