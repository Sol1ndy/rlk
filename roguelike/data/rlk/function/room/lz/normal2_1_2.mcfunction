# 구역 건설 (normal2_1, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 12 200 17 15 200 18 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 7 200 13 9 200 16 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 205 4 0 207 7 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 0 209 7 0 210 8 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 10 0 210 13 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 205 12 19 205 15 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 19 201 5 19 210 5 minecraft:oak_log
execute if score #zs room matches 2 run fill 19 210 13 19 210 17 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 204 1 19 207 4 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 13 208 0 15 209 0 minecraft:stone
execute if score #zs room matches 2 run fill 7 204 0 9 204 0 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 7 210 0 9 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 14 206 0 19 207 0 minecraft:moss_block
execute if score #zs room matches 2 run fill 16 201 0 16 210 0 minecraft:oak_log
execute if score #zs room matches 2 run fill 14 210 19 14 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 6 205 19 7 206 19 minecraft:stone
execute if score #zs room matches 2 run fill 19 210 19 19 210 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 9 209 19 13 210 19 minecraft:stone
execute if score #zs room matches 2 run fill 4 202 19 6 202 19 minecraft:stone
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 16 201 2 18 201 2 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 3 16 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 6 15 201 11 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 12 18 201 12 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 3 18 201 4 minecraft:dirt
execute if score #zs room matches 2 run fill 17 202 3 18 202 4 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 5 17 201 5 minecraft:dirt
execute if score #zs room matches 2 run fill 17 202 5 17 202 5 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 6 16 201 11 minecraft:dirt
execute if score #zs room matches 2 run fill 16 202 6 16 202 11 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 10 18 201 11 minecraft:dirt
execute if score #zs room matches 2 run fill 17 202 10 18 202 11 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 5 18 202 9 minecraft:dirt
execute if score #zs room matches 2 run fill 18 203 5 18 203 9 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 6 17 202 9 minecraft:dirt
execute if score #zs room matches 2 run fill 17 203 6 17 203 9 minecraft:podzol
execute if score #zs room matches 2 positioned 1 201 5 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 16 201 18 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 14 201 5 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 16 202 12 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 12 201 12 run function rlk:room/prop/f_petal
return 3
