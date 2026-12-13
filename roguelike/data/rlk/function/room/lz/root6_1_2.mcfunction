# 구역 건설 (root6_1, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -1 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -20 201 0 -20 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -1 201 0 -1 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -19 201 19 -2 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -19 201 0 -2 208 18 minecraft:air
execute if score #zs room matches 3 run fill -19 209 0 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -19 200 -12 -17 200 -11 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -9 200 -12 -6 200 -11 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -4 200 -10 -2 200 -8 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -8 200 13 -5 200 15 minecraft:moss_block
execute if score #zs room matches 3 run fill -12 200 11 -8 200 12 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -7 200 -5 -3 200 -3 minecraft:moss_block
execute if score #zs room matches 3 run fill -20 203 -3 -20 203 -2 minecraft:stone
execute if score #zs room matches 3 run fill -20 209 -19 -20 210 -16 minecraft:cobblestone
execute if score #zs room matches 3 run fill -20 208 -15 -20 209 -15 minecraft:stone
execute if score #zs room matches 3 run fill -20 207 -12 -20 210 -7 minecraft:stone
execute if score #zs room matches 4 run fill -1 207 -12 -1 210 -7 minecraft:cobblestone
execute if score #zs room matches 4 run fill -1 209 -12 -1 210 -10 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 208 -15 -1 208 -11 minecraft:cobblestone
execute if score #zs room matches 4 run fill -1 201 -11 -1 210 -11 minecraft:oak_log
execute if score #zs room matches 4 run fill -13 203 -20 -12 205 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -13 204 -20 -10 206 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -6 210 -20 -2 210 -20 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 210 5 -20 210 5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 205 11 -20 206 16 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -20 202 8 -20 203 8 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 208 8 -20 209 12 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 201 2 -20 210 2 minecraft:oak_log
execute if score #zs room matches 4 run fill -20 202 4 -20 203 9 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -1 210 14 -1 210 16 minecraft:cobblestone
execute if score #zs room matches 4 run fill -1 210 0 -1 210 4 minecraft:cobblestone
execute if score #zs room matches 4 run fill -1 203 3 -1 205 3 minecraft:moss_block
execute if score #zs room matches 4 run fill -1 207 14 -1 208 19 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -1 201 15 -1 202 18 minecraft:stone
execute if score #zs room matches 4 run fill -1 207 3 -1 209 8 minecraft:moss_block
execute if score #zs room matches 4 run fill -10 209 19 -5 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -18 205 19 -15 206 19 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -18 210 19 -14 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -18 203 19 -13 205 19 minecraft:moss_block
execute if score #zs room matches 4 run fill -14 210 19 -9 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -6 202 19 -4 202 19 minecraft:stone
execute if score #zs room matches 4 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -19 -2 210 -1 minecraft:air
execute if score #zs room matches 4 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 0 -2 210 18 minecraft:air
execute if score #zs room matches 4 run fill -19 201 -8 -18 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -7 -16 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -6 -14 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -5 -13 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -4 -15 201 4 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 -1 -4 201 0 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 0 -5 201 4 minecraft:podzol
execute if score #zs room matches 4 run fill -3 201 0 -2 201 0 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 1 -2 201 1 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 4 -16 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 5 -17 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 5 -6 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 6 -6 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 7 -2 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 8 -3 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 9 -4 201 9 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -6 -17 201 -6 minecraft:dirt
execute if score #zs room matches 4 run fill -19 202 -6 -17 202 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -5 -15 201 -5 minecraft:dirt
execute if score #zs room matches 4 run fill -17 202 -5 -15 202 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -4 -16 201 3 minecraft:dirt
execute if score #zs room matches 4 run fill -16 202 -4 -16 202 3 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 1 -3 201 7 minecraft:dirt
execute if score #zs room matches 4 run fill -4 202 1 -3 202 7 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 2 -2 201 6 minecraft:dirt
execute if score #zs room matches 4 run fill -2 202 2 -2 202 6 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 3 -17 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill -17 202 3 -17 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 5 -5 201 7 minecraft:dirt
execute if score #zs room matches 4 run fill -5 202 5 -5 202 7 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -5 -18 202 -1 minecraft:dirt
execute if score #zs room matches 4 run fill -19 203 -5 -18 203 -1 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -4 -17 202 2 minecraft:dirt
execute if score #zs room matches 4 run fill -17 203 -4 -17 203 2 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 -6 -2 205 -5 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -2 206 -6 -2 206 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 7 -16 205 8 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -17 206 7 -16 206 8 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 -4 -2 205 -3 minecraft:stone
execute if score #zs room matches 4 run fill -2 206 -4 -2 206 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 0 -18 207 1 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -19 208 0 -18 208 1 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 2 -18 207 5 minecraft:stone
execute if score #zs room matches 4 run fill -19 208 2 -18 208 5 minecraft:podzol
execute if score #zs room matches 4 positioned -17 201 -16 run function rlk:room/prop/f_log_x
execute if score #zs room matches 4 positioned -16 201 -8 run function rlk:room/prop/f_bush_b
execute if score #zs room matches 4 positioned -13 202 -5 run function rlk:room/prop/f_stump
execute if score #zs room matches 4 positioned -19 201 14 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 4 positioned -11 201 -7 run function rlk:room/prop/f_grass
execute if score #zs room matches 4 positioned -8 201 0 run function rlk:room/prop/f_moss
execute if score #zs room matches 4 positioned -6 202 6 run function rlk:room/prop/f_grass
execute if score #zs room matches 4 positioned -16 201 18 run function rlk:room/prop/f_flower
execute if score #zs room matches 4 positioned -3 202 8 run function rlk:room/prop/f_petal
execute if score #zs room matches 4 positioned -3 201 11 run function rlk:room/prop/f_flower
execute if score #zs room matches 4 positioned -16 203 -2 run function rlk:room/prop/f_grass
execute if score #zs room matches 4 positioned -3 203 5 run function rlk:room/prop/f_flower
execute if score #zs room matches 4 positioned -8 201 7 run function rlk:room/prop/f_grass
execute if score #zs room matches 4 positioned -6 201 -11 run function rlk:room/prop/f_grass
return 5
