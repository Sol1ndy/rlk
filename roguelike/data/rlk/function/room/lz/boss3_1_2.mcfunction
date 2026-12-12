# 구역 건설 (boss3_1, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -10 200 -13 -8 200 -11 minecraft:moss_block
execute if score #zs room matches 2 run fill -13 200 -14 -11 200 -12 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -12 200 -12 -8 200 -11 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -20 201 -17 -20 204 -12 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 209 -6 -20 209 -6 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -20 210 -18 -20 210 -13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 201 -19 -20 210 -19 minecraft:oak_log
execute if score #zs room matches 2 run fill -1 209 -9 -1 210 -6 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 206 -14 -1 206 -9 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -1 210 -17 -1 210 -13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 201 -14 -1 203 -11 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 201 -9 -1 203 -9 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 209 -15 -1 210 -12 minecraft:stone
execute if score #zs room matches 2 run fill -20 210 -20 -18 210 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -4 203 -20 -4 205 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -4 206 -20 -1 207 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -16 202 -20 -13 202 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -20 202 -20 -19 203 -20 minecraft:stone
execute if score #zs room matches 2 run fill -11 210 -20 -11 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -10 202 -1 -7 203 -1 minecraft:stone
execute if score #zs room matches 2 run fill -17 201 -1 -17 210 -1 minecraft:oak_log
execute if score #zs room matches 2 run fill -7 206 -1 -5 207 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -17 209 -1 -13 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -17 201 -1 -17 210 -1 minecraft:oak_log
execute if score #zs room matches 2 run fill -5 201 -1 -3 202 -1 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 201 -19 -17 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -18 -15 201 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -17 -14 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 -16 -13 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 -15 -15 201 -8 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -10 -16 201 -8 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -9 -17 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -16 -17 201 -10 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -16 -17 202 -10 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -15 -16 201 -11 minecraft:dirt
execute if score #zs room matches 2 run fill -16 202 -15 -16 202 -11 minecraft:podzol
execute if score #zs room matches 2 positioned -15 201 -5 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 2 positioned -7 201 -18 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -5 201 -7 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -7 201 -10 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned -10 201 -10 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -10 201 -13 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -16 201 -7 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -14 201 -6 run function rlk:room/prop/f_flower
execute if score #zs room matches 3 positioned -4 201 -17 run function rlk:room/prop/f_tree_a
return 3
