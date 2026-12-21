# 구역 건설 (normal3_7, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 40 19 200 59 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 40 0 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 19 201 40 19 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 40 18 209 40 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 59 18 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 41 18 208 58 minecraft:air
execute if score #zs room matches 2 run fill 1 209 41 18 209 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 13 200 45 15 200 47 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 8 200 42 11 200 44 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 6 200 50 9 200 53 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 203 47 0 203 47 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 0 204 42 0 204 44 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 53 19 201 55 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 204 42 19 207 46 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 19 201 49 19 201 52 minecraft:stone
execute if score #zs room matches 2 run fill 18 210 40 19 210 40 minecraft:moss_block
execute if score #zs room matches 2 run fill 6 201 40 11 201 40 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 16 204 40 18 206 40 minecraft:stone
execute if score #zs room matches 2 run fill 4 209 40 4 210 40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 7 201 59 8 202 59 minecraft:moss_block
execute if score #zs room matches 2 run fill 12 202 59 12 204 59 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 2 203 59 5 203 59 minecraft:cobblestone
execute if score #zs room matches 2 run fill 10 202 59 12 204 59 minecraft:stone
execute if score #zs room matches 2 run fill 0 210 40 0 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 40 19 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 40 18 210 40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 59 18 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 41 18 210 58 minecraft:air
execute if score #zs room matches 2 run fill 4 201 54 5 201 54 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 55 4 201 55 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 55 11 201 55 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 56 3 201 56 minecraft:podzol
execute if score #zs room matches 2 run fill 11 201 56 11 201 56 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 57 2 201 58 minecraft:podzol
execute if score #zs room matches 2 run fill 12 201 57 12 201 58 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 55 5 201 56 minecraft:dirt
execute if score #zs room matches 2 run fill 5 202 55 5 202 56 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 56 4 201 58 minecraft:dirt
execute if score #zs room matches 2 run fill 4 202 56 4 202 58 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 56 10 201 56 minecraft:dirt
execute if score #zs room matches 2 run fill 6 202 56 10 202 56 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 57 3 201 58 minecraft:dirt
execute if score #zs room matches 2 run fill 3 202 57 3 202 58 minecraft:podzol
execute if score #zs room matches 2 run fill 10 201 57 11 201 58 minecraft:dirt
execute if score #zs room matches 2 run fill 10 202 57 11 202 58 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 57 9 202 58 minecraft:dirt
execute if score #zs room matches 2 run fill 5 203 57 9 203 58 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 44 4 206 45 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 3 207 44 4 207 45 minecraft:podzol
execute if score #zs room matches 2 positioned 8 201 46 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 13 201 57 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned 9 201 44 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 18 201 47 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 11 203 58 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 2 202 57 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 13 201 42 run function rlk:room/prop/f_grass
return 3
