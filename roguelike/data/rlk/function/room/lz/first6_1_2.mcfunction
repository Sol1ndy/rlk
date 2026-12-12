# 구역 건설 (first6_1, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 2 200 -6 3 200 -4 minecraft:moss_block
execute if score #zs room matches 2 run fill 13 200 -7 15 200 -4 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 209 -18 0 210 -18 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 204 -6 0 206 -3 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 0 210 -13 0 210 -12 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 207 -4 0 207 -3 minecraft:stone
execute if score #zs room matches 2 run fill 19 204 -9 19 205 -5 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 -12 19 210 -12 minecraft:oak_log
execute if score #zs room matches 2 run fill 19 202 -6 19 202 -3 minecraft:moss_block
execute if score #zs room matches 2 run fill 8 204 -20 11 206 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 6 202 -20 10 203 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 14 208 -20 14 208 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 203 -20 3 205 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 0 204 -1 3 204 -1 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 -1 0 210 -1 minecraft:oak_log
execute if score #zs room matches 2 run fill 17 210 -1 17 210 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 9 201 -1 9 210 -1 minecraft:oak_log
execute if score #zs room matches 2 run fill 5 209 -1 7 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 3 201 -19 4 201 -19 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 -18 4 201 -18 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 -15 4 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -14 3 201 -14 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -13 1 201 -13 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -19 2 201 -15 minecraft:dirt
execute if score #zs room matches 2 run fill 1 202 -19 2 202 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 -18 3 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill 3 202 -18 3 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 8 201 -2 12 205 -2 minecraft:stone
execute if score #zs room matches 2 run fill 8 206 -2 12 206 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 9 201 -17 10 207 -16 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 9 208 -17 10 208 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 -17 5 207 -16 minecraft:stone
execute if score #zs room matches 2 run fill 4 208 -17 5 208 -16 minecraft:podzol
execute if score #zs room matches 2 positioned 1 201 -9 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 2 positioned 4 201 -2 run function rlk:room/prop/f_stump
execute if score #zs room matches 2 positioned 3 201 -11 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 17 201 -17 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 15 201 -19 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned 18 201 -10 run function rlk:room/prop/f_grass
return 3
