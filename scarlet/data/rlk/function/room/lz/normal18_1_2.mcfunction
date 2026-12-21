# 구역 건설 (normal18_1, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 4 200 -13 8 200 -10 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 11 200 -11 13 200 -9 minecraft:moss_block
execute if score #zs room matches 2 run fill 14 200 -3 15 200 -2 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 202 -4 0 205 -4 minecraft:stone
execute if score #zs room matches 2 run fill 0 203 -13 0 204 -13 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 0 201 -19 0 210 -19 minecraft:oak_log
execute if score #zs room matches 2 run fill 0 203 -16 0 205 -12 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 -12 0 210 -12 minecraft:oak_log
execute if score #zs room matches 2 run fill 19 210 -17 19 210 -12 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 208 -18 19 210 -13 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 19 201 -15 19 210 -15 minecraft:oak_log
execute if score #zs room matches 2 run fill 1 201 -20 1 210 -20 minecraft:oak_log
execute if score #zs room matches 2 run fill 7 209 -20 11 210 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 13 210 -20 15 210 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 1 210 -20 6 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 16 209 -20 16 210 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 3 210 -1 5 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 13 201 -1 13 210 -1 minecraft:oak_log
execute if score #zs room matches 2 run fill 1 210 -1 4 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 6 203 -1 9 204 -1 minecraft:stone
execute if score #zs room matches 2 run fill 5 202 -1 9 205 -1 minecraft:stone
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 3 201 -19 3 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 11 201 -19 11 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 -17 5 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -16 6 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 10 201 -16 10 201 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -15 9 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 -19 4 201 -18 minecraft:dirt
execute if score #zs room matches 2 run fill 4 202 -19 4 202 -18 minecraft:podzol
execute if score #zs room matches 2 run fill 10 201 -19 10 201 -17 minecraft:dirt
execute if score #zs room matches 2 run fill 10 202 -19 10 202 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -18 5 201 -18 minecraft:dirt
execute if score #zs room matches 2 run fill 5 202 -18 5 202 -18 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -17 6 201 -17 minecraft:dirt
execute if score #zs room matches 2 run fill 6 202 -17 6 202 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 9 201 -17 9 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill 9 202 -17 9 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -16 8 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill 7 202 -16 8 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -19 9 202 -19 minecraft:dirt
execute if score #zs room matches 2 run fill 5 203 -19 9 203 -19 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -18 9 202 -18 minecraft:dirt
execute if score #zs room matches 2 run fill 6 203 -18 9 203 -18 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -17 8 202 -17 minecraft:dirt
execute if score #zs room matches 2 run fill 7 203 -17 8 203 -17 minecraft:podzol
execute if score #zs room matches 2 positioned 6 201 -5 run function rlk:room/prop/f_log_x
execute if score #zs room matches 2 positioned 2 201 -5 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned 6 201 -4 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 14 201 -19 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned 14 201 -17 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 15 201 -15 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned 13 201 -3 run function rlk:room/prop/f_grass
return 3
