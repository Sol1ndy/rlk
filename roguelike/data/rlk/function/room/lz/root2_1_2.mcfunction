# 구역 건설 (root2_1, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 3 run fill -13 200 -13 -12 200 -12 minecraft:moss_block
execute if score #zs room matches 3 run fill -18 200 8 -14 200 9 minecraft:moss_block
execute if score #zs room matches 3 run fill -20 210 -13 -20 210 -8 minecraft:stone
execute if score #zs room matches 3 run fill -20 206 -14 -20 209 -14 minecraft:stone
execute if score #zs room matches 3 run fill -20 208 -20 -20 210 -18 minecraft:stone
execute if score #zs room matches 3 run fill -1 201 -12 -1 202 -8 minecraft:stone
execute if score #zs room matches 4 run fill -1 207 -8 -1 208 -7 minecraft:moss_block
execute if score #zs room matches 4 run fill -1 203 -4 -1 204 -4 minecraft:moss_block
execute if score #zs room matches 4 run fill -1 201 -5 -1 201 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill -7 203 -20 -6 205 -20 minecraft:stone
execute if score #zs room matches 4 run fill -14 201 -20 -13 204 -20 minecraft:moss_block
execute if score #zs room matches 4 run fill -13 202 -20 -9 205 -20 minecraft:moss_block
execute if score #zs room matches 4 run fill -11 205 -20 -8 208 -20 minecraft:stone
execute if score #zs room matches 4 run fill -13 201 -20 -10 202 -20 minecraft:moss_block
execute if score #zs room matches 4 run fill -1 201 -20 -1 210 -20 minecraft:oak_log
execute if score #zs room matches 4 run fill -20 210 16 -20 210 18 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 207 15 -20 208 16 minecraft:stone
execute if score #zs room matches 4 run fill -20 205 0 -20 207 4 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 202 14 -20 205 15 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 204 12 -20 205 15 minecraft:stone
execute if score #zs room matches 4 run fill -20 203 6 -20 206 6 minecraft:moss_block
execute if score #zs room matches 4 run fill -1 202 8 -1 202 13 minecraft:moss_block
execute if score #zs room matches 4 run fill -1 201 6 -1 210 6 minecraft:oak_log
execute if score #zs room matches 4 run fill -1 210 12 -1 210 17 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -1 210 7 -1 210 8 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 205 17 -1 205 17 minecraft:cobblestone
execute if score #zs room matches 4 run fill -17 209 19 -12 209 19 minecraft:stone
execute if score #zs room matches 4 run fill -20 210 19 -16 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -10 205 19 -10 206 19 minecraft:stone
execute if score #zs room matches 4 run fill -6 206 19 -6 207 19 minecraft:stone
execute if score #zs room matches 4 run fill -8 203 19 -6 204 19 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -19 -2 210 -1 minecraft:air
execute if score #zs room matches 4 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 0 -2 210 18 minecraft:air
execute if score #zs room matches 4 run fill -17 201 -19 -17 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -14 -15 201 -14 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -13 -15 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -11 -16 201 -11 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -10 -16 201 -10 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -6 -13 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -5 -14 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -4 -15 201 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -3 -17 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 5 -2 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 6 -4 201 6 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 6 -2 201 6 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 7 -6 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 12 -17 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 13 -16 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 14 -15 201 14 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 14 -7 201 14 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 15 -15 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 15 -7 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 16 -4 201 16 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 16 -2 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 17 -3 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 18 -16 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -19 -18 201 -19 minecraft:dirt
execute if score #zs room matches 4 run fill -19 202 -19 -18 202 -19 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -18 -18 201 -15 minecraft:dirt
execute if score #zs room matches 4 run fill -18 202 -18 -18 202 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -14 -17 201 -12 minecraft:dirt
execute if score #zs room matches 4 run fill -17 202 -14 -17 202 -12 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -13 -19 201 -12 minecraft:dirt
execute if score #zs room matches 4 run fill -19 202 -13 -19 202 -12 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -13 -16 201 -12 minecraft:dirt
execute if score #zs room matches 4 run fill -16 202 -13 -16 202 -12 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -12 -18 201 -12 minecraft:dirt
execute if score #zs room matches 4 run fill -18 202 -12 -18 202 -12 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -10 -17 201 -4 minecraft:dirt
execute if score #zs room matches 4 run fill -19 202 -10 -17 202 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -9 -16 201 -5 minecraft:dirt
execute if score #zs room matches 4 run fill -16 202 -9 -16 202 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -6 -15 201 -6 minecraft:dirt
execute if score #zs room matches 4 run fill -15 202 -6 -15 202 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -3 201 6 -3 201 7 minecraft:dirt
execute if score #zs room matches 4 run fill -3 202 6 -3 202 7 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 7 -4 201 7 minecraft:dirt
execute if score #zs room matches 4 run fill -5 202 7 -4 202 7 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 7 -2 201 7 minecraft:dirt
execute if score #zs room matches 4 run fill -2 202 7 -2 202 7 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 8 -5 201 15 minecraft:dirt
execute if score #zs room matches 4 run fill -5 202 8 -5 202 15 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 13 -18 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill -19 202 13 -18 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 14 -17 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill -17 202 14 -17 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 14 -6 201 15 minecraft:dirt
execute if score #zs room matches 4 run fill -6 202 14 -6 202 15 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 15 -16 201 17 minecraft:dirt
execute if score #zs room matches 4 run fill -16 202 15 -16 202 17 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 15 -2 201 15 minecraft:dirt
execute if score #zs room matches 4 run fill -4 202 15 -2 202 15 minecraft:podzol
execute if score #zs room matches 4 run fill -3 201 16 -3 201 16 minecraft:dirt
execute if score #zs room matches 4 run fill -3 202 16 -3 202 16 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -18 -19 202 -14 minecraft:dirt
execute if score #zs room matches 4 run fill -19 203 -18 -19 203 -14 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -14 -18 202 -13 minecraft:dirt
execute if score #zs room matches 4 run fill -18 203 -14 -18 203 -13 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 8 -2 202 14 minecraft:dirt
execute if score #zs room matches 4 run fill -4 203 8 -2 203 14 minecraft:podzol
execute if score #zs room matches 4 positioned -5 201 -13 run function rlk:room/prop/f_bush_b
execute if score #zs room matches 4 positioned -5 203 8 run function rlk:room/prop/f_stump
execute if score #zs room matches 4 positioned -4 201 1 run function rlk:room/prop/f_log_z
execute if score #zs room matches 4 positioned -4 201 -8 run function rlk:room/prop/f_flower
execute if score #zs room matches 4 positioned -15 201 7 run function rlk:room/prop/f_flower
execute if score #zs room matches 4 positioned -4 201 -16 run function rlk:room/prop/f_flower
execute if score #zs room matches 4 positioned -19 201 0 run function rlk:room/prop/f_flower
execute if score #zs room matches 4 positioned -4 201 -4 run function rlk:room/prop/f_grass
execute if score #zs room matches 4 positioned -6 201 -8 run function rlk:room/prop/f_flower
execute if score #zs room matches 4 positioned -4 201 -3 run function rlk:room/prop/f_grass
execute if score #zs room matches 4 positioned -18 203 14 run function rlk:room/prop/f_flower
execute if score #zs room matches 4 positioned -16 203 -9 run function rlk:room/prop/f_grass
execute if score #zs room matches 4 positioned -9 201 -16 run function rlk:room/prop/f_petal
execute if score #zs room matches 4 positioned -5 201 -18 run function rlk:room/prop/f_flower
return 5
