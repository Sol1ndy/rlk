# 구역 건설 (normal4_7, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 16 200 -9 18 200 -8 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 208 -6 0 208 -5 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 -5 0 201 -2 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 -15 0 210 -15 minecraft:oak_log
execute if score #zs room matches 2 run fill 0 210 -5 0 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 202 -9 0 203 -8 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 201 -4 0 201 -4 minecraft:stone
execute if score #zs room matches 2 run fill 19 204 -5 19 204 -2 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 19 201 -18 19 202 -13 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 201 -6 19 202 -5 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 209 -17 19 210 -16 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 15 209 -20 15 209 -20 minecraft:stone
execute if score #zs room matches 2 run fill 3 206 -20 7 208 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 13 201 -20 18 201 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 10 209 -1 13 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 10 201 -1 10 210 -1 minecraft:oak_log
execute if score #zs room matches 2 run fill 7 201 -1 7 210 -1 minecraft:oak_log
execute if score #zs room matches 2 run fill 5 201 -1 9 201 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 15 201 -6 16 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -5 14 201 -5 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 -4 5 201 -4 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 -4 17 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 -3 3 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 -2 4 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 14 201 -2 14 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -4 14 201 -4 minecraft:dirt
execute if score #zs room matches 2 run fill 6 202 -4 14 202 -4 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 -3 5 201 -3 minecraft:dirt
execute if score #zs room matches 2 run fill 4 202 -3 5 202 -3 minecraft:podzol
execute if score #zs room matches 2 run fill 13 201 -3 14 201 -3 minecraft:dirt
execute if score #zs room matches 2 run fill 13 202 -3 14 202 -3 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -2 5 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 5 202 -2 5 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 12 201 -2 13 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 12 202 -2 13 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -3 12 202 -3 minecraft:dirt
execute if score #zs room matches 2 run fill 6 203 -3 12 203 -3 minecraft:podzol
execute if score #zs room matches 2 run fill 13 201 -17 14 207 -16 minecraft:stone
execute if score #zs room matches 2 run fill 13 208 -17 14 208 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -2 11 207 -2 minecraft:stone
execute if score #zs room matches 2 run fill 6 208 -2 11 208 -2 minecraft:podzol
execute if score #zs room matches 2 positioned 17 201 -16 run function rlk:room/prop/f_bush_b
execute if score #zs room matches 2 positioned 11 201 -11 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned 9 201 -16 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned 10 201 -17 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned 9 201 -15 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned 7 202 -5 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 9 201 -16 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned 18 201 -8 run function rlk:room/prop/f_grass
return 3
