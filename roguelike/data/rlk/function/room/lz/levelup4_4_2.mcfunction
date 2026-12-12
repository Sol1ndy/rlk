# 구역 건설 (levelup4_4, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 20 59 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 20 40 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 59 201 20 59 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 41 201 20 58 209 20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 41 201 39 58 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 41 201 21 58 208 38 minecraft:air
execute if score #zs room matches 2 run fill 41 209 21 58 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 51 200 31 52 200 32 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 55 200 33 57 200 34 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 40 201 27 40 210 27 minecraft:oak_log
execute if score #zs room matches 2 run fill 40 209 22 40 210 23 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 201 33 40 201 34 minecraft:moss_block
execute if score #zs room matches 2 run fill 40 210 32 40 210 36 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 209 26 40 210 26 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 210 27 40 210 27 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 201 29 59 203 31 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 59 201 24 59 201 25 minecraft:moss_block
execute if score #zs room matches 2 run fill 49 206 20 49 206 20 minecraft:stone
execute if score #zs room matches 2 run fill 48 209 20 53 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 54 209 20 57 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 47 202 20 48 204 20 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 42 201 20 47 203 20 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 46 209 39 47 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 48 210 39 51 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 210 20 40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 20 58 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 39 58 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 21 58 210 38 minecraft:air
execute if score #zs room matches 2 run fill 50 201 21 58 201 22 minecraft:podzol
execute if score #zs room matches 2 run fill 49 201 22 49 201 24 minecraft:podzol
execute if score #zs room matches 2 run fill 50 201 23 50 201 25 minecraft:podzol
execute if score #zs room matches 2 run fill 53 201 23 58 201 25 minecraft:podzol
execute if score #zs room matches 2 run fill 51 201 25 52 201 25 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 26 58 201 26 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 27 57 201 27 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 28 55 201 28 minecraft:podzol
execute if score #zs room matches 2 run fill 51 201 23 52 206 24 minecraft:stone
execute if score #zs room matches 2 run fill 51 207 23 52 207 24 minecraft:podzol
execute if score #zs room matches 2 positioned 55 201 35 run function rlk:room/prop/f_bush_b
execute if score #zs room matches 2 positioned 45 201 28 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 43 201 21 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned 57 201 37 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 45 201 38 run function rlk:room/prop/f_grass
return 3
