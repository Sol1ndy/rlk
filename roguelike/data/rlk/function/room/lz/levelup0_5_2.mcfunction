# 구역 건설 (levelup0_5, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 0 59 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 0 40 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 59 201 0 59 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 41 201 0 58 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 41 201 19 58 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 41 201 1 58 208 18 minecraft:air
execute if score #zs room matches 2 run fill 41 209 1 58 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 41 200 3 45 200 5 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 53 200 5 57 200 6 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 51 200 9 53 200 11 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 40 208 5 40 209 5 minecraft:cobblestone
execute if score #zs room matches 2 run fill 40 209 9 40 210 9 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 40 210 5 40 210 9 minecraft:cobblestone
execute if score #zs room matches 2 run fill 40 202 4 40 205 7 minecraft:moss_block
execute if score #zs room matches 2 run fill 59 209 4 59 210 8 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 201 15 59 210 15 minecraft:oak_log
execute if score #zs room matches 2 run fill 59 201 12 59 210 12 minecraft:oak_log
execute if score #zs room matches 2 run fill 59 210 3 59 210 7 minecraft:stone
execute if score #zs room matches 2 run fill 59 204 9 59 206 14 minecraft:stone
execute if score #zs room matches 2 run fill 59 201 11 59 201 11 minecraft:cobblestone
execute if score #zs room matches 2 run fill 45 210 0 48 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 53 203 0 56 205 0 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 45 210 0 48 210 0 minecraft:moss_block
execute if score #zs room matches 2 run fill 43 209 19 44 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 46 204 19 49 207 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 54 209 19 59 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 44 205 19 48 206 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill 40 207 19 44 207 19 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 52 206 19 56 209 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill 40 210 0 40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 0 58 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 19 58 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 1 58 210 18 minecraft:air
execute if score #zs room matches 2 run fill 55 201 7 58 201 9 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 10 55 201 13 minecraft:podzol
execute if score #zs room matches 2 run fill 58 201 10 58 201 10 minecraft:podzol
execute if score #zs room matches 2 run fill 56 201 14 56 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill 56 201 10 57 201 11 minecraft:dirt
execute if score #zs room matches 2 run fill 56 202 10 57 202 11 minecraft:podzol
execute if score #zs room matches 2 run fill 58 201 11 58 201 12 minecraft:dirt
execute if score #zs room matches 2 run fill 58 202 11 58 202 12 minecraft:podzol
execute if score #zs room matches 2 run fill 56 201 12 56 201 13 minecraft:dirt
execute if score #zs room matches 2 run fill 56 202 12 56 202 13 minecraft:podzol
execute if score #zs room matches 2 run fill 57 201 14 57 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill 57 202 14 57 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill 58 201 18 58 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill 58 202 18 58 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill 57 201 12 57 202 13 minecraft:dirt
execute if score #zs room matches 2 run fill 57 203 12 57 203 13 minecraft:podzol
execute if score #zs room matches 2 run fill 58 201 13 58 202 17 minecraft:dirt
execute if score #zs room matches 2 run fill 58 203 13 58 203 17 minecraft:podzol
execute if score #zs room matches 2 run fill 43 201 7 44 205 8 minecraft:stone
execute if score #zs room matches 2 run fill 43 206 7 44 206 8 minecraft:podzol
execute if score #zs room matches 2 positioned 41 201 6 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 2 positioned 45 201 13 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned 58 203 12 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned 53 201 9 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 48 201 13 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned 54 201 15 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned 51 201 1 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned 43 201 14 run function rlk:room/prop/f_tree_b
return 3
