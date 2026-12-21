# 구역 건설 (normal20_5, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 1 -2 208 19 minecraft:air
execute if score #zs room matches 1 run fill -19 209 1 -2 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 20 -1 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill -20 201 20 -20 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -1 201 20 -1 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 201 39 -2 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -19 201 20 -2 208 38 minecraft:air
execute if score #zs room matches 3 run fill -19 209 20 -2 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -8 200 7 -7 200 8 minecraft:moss_block
execute if score #zs room matches 3 run fill -13 200 13 -12 200 14 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -12 200 18 -11 200 19 minecraft:moss_block
execute if score #zs room matches 3 run fill -9 200 11 -6 200 14 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -14 200 33 -13 200 34 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -20 206 13 -20 206 16 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 0 -20 210 0 minecraft:oak_log
execute if score #zs room matches 3 run fill -20 209 5 -20 210 10 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -1 202 11 -1 204 16 minecraft:stone
execute if score #zs room matches 3 run fill -1 202 2 -1 203 2 minecraft:stone
execute if score #zs room matches 3 run fill -1 202 1 -1 205 5 minecraft:cobblestone
execute if score #zs room matches 3 run fill -17 201 0 -15 204 0 minecraft:moss_block
execute if score #zs room matches 3 run fill -14 209 0 -12 210 0 minecraft:moss_block
execute if score #zs room matches 3 run fill -16 210 0 -12 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 203 27 -20 203 31 minecraft:moss_block
execute if score #zs room matches 3 run fill -20 201 28 -20 210 28 minecraft:oak_log
execute if score #zs room matches 3 run fill -20 203 35 -20 203 36 minecraft:cobblestone
execute if score #zs room matches 3 run fill -1 210 30 -1 210 34 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -1 207 29 -1 207 30 minecraft:stone
execute if score #zs room matches 3 run fill -1 206 26 -1 209 31 minecraft:stone
execute if score #zs room matches 3 run fill -5 201 39 -5 210 39 minecraft:oak_log
execute if score #zs room matches 3 run fill -6 204 39 -5 206 39 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill -20 206 39 -20 206 39 minecraft:moss_block
execute if score #zs room matches 3 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 1 -2 210 19 minecraft:air
execute if score #zs room matches 3 run fill -20 210 20 -20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -1 210 20 -1 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 39 -2 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 20 -2 210 38 minecraft:air
execute if score #zs room matches 3 run fill -6 201 15 -2 201 15 minecraft:podzol
execute if score #zs room matches 3 run fill -5 201 16 -5 201 24 minecraft:podzol
execute if score #zs room matches 3 run fill -2 201 16 -2 201 16 minecraft:podzol
execute if score #zs room matches 3 run fill -19 201 17 -15 201 17 minecraft:podzol
execute if score #zs room matches 3 run fill -15 201 18 -15 201 24 minecraft:podzol
execute if score #zs room matches 3 run fill -19 201 21 -16 201 21 minecraft:podzol
execute if score #zs room matches 3 run fill -19 201 22 -18 201 22 minecraft:podzol
execute if score #zs room matches 3 run fill -19 201 23 -19 201 23 minecraft:podzol
execute if score #zs room matches 3 run fill -4 201 24 -2 201 24 minecraft:podzol
execute if score #zs room matches 3 run fill -14 201 25 -13 201 25 minecraft:podzol
execute if score #zs room matches 3 run fill -13 201 26 -13 201 31 minecraft:podzol
execute if score #zs room matches 3 run fill -19 201 29 -19 201 31 minecraft:podzol
execute if score #zs room matches 3 run fill -18 201 30 -18 201 31 minecraft:podzol
execute if score #zs room matches 3 run fill -17 201 31 -14 201 31 minecraft:podzol
execute if score #zs room matches 3 run fill -4 201 16 -3 201 17 minecraft:dirt
execute if score #zs room matches 3 run fill -4 202 16 -3 202 17 minecraft:podzol
execute if score #zs room matches 3 run fill -2 201 17 -2 201 18 minecraft:dirt
execute if score #zs room matches 3 run fill -2 202 17 -2 202 18 minecraft:podzol
execute if score #zs room matches 3 run fill -19 201 18 -16 201 18 minecraft:dirt
execute if score #zs room matches 3 run fill -19 202 18 -16 202 18 minecraft:podzol
execute if score #zs room matches 3 run fill -4 201 18 -4 201 23 minecraft:dirt
execute if score #zs room matches 3 run fill -4 202 18 -4 202 23 minecraft:podzol
execute if score #zs room matches 3 run fill -19 201 19 -19 201 20 minecraft:dirt
execute if score #zs room matches 3 run fill -19 202 19 -19 202 20 minecraft:podzol
execute if score #zs room matches 3 run fill -16 201 19 -16 201 20 minecraft:dirt
execute if score #zs room matches 3 run fill -16 202 19 -16 202 20 minecraft:podzol
execute if score #zs room matches 3 run fill -18 201 20 -17 201 20 minecraft:dirt
execute if score #zs room matches 3 run fill -18 202 20 -17 202 20 minecraft:podzol
execute if score #zs room matches 3 run fill -17 201 22 -16 201 30 minecraft:dirt
execute if score #zs room matches 4 run fill -17 202 22 -16 202 30 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 23 -18 201 29 minecraft:dirt
execute if score #zs room matches 4 run fill -18 202 23 -18 202 29 minecraft:podzol
execute if score #zs room matches 4 run fill -3 201 23 -2 201 23 minecraft:dirt
execute if score #zs room matches 4 run fill -3 202 23 -2 202 23 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 24 -19 201 28 minecraft:dirt
execute if score #zs room matches 4 run fill -19 202 24 -19 202 28 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 25 -15 201 30 minecraft:dirt
execute if score #zs room matches 4 run fill -15 202 25 -15 202 30 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 26 -14 201 30 minecraft:dirt
execute if score #zs room matches 4 run fill -14 202 26 -14 202 30 minecraft:podzol
execute if score #zs room matches 4 run fill -3 201 18 -3 202 22 minecraft:dirt
execute if score #zs room matches 4 run fill -3 203 18 -3 203 22 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 19 -17 202 19 minecraft:dirt
execute if score #zs room matches 4 run fill -18 203 19 -17 203 19 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 19 -2 202 22 minecraft:dirt
execute if score #zs room matches 4 run fill -2 203 19 -2 203 22 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 11 -10 207 11 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -11 208 11 -10 208 11 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 12 -10 207 12 minecraft:stone
execute if score #zs room matches 4 run fill -11 208 12 -10 208 12 minecraft:podzol
execute if score #zs room matches 4 run fill -11 186 26 -3 199 33 minecraft:stone
execute if score #zs room matches 5 run fill -20 186 33 -13 199 39 minecraft:stone
execute if score #zs room matches 5 run fill -10 186 27 -4 186 32 minecraft:moss_block
execute if score #zs room matches 5 run fill -10 187 27 -4 188 32 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -10 189 27 -4 201 32 minecraft:air
execute if score #zs room matches 6 run fill -19 186 34 -14 186 38 minecraft:moss_block
execute if score #zs room matches 6 run fill -19 187 34 -14 188 38 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 6 run fill -19 189 34 -14 201 38 minecraft:air
execute if score #zs room matches 6 positioned -17 201 15 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 6 positioned -12 201 6 run function rlk:room/prop/f_log_z
execute if score #zs room matches 6 positioned -10 201 33 run function rlk:room/prop/f_log_x
execute if score #zs room matches 6 positioned -17 203 23 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 6 positioned -18 201 10 run function rlk:room/prop/f_petal
execute if score #zs room matches 6 positioned -17 202 31 run function rlk:room/prop/f_petal
execute if score #zs room matches 6 positioned -15 201 12 run function rlk:room/prop/f_flower
execute if score #zs room matches 6 positioned -13 201 2 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned -12 201 21 run function rlk:room/prop/f_flower
execute if score #zs room matches 6 positioned -11 201 30 run function rlk:room/prop/f_petal
execute if score #zs room matches 6 positioned -19 201 36 run function rlk:room/prop/f_flower
execute if score #zs room matches 6 positioned -19 201 6 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned -15 202 22 run function rlk:room/prop/f_flower
execute if score #zs room matches 6 positioned -8 201 27 run function rlk:room/prop/f_moss
execute if score #zs room matches 6 positioned -17 201 38 run function rlk:room/prop/f_flower
execute if score #zs room matches 6 positioned -15 201 15 run function rlk:room/prop/f_flower
return 7
