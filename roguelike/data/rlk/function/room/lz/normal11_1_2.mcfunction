# 구역 건설 (normal11_1, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -12 200 -19 -8 200 -17 minecraft:moss_block
execute if score #zs room matches 2 run fill -9 200 -9 -7 200 -7 minecraft:moss_block
execute if score #zs room matches 2 run fill -8 200 -4 -6 200 -3 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -20 209 -5 -20 210 -2 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 204 -4 -20 206 -2 minecraft:stone
execute if score #zs room matches 2 run fill -20 201 -4 -20 202 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 201 -10 -1 210 -10 minecraft:oak_log
execute if score #zs room matches 2 run fill -1 209 -8 -1 210 -3 minecraft:stone
execute if score #zs room matches 2 run fill -1 203 -6 -1 204 -3 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 205 -14 -1 207 -13 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -1 209 -10 -1 210 -9 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 201 -15 -1 210 -15 minecraft:oak_log
execute if score #zs room matches 2 run fill -6 201 -20 -6 210 -20 minecraft:oak_log
execute if score #zs room matches 2 run fill -8 205 -20 -5 205 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -14 205 -20 -13 207 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -7 206 -20 -3 209 -20 minecraft:stone
execute if score #zs room matches 2 run fill -11 206 -20 -10 208 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -8 203 -1 -8 204 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -14 201 -1 -14 210 -1 minecraft:oak_log
execute if score #zs room matches 2 run fill -1 201 -1 -1 210 -1 minecraft:oak_log
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 201 -15 -17 201 -11 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -14 -16 201 -10 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -10 -17 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -7 -15 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -6 -17 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -6 -18 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -6 -18 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -8 -19 207 -7 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 208 -8 -19 208 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -10 -19 207 -9 minecraft:stone
execute if score #zs room matches 2 run fill -19 208 -10 -19 208 -9 minecraft:podzol
execute if score #zs room matches 2 positioned -3 201 -16 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned -4 201 -5 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned -17 202 -15 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -2 201 -15 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned -12 201 -4 run function rlk:room/prop/f_flower
return 3
