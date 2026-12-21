# 구역 건설 (normal13_1, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 6 200 -14 8 200 -12 minecraft:moss_block
execute if score #zs room matches 2 run fill 6 200 -9 9 200 -8 minecraft:moss_block
execute if score #zs room matches 2 run fill 9 200 -12 11 200 -10 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 0 206 -6 0 207 -6 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 205 -7 0 207 -3 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 204 -6 0 205 -4 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 209 -13 0 210 -10 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 19 201 -13 19 210 -13 minecraft:oak_log
execute if score #zs room matches 2 run fill 19 201 -11 19 203 -6 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 209 -14 19 210 -11 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 210 -14 19 210 -13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 207 -14 19 207 -14 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 204 -19 19 204 -14 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 11 206 -20 12 208 -20 minecraft:stone
execute if score #zs room matches 2 run fill 13 205 -20 18 208 -20 minecraft:stone
execute if score #zs room matches 2 run fill 6 210 -20 9 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 9 201 -20 10 204 -20 minecraft:stone
execute if score #zs room matches 2 run fill 8 201 -20 8 210 -20 minecraft:oak_log
execute if score #zs room matches 2 run fill 9 204 -1 12 205 -1 minecraft:stone
execute if score #zs room matches 2 run fill 9 203 -1 12 203 -1 minecraft:stone
execute if score #zs room matches 2 run fill 6 204 -1 7 205 -1 minecraft:stone
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 201 -19 3 201 -12 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 -14 5 201 -12 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -11 2 201 -3 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -11 5 201 -3 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 -9 4 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -5 7 201 -4 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -3 6 201 -3 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 -2 2 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 -11 4 207 -11 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 3 208 -11 4 208 -11 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 -10 4 207 -10 minecraft:stone
execute if score #zs room matches 2 run fill 3 208 -10 4 208 -10 minecraft:podzol
execute if score #zs room matches 2 positioned 5 202 -7 run function rlk:room/prop/f_stump
execute if score #zs room matches 2 positioned 16 201 -10 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 3 202 -5 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned 18 201 -15 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 5 202 -3 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 8 201 -17 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 12 201 -4 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 15 201 -4 run function rlk:room/prop/f_grass
return 3
