# 구역 건설 (normal2_4, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 8 200 -7 10 200 -6 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 210 -19 0 210 -19 minecraft:stone
execute if score #zs room matches 2 run fill 0 210 -14 0 210 -11 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 0 209 -7 0 210 -2 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 210 -15 19 210 -11 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 210 -14 19 210 -10 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 210 -10 19 210 -6 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 207 -12 19 210 -9 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 205 -8 19 208 -3 minecraft:stone
execute if score #zs room matches 2 run fill 19 210 -15 19 210 -12 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 8 210 -20 9 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 9 203 -20 14 205 -20 minecraft:stone
execute if score #zs room matches 2 run fill 17 206 -20 19 207 -20 minecraft:stone
execute if score #zs room matches 2 run fill 2 204 -20 2 206 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 13 209 -1 18 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 201 -1 0 210 -1 minecraft:oak_log
execute if score #zs room matches 2 run fill 1 210 -1 4 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 11 204 -1 12 205 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 10 203 -1 10 205 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 8 201 -19 14 201 -19 minecraft:podzol
execute if score #zs room matches 2 run fill 8 201 -18 13 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -17 7 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -11 5 201 -11 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -10 5 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -8 1 201 -8 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 -7 4 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 -6 3 201 -5 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 -4 3 201 -4 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -10 4 201 -9 minecraft:dirt
execute if score #zs room matches 2 run fill 1 202 -10 4 202 -9 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 -8 4 201 -8 minecraft:dirt
execute if score #zs room matches 2 run fill 2 202 -8 4 202 -8 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 -7 3 201 -7 minecraft:dirt
execute if score #zs room matches 2 run fill 2 202 -7 3 202 -7 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -6 1 207 -5 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 208 -6 1 208 -5 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -7 1 207 -7 minecraft:stone
execute if score #zs room matches 2 run fill 1 208 -7 1 208 -7 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -4 1 207 -4 minecraft:stone
execute if score #zs room matches 2 run fill 1 208 -4 1 208 -4 minecraft:podzol
execute if score #zs room matches 2 run fill 0 186 -20 5 199 -13 minecraft:stone
execute if score #zs room matches 3 run fill 1 186 -19 4 186 -14 minecraft:moss_block
execute if score #zs room matches 3 run fill 1 187 -19 4 188 -14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 1 189 -19 4 201 -14 minecraft:air
execute if score #zs room matches 3 positioned 10 202 -19 run function rlk:room/prop/f_log_x
execute if score #zs room matches 3 positioned 5 201 -19 run function rlk:room/prop/f_flower
execute if score #zs room matches 3 positioned 7 201 -19 run function rlk:room/prop/f_petal
execute if score #zs room matches 3 positioned 12 201 -6 run function rlk:room/prop/f_flower
execute if score #zs room matches 3 positioned 12 202 -18 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned 3 201 -18 run function rlk:room/prop/f_moss
execute if score #zs room matches 3 positioned 15 201 -18 run function rlk:room/prop/f_grass
return 4
