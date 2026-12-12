# 구역 건설 (first9_1, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -15 200 1 -12 200 2 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -8 200 14 -5 200 15 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -11 200 6 -10 200 7 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 209 6 -20 210 9 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 205 6 -20 208 8 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 204 2 -20 207 2 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -20 210 1 -20 210 6 minecraft:stone
execute if score #zs room matches 2 run fill -1 209 15 -1 210 15 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 201 13 -1 204 15 minecraft:stone
execute if score #zs room matches 2 run fill -1 210 2 -1 210 4 minecraft:stone
execute if score #zs room matches 2 run fill -1 210 2 -1 210 7 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 201 10 -1 210 10 minecraft:oak_log
execute if score #zs room matches 2 run fill -1 203 16 -1 203 19 minecraft:stone
execute if score #zs room matches 2 run fill -6 206 0 -3 209 0 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -7 208 0 -4 208 0 minecraft:moss_block
execute if score #zs room matches 2 run fill -13 205 0 -10 208 0 minecraft:stone
execute if score #zs room matches 2 run fill -14 204 0 -10 205 0 minecraft:stone
execute if score #zs room matches 2 run fill -5 209 0 -5 210 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 206 0 -16 208 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill -7 210 19 -2 210 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill -10 202 19 -10 203 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -14 204 19 -13 206 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill -6 203 19 -1 206 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -19 207 19 -14 209 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -7 201 1 -7 201 2 minecraft:podzol
execute if score #zs room matches 2 run fill -8 201 2 -8 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill -7 201 5 -6 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 6 -5 201 9 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 9 -2 201 9 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 1 -2 201 1 minecraft:dirt
execute if score #zs room matches 2 run fill -6 202 1 -2 202 1 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 2 -6 201 2 minecraft:dirt
execute if score #zs room matches 2 run fill -6 202 2 -6 202 2 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 5 -5 201 5 minecraft:dirt
execute if score #zs room matches 2 run fill -5 202 5 -5 202 5 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 6 -4 201 8 minecraft:dirt
execute if score #zs room matches 2 run fill -4 202 6 -4 202 8 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 7 -2 201 8 minecraft:dirt
execute if score #zs room matches 2 run fill -3 202 7 -2 202 8 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 2 -2 202 2 minecraft:dirt
execute if score #zs room matches 2 run fill -5 203 2 -2 203 2 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 3 -3 202 4 minecraft:dirt
execute if score #zs room matches 2 run fill -5 203 3 -3 203 4 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 5 -3 202 5 minecraft:dirt
execute if score #zs room matches 2 run fill -4 203 5 -3 203 5 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 6 -2 202 6 minecraft:dirt
execute if score #zs room matches 2 run fill -3 203 6 -2 203 6 minecraft:podzol
execute if score #zs room matches 2 run fill -7 201 3 -6 207 4 minecraft:stone
execute if score #zs room matches 2 run fill -7 208 3 -6 208 4 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 3 -2 207 5 minecraft:stone
execute if score #zs room matches 2 run fill -2 208 3 -2 208 5 minecraft:podzol
execute if score #zs room matches 2 positioned -15 201 15 run function rlk:room/prop/f_stump
execute if score #zs room matches 2 positioned -5 204 3 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -11 201 5 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -19 201 6 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -12 201 8 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -15 201 13 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned -5 201 16 run function rlk:room/prop/f_tree_a
execute if score #zs room matches 3 positioned -7 201 17 run function rlk:room/prop/f_flower
execute if score #zs room matches 3 positioned -7 201 17 run function rlk:room/prop/f_flower
return 3
