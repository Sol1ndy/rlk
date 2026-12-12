# 구역 건설 (first4_1, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -16 200 14 -14 200 16 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 201 12 -20 210 12 minecraft:oak_log
execute if score #zs room matches 2 run fill -20 201 6 -20 210 6 minecraft:oak_log
execute if score #zs room matches 2 run fill -20 206 15 -20 208 15 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -20 201 16 -20 210 16 minecraft:oak_log
execute if score #zs room matches 2 run fill -20 203 0 -20 204 5 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 210 1 -1 210 4 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 205 10 -1 206 13 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -1 209 5 -1 210 7 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 209 12 -1 210 14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 201 0 -1 210 0 minecraft:oak_log
execute if score #zs room matches 2 run fill -1 205 1 -1 208 6 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -2 205 0 -1 205 0 minecraft:stone
execute if score #zs room matches 2 run fill -11 202 0 -11 203 0 minecraft:stone
execute if score #zs room matches 2 run fill -12 208 0 -8 210 0 minecraft:stone
execute if score #zs room matches 2 run fill -4 201 19 -4 210 19 minecraft:oak_log
execute if score #zs room matches 2 run fill -7 202 19 -5 203 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -18 204 19 -17 206 19 minecraft:stone
execute if score #zs room matches 2 run fill -6 201 19 -6 210 19 minecraft:oak_log
execute if score #zs room matches 2 run fill -20 209 19 -16 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -18 203 19 -18 203 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -12 201 1 -8 201 1 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 2 -7 201 2 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 3 -15 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill -8 201 3 -7 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 4 -14 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 5 -9 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 1 -13 201 2 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 1 -13 202 2 minecraft:podzol
execute if score #zs room matches 2 run fill -12 201 2 -10 201 4 minecraft:dirt
execute if score #zs room matches 2 run fill -12 202 2 -10 202 4 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 3 -13 201 3 minecraft:dirt
execute if score #zs room matches 2 run fill -14 202 3 -13 202 3 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 3 -9 201 4 minecraft:dirt
execute if score #zs room matches 2 run fill -9 202 3 -9 202 4 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 4 -13 201 4 minecraft:dirt
execute if score #zs room matches 2 run fill -13 202 4 -13 202 4 minecraft:podzol
execute if score #zs room matches 2 positioned -9 201 15 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 2 positioned -4 201 14 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -10 201 9 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -4 201 16 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -16 201 15 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned -9 202 1 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -14 202 5 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -13 201 10 run function rlk:room/prop/f_grass
return 3
