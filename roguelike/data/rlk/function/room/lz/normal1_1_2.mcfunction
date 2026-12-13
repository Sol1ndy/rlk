# 구역 건설 (normal1_1, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 1 200 -19 4 200 -18 minecraft:moss_block
execute if score #zs room matches 2 run fill 5 200 -9 6 200 -8 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 0 210 -6 0 210 -5 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 -13 0 201 -12 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 0 210 -10 0 210 -9 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 -19 0 210 -19 minecraft:oak_log
execute if score #zs room matches 2 run fill 0 202 -8 0 205 -7 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 210 -17 0 210 -14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 208 -14 19 209 -13 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 202 -4 19 204 -2 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 201 -6 19 210 -6 minecraft:oak_log
execute if score #zs room matches 2 run fill 19 206 -16 19 207 -14 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 203 -19 19 206 -19 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 201 -20 0 210 -20 minecraft:oak_log
execute if score #zs room matches 2 run fill 0 204 -20 2 207 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 8 206 -20 13 206 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 4 204 -20 9 207 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 8 210 -1 13 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 8 201 -1 13 202 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 7 208 -1 11 208 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 12 205 -1 13 205 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 12 208 -1 16 209 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 5 201 -19 6 201 -18 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 -19 17 201 -19 minecraft:podzol
execute if score #zs room matches 2 run fill 14 201 -18 14 201 -18 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -17 6 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 13 201 -17 13 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 12 201 -16 12 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -15 11 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -19 14 201 -19 minecraft:dirt
execute if score #zs room matches 2 run fill 7 202 -19 14 202 -19 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -18 13 201 -18 minecraft:dirt
execute if score #zs room matches 2 run fill 7 202 -18 13 202 -18 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -17 12 201 -17 minecraft:dirt
execute if score #zs room matches 2 run fill 7 202 -17 12 202 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -16 11 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill 7 202 -16 11 202 -16 minecraft:podzol
execute if score #zs room matches 2 positioned 5 201 -14 run function rlk:room/prop/f_log_z
execute if score #zs room matches 2 positioned 18 201 -9 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned 18 201 -16 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 15 201 -10 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 16 201 -15 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 10 202 -15 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned 3 201 -15 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned 3 201 -10 run function rlk:room/prop/f_moss
return 3
