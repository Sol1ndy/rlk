# 구역 건설 (normal20_1, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -4 200 -7 -2 200 -6 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -20 203 -9 -20 203 -8 minecraft:stone
execute if score #zs room matches 2 run fill -20 205 -18 -20 206 -17 minecraft:stone
execute if score #zs room matches 2 run fill -20 210 -6 -20 210 -2 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 209 -6 -1 210 -4 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 209 -15 -1 210 -12 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 209 -9 -1 210 -4 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 208 -19 -1 209 -14 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 201 -5 -1 204 -5 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 210 -10 -1 210 -10 minecraft:moss_block
execute if score #zs room matches 2 run fill -9 204 -20 -7 207 -20 minecraft:stone
execute if score #zs room matches 2 run fill -20 209 -20 -15 210 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -5 201 -20 -5 210 -20 minecraft:oak_log
execute if score #zs room matches 2 run fill -12 208 -20 -11 208 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -7 204 -20 -7 207 -20 minecraft:stone
execute if score #zs room matches 2 run fill -9 210 -1 -6 210 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -2 210 -1 -2 210 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -11 204 -1 -11 207 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -7 210 -1 -2 210 -1 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -12 201 -19 -10 201 -19 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -19 -4 201 -19 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 -18 -11 201 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 -18 -3 201 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 -17 -12 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 -17 -3 201 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -11 201 -15 -6 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 -14 -5 201 -12 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 -13 -4 201 -13 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 -19 -7 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill -9 202 -19 -7 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -10 201 -18 -10 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill -10 202 -18 -10 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -18 -6 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill -6 202 -18 -6 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -11 201 -17 -11 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill -11 202 -17 -11 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 -17 -5 201 -15 minecraft:dirt
execute if score #zs room matches 2 run fill -5 202 -17 -5 202 -15 minecraft:podzol
execute if score #zs room matches 2 positioned -15 201 -2 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned -18 201 -12 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -19 201 -3 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -12 201 -12 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -11 201 -10 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -8 203 -19 run function rlk:room/prop/f_flower
execute if score #zs room matches 3 positioned -4 201 -5 run function rlk:room/prop/f_tree_a
return 3
