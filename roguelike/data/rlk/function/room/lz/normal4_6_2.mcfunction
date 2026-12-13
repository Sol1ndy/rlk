# 구역 건설 (normal4_6, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -6 200 -15 -2 200 -13 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -12 200 -17 -11 200 -15 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 201 -12 -20 210 -12 minecraft:oak_log
execute if score #zs room matches 2 run fill -20 201 -16 -20 203 -11 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 201 -15 -20 201 -15 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 201 -11 -1 210 -11 minecraft:oak_log
execute if score #zs room matches 2 run fill -1 201 -14 -1 202 -10 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -1 201 -3 -1 210 -3 minecraft:oak_log
execute if score #zs room matches 2 run fill -1 204 -5 -1 207 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 207 -11 -1 209 -10 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 205 -15 -1 207 -15 minecraft:cobblestone
execute if score #zs room matches 2 run fill -17 201 -20 -12 202 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -6 201 -20 -2 202 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -14 202 -20 -13 202 -20 minecraft:stone
execute if score #zs room matches 2 run fill -12 207 -20 -7 210 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -8 202 -20 -7 202 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -19 204 -20 -15 205 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -6 210 -1 -6 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -4 210 -1 -3 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -10 208 -1 -5 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -11 210 -1 -6 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -13 201 -1 -13 210 -1 minecraft:oak_log
execute if score #zs room matches 2 run fill -11 206 -1 -11 208 -1 minecraft:stone
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -9 201 -5 -7 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -4 -2 201 -2 minecraft:podzol
execute if score #zs room matches 2 positioned -7 201 -19 run function rlk:room/prop/f_stump
execute if score #zs room matches 2 positioned -14 201 -17 run function rlk:room/prop/f_stump
execute if score #zs room matches 2 positioned -6 201 -17 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 2 positioned -7 202 -3 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -8 202 -4 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -11 201 -10 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -10 201 -9 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -18 201 -12 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned -17 201 -15 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -19 201 -17 run function rlk:room/prop/f_flower
return 3
