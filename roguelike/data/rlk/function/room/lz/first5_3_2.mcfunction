# 구역 건설 (first5_3, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 9 200 -11 12 200 -9 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 210 -19 0 210 -18 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 208 -14 0 209 -11 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 206 -16 0 209 -12 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 0 203 -12 0 204 -11 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 209 -6 19 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 204 -11 19 204 -9 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 207 -16 19 207 -12 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 204 -16 19 207 -16 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 -13 19 201 -10 minecraft:stone
execute if score #zs room matches 2 run fill 19 210 -15 19 210 -10 minecraft:moss_block
execute if score #zs room matches 2 run fill 4 209 -20 7 210 -20 minecraft:stone
execute if score #zs room matches 2 run fill 13 208 -20 18 208 -20 minecraft:stone
execute if score #zs room matches 2 run fill 9 210 -20 11 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 10 208 -20 15 209 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 2 203 -20 4 203 -20 minecraft:stone
execute if score #zs room matches 2 run fill 1 209 -20 5 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 201 -1 0 210 -1 minecraft:oak_log
execute if score #zs room matches 2 run fill 5 210 -1 5 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 9 206 -1 12 208 -1 minecraft:stone
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 6 201 -19 6 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 9 201 -19 10 201 -19 minecraft:podzol
execute if score #zs room matches 2 run fill 10 201 -18 10 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -15 9 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 -9 17 201 -8 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 -8 18 201 -8 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 -7 15 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 -6 16 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 -2 18 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -19 8 201 -18 minecraft:dirt
execute if score #zs room matches 2 run fill 7 202 -19 8 202 -18 minecraft:podzol
execute if score #zs room matches 2 run fill 9 201 -18 9 201 -18 minecraft:dirt
execute if score #zs room matches 2 run fill 9 202 -18 9 202 -18 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -17 7 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill 7 202 -17 7 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 -7 18 201 -7 minecraft:dirt
execute if score #zs room matches 2 run fill 16 202 -7 18 202 -7 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 -6 18 201 -3 minecraft:dirt
execute if score #zs room matches 2 run fill 17 202 -6 18 202 -3 minecraft:podzol
execute if score #zs room matches 2 run fill 9 201 -17 9 207 -16 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 9 208 -17 9 208 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 -12 18 207 -11 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 17 208 -12 18 208 -11 minecraft:podzol
execute if score #zs room matches 2 run fill 8 201 -17 8 207 -16 minecraft:stone
execute if score #zs room matches 3 run fill 8 208 -17 8 208 -16 minecraft:podzol
execute if score #zs room matches 3 run fill 17 201 -15 18 207 -13 minecraft:stone
execute if score #zs room matches 3 run fill 17 208 -15 18 208 -13 minecraft:podzol
execute if score #zs room matches 3 run fill 0 186 -20 4 199 -13 minecraft:stone
execute if score #zs room matches 3 run fill 1 186 -19 3 186 -14 minecraft:moss_block
execute if score #zs room matches 3 run fill 1 187 -19 3 188 -14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 1 189 -19 3 201 -14 minecraft:air
execute if score #zs room matches 3 positioned 15 202 -8 run function rlk:room/prop/f_log_x
execute if score #zs room matches 3 positioned 3 201 -4 run function rlk:room/prop/f_stump
execute if score #zs room matches 3 positioned 14 201 -16 run function rlk:room/prop/f_flower
execute if score #zs room matches 3 positioned 1 201 -12 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned 14 201 -5 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned 8 201 -14 run function rlk:room/prop/f_flower
execute if score #zs room matches 3 positioned 17 203 -7 run function rlk:room/prop/f_flower
return 4
