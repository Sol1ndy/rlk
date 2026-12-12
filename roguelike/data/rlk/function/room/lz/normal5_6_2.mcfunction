# 구역 건설 (normal5_6, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 2 run fill -19 201 20 -2 208 38 minecraft:air
execute if score #zs room matches 2 run fill -19 209 20 -2 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -8 200 7 -7 200 8 minecraft:moss_block
execute if score #zs room matches 3 run fill -5 200 1 -3 200 4 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -11 200 1 -8 200 4 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -20 201 2 -20 201 3 minecraft:moss_block
execute if score #zs room matches 3 run fill -20 206 8 -20 206 13 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill -20 201 1 -20 203 4 minecraft:stone
execute if score #zs room matches 3 run fill -20 210 1 -20 210 3 minecraft:stone
execute if score #zs room matches 3 run fill -1 209 11 -1 210 14 minecraft:stone
execute if score #zs room matches 3 run fill -1 203 8 -1 203 8 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill -1 210 2 -1 210 3 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -1 209 13 -1 210 17 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill -1 210 1 -1 210 6 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -1 201 9 -1 210 9 minecraft:oak_log
execute if score #zs room matches 3 run fill -14 210 0 -10 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -17 209 0 -12 209 0 minecraft:cobblestone
execute if score #zs room matches 3 run fill -14 203 0 -11 205 0 minecraft:stone
execute if score #zs room matches 3 run fill -18 201 0 -18 210 0 minecraft:oak_log
execute if score #zs room matches 3 run fill -17 209 0 -17 210 0 minecraft:moss_block
execute if score #zs room matches 3 run fill -20 210 22 -20 210 24 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill -20 201 32 -20 204 36 minecraft:stone
execute if score #zs room matches 3 run fill -20 209 38 -20 209 38 minecraft:stone
execute if score #zs room matches 3 run fill -1 209 33 -1 210 35 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -1 202 26 -1 202 26 minecraft:stone
execute if score #zs room matches 3 run fill -1 201 32 -1 210 32 minecraft:oak_log
execute if score #zs room matches 3 run fill -1 209 33 -1 210 37 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -13 201 39 -13 210 39 minecraft:oak_log
execute if score #zs room matches 3 run fill -8 202 39 -3 205 39 minecraft:cobblestone
execute if score #zs room matches 3 run fill -9 201 39 -9 202 39 minecraft:moss_block
execute if score #zs room matches 3 run fill -15 207 39 -11 210 39 minecraft:cobblestone
execute if score #zs room matches 3 run fill -7 203 39 -4 204 39 minecraft:cobblestone
execute if score #zs room matches 3 run fill -18 208 39 -17 210 39 minecraft:cobblestone
execute if score #zs room matches 3 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 1 -2 210 19 minecraft:air
execute if score #zs room matches 3 run fill -20 210 20 -20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -1 210 20 -1 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 39 -2 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 20 -2 210 38 minecraft:air
execute if score #zs room matches 3 run fill -5 201 13 -2 201 23 minecraft:podzol
execute if score #zs room matches 3 run fill -6 201 14 -6 201 15 minecraft:podzol
execute if score #zs room matches 3 run fill -19 201 15 -13 201 15 minecraft:podzol
execute if score #zs room matches 3 run fill -7 201 15 -7 201 15 minecraft:podzol
execute if score #zs room matches 3 run fill -15 201 16 -15 201 25 minecraft:podzol
execute if score #zs room matches 3 run fill -19 201 24 -16 201 25 minecraft:podzol
execute if score #zs room matches 3 run fill -18 201 26 -18 201 26 minecraft:podzol
execute if score #zs room matches 3 run fill -13 201 28 -11 201 29 minecraft:podzol
execute if score #zs room matches 3 run fill -15 201 29 -14 201 29 minecraft:podzol
execute if score #zs room matches 3 run fill -10 201 29 -9 201 30 minecraft:podzol
execute if score #zs room matches 3 run fill -12 201 30 -12 201 38 minecraft:podzol
execute if score #zs room matches 3 run fill -8 201 30 -8 201 33 minecraft:podzol
execute if score #zs room matches 3 run fill -9 201 31 -9 201 31 minecraft:podzol
execute if score #zs room matches 3 run fill -7 201 32 -3 201 33 minecraft:podzol
execute if score #zs room matches 3 run fill -2 201 33 -2 201 38 minecraft:podzol
execute if score #zs room matches 3 run fill -3 201 34 -3 201 34 minecraft:podzol
execute if score #zs room matches 3 run fill -10 201 36 -10 201 38 minecraft:podzol
execute if score #zs room matches 3 run fill -11 201 37 -11 201 38 minecraft:podzol
execute if score #zs room matches 3 run fill -13 201 38 -13 201 38 minecraft:podzol
execute if score #zs room matches 3 run fill -19 201 16 -16 201 23 minecraft:dirt
execute if score #zs room matches 3 run fill -19 202 16 -16 202 23 minecraft:podzol
execute if score #zs room matches 3 run fill -11 201 30 -11 201 36 minecraft:dirt
execute if score #zs room matches 3 run fill -11 202 30 -11 202 36 minecraft:podzol
execute if score #zs room matches 3 run fill -10 201 31 -10 201 35 minecraft:dirt
execute if score #zs room matches 3 run fill -10 202 31 -10 202 35 minecraft:podzol
execute if score #zs room matches 3 run fill -9 201 32 -9 201 38 minecraft:dirt
execute if score #zs room matches 3 run fill -9 202 32 -9 202 38 minecraft:podzol
execute if score #zs room matches 3 run fill -8 201 34 -4 201 38 minecraft:dirt
execute if score #zs room matches 3 run fill -8 202 34 -4 202 38 minecraft:podzol
execute if score #zs room matches 3 run fill -3 201 35 -3 201 38 minecraft:dirt
execute if score #zs room matches 3 run fill -3 202 35 -3 202 38 minecraft:podzol
execute if score #zs room matches 3 positioned -3 201 3 run function rlk:room/prop/f_bush_b
execute if score #zs room matches 3 positioned -12 201 6 run function rlk:room/prop/f_log_z
execute if score #zs room matches 3 positioned -10 201 25 run function rlk:room/prop/f_rock_b
execute if score #zs room matches 3 positioned -6 201 9 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 3 positioned -13 201 12 run function rlk:room/prop/f_log_x
execute if score #zs room matches 3 positioned -7 201 28 run function rlk:room/prop/f_stump
execute if score #zs room matches 3 positioned -17 202 15 run function rlk:room/prop/f_stump
execute if score #zs room matches 3 positioned -16 201 4 run function rlk:room/prop/f_petal
execute if score #zs room matches 3 positioned -11 201 23 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned -5 201 2 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned -10 201 20 run function rlk:room/prop/f_flower
execute if score #zs room matches 3 positioned -3 201 8 run function rlk:room/prop/f_flower
execute if score #zs room matches 3 positioned -5 201 9 run function rlk:room/prop/f_petal
execute if score #zs room matches 3 positioned -9 201 18 run function rlk:room/prop/f_flower
execute if score #zs room matches 3 positioned -5 203 34 run function rlk:room/prop/f_flower
execute if score #zs room matches 3 positioned -18 203 21 run function rlk:room/prop/f_moss
execute if score #zs room matches 3 positioned -15 202 23 run function rlk:room/prop/f_petal
execute if score #zs room matches 3 positioned -13 201 18 run function rlk:room/prop/f_flower
execute if score #zs room matches 3 positioned -4 201 10 run function rlk:room/prop/f_flower
return 4
