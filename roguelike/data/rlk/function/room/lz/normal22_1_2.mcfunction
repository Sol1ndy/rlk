# 구역 건설 (normal22_1, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -13 200 -14 -10 200 -12 minecraft:moss_block
execute if score #zs room matches 2 run fill -18 200 -17 -14 200 -15 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -20 210 -9 -20 210 -5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 204 -4 -20 206 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 201 -17 -20 203 -14 minecraft:stone
execute if score #zs room matches 2 run fill -20 207 -4 -20 208 -1 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -20 204 -5 -20 207 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 205 -6 -1 206 -1 minecraft:stone
execute if score #zs room matches 2 run fill -1 210 -3 -1 210 -3 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 201 -12 -1 203 -7 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 202 -13 -1 205 -13 minecraft:stone
execute if score #zs room matches 2 run fill -1 209 -17 -1 210 -17 minecraft:stone
execute if score #zs room matches 2 run fill -1 201 -18 -1 210 -18 minecraft:oak_log
execute if score #zs room matches 2 run fill -6 202 -20 -4 204 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -12 201 -20 -12 210 -20 minecraft:oak_log
execute if score #zs room matches 2 run fill -18 210 -20 -16 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -13 201 -1 -13 210 -1 minecraft:oak_log
execute if score #zs room matches 2 run fill -20 201 -1 -20 210 -1 minecraft:oak_log
execute if score #zs room matches 2 run fill -13 201 -1 -10 203 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -10 204 -1 -7 206 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -14 204 -1 -11 207 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -19 209 -1 -16 210 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -5 201 -12 -3 201 -11 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 -11 -2 201 -10 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 -10 -5 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 -6 -4 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 -3 -2 201 -3 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 -2 -3 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 -10 -3 201 -7 minecraft:dirt
execute if score #zs room matches 2 run fill -4 202 -10 -3 202 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 -9 -2 201 -7 minecraft:dirt
execute if score #zs room matches 2 run fill -2 202 -9 -2 202 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 -6 -3 201 -4 minecraft:dirt
execute if score #zs room matches 2 run fill -3 202 -6 -3 202 -4 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 -6 -2 207 -5 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -2 208 -6 -2 208 -5 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 -4 -2 207 -4 minecraft:stone
execute if score #zs room matches 2 run fill -2 208 -4 -2 208 -4 minecraft:podzol
execute if score #zs room matches 2 positioned -2 202 -3 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -19 201 -19 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned -7 201 -15 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -4 202 -5 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -12 201 -8 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned -18 201 -6 run function rlk:room/prop/f_grass
return 3
